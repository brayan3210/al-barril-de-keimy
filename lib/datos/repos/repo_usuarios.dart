import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import '../../app/reloj.dart';
import '../base/base_datos.dart';

/// Resultado de teclear un PIN.
sealed class ResultadoPin {
  const ResultadoPin();
}

class PinCorrecto extends ResultadoPin {
  const PinCorrecto(this.usuario);
  final Usuario usuario;
}

class PinIncorrecto extends ResultadoPin {
  const PinIncorrecto(this.quedan);

  /// Intentos que quedan antes del bloqueo.
  final int quedan;
}

class PinBloqueado extends ResultadoPin {
  const PinBloqueado(this.hasta);
  final DateTime hasta;
}

class RepoUsuarios {
  RepoUsuarios(this.db, this.reloj);

  final BaseDatos db;
  final Reloj reloj;

  /// Fallos seguidos antes de cada bloqueo.
  static const fallosPorBloqueo = 5;

  Future<Usuario?> duenio() => (db.select(
    db.usuarios,
  )..where((u) => u.rol.equalsValue(RolUsuario.duenio))).getSingleOrNull();

  Stream<Usuario?> verDuenio() => (db.select(
    db.usuarios,
  )..where((u) => u.rol.equalsValue(RolUsuario.duenio))).watchSingleOrNull();

  Future<Usuario?> porId(int id) =>
      (db.select(db.usuarios)..where((u) => u.id.equals(id))).getSingleOrNull();

  /// Quien puede entrar con PIN (01b): meseros activos con PIN y el dueño si
  /// tiene PIN, el dueño primero.
  Stream<List<Usuario>> verConPin() {
    final q = db.select(db.usuarios)
      ..where((u) => u.activo.equals(true) & u.pinHash.isNotNull())
      ..orderBy([
        (u) => OrderingTerm(expression: u.rol),
        (u) => OrderingTerm(expression: u.id),
      ]);
    return q.watch();
  }

  Stream<List<Usuario>> verMeseros() {
    final q = db.select(db.usuarios)
      ..where((u) => u.rol.equalsValue(RolUsuario.mesero))
      ..orderBy([
        (u) => OrderingTerm(expression: u.activo, mode: OrderingMode.desc),
        (u) => OrderingTerm(expression: u.id),
      ]);
    return q.watch();
  }

  /// Primera vez con Google: esa cuenta queda como la del dueño. Después
  /// solo esa cuenta entra como dueño.
  Future<Usuario> entrarConGoogle({
    required String correo,
    required String nombre,
  }) async {
    final actual = await duenio();
    if (actual == null) {
      final id = await db
          .into(db.usuarios)
          .insert(
            UsuariosCompanion.insert(
              nombre: _nombreCorto(nombre, correo),
              rol: RolUsuario.duenio,
              correo: Value(correo.toLowerCase()),
              creado: reloj.ahora(),
            ),
          );
      return (await porId(id))!;
    }
    if (actual.correo?.toLowerCase() != correo.toLowerCase()) {
      throw CuentaAjena(actual.correo ?? '');
    }
    return actual;
  }

  Future<int> crearMesero(String nombre, String pin) async {
    final (hash, sal) = _cifrar(pin);
    return db
        .into(db.usuarios)
        .insert(
          UsuariosCompanion.insert(
            nombre: nombre.trim(),
            rol: RolUsuario.mesero,
            pinHash: Value(hash),
            pinSal: Value(sal),
            creado: reloj.ahora(),
          ),
        );
  }

  Future<void> cambiarPin(int id, String pin) {
    final (hash, sal) = _cifrar(pin);
    return (db.update(db.usuarios)..where((u) => u.id.equals(id))).write(
      UsuariosCompanion(
        pinHash: Value(hash),
        pinSal: Value(sal),
        intentosFallidos: const Value(0),
        bloqueadoHasta: const Value(null),
      ),
    );
  }

  Future<void> renombrar(int id, String nombre) =>
      (db.update(db.usuarios)..where((u) => u.id.equals(id))).write(
        UsuariosCompanion(nombre: Value(nombre.trim())),
      );

  /// Los meseros no se borran (sus ventas los nombran): se desactivan.
  Future<void> activar(int id, bool activo) =>
      (db.update(db.usuarios)..where((u) => u.id.equals(id))).write(
        UsuariosCompanion(activo: Value(activo)),
      );

  /// Verifica el PIN con bloqueo creciente: cada [fallosPorBloqueo] fallos
  /// seguidos bloquean 30 s, luego 1, 2, 4… minutos (máximo 15).
  Future<ResultadoPin> verificarPin(int id, String pin) async {
    final u = await porId(id);
    if (u == null || !u.activo || u.pinHash == null) {
      return const PinIncorrecto(0);
    }
    final ahora = reloj.ahora();
    if (u.bloqueadoHasta case final hasta? when hasta.isAfter(ahora)) {
      return PinBloqueado(hasta);
    }
    if (_hash(pin, u.pinSal!) == u.pinHash) {
      await (db.update(db.usuarios)..where((x) => x.id.equals(id))).write(
        const UsuariosCompanion(
          intentosFallidos: Value(0),
          bloqueadoHasta: Value(null),
        ),
      );
      return PinCorrecto(u);
    }
    final fallos = u.intentosFallidos + 1;
    DateTime? hasta;
    if (fallos % fallosPorBloqueo == 0) {
      final ronda = fallos ~/ fallosPorBloqueo; // 1, 2, 3…
      final segundos = min(30 * pow(2, ronda - 1).toInt(), 15 * 60);
      hasta = ahora.add(Duration(seconds: segundos));
    }
    await (db.update(db.usuarios)..where((x) => x.id.equals(id))).write(
      UsuariosCompanion(
        intentosFallidos: Value(fallos),
        bloqueadoHasta: Value(hasta),
      ),
    );
    if (hasta != null) return PinBloqueado(hasta);
    return PinIncorrecto(fallosPorBloqueo - fallos % fallosPorBloqueo);
  }

  static String _nombreCorto(String nombre, String correo) {
    final n = nombre.trim();
    if (n.isNotEmpty) return n.split(RegExp(r'\s+')).first;
    return correo.split('@').first;
  }

  static (String, String) _cifrar(String pin) {
    final r = Random.secure();
    final sal = base64Url.encode(List.generate(16, (_) => r.nextInt(256)));
    return (_hash(pin, sal), sal);
  }

  /// SHA-256 repetido con sal (el PIN nunca se guarda).
  static String _hash(String pin, String sal) {
    List<int> d = utf8.encode('$sal:$pin');
    for (var i = 0; i < 10000; i++) {
      d = sha256.convert(d).bytes;
    }
    return base64Url.encode(d);
  }
}

/// La cuenta de Google no es la del dueño registrado en este celular.
class CuentaAjena implements Exception {
  const CuentaAjena(this.correoDuenio);
  final String correoDuenio;
}
