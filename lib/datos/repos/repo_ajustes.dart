import 'package:drift/drift.dart';

import '../base/base_datos.dart';

/// Claves de los ajustes del negocio.
abstract final class Clave {
  // Negocio (encabezado y pie del recibo).
  static const nombreNegocio = 'negocio.nombre';
  static const encabezado = 'negocio.encabezado';
  static const telefono = 'negocio.telefono';
  static const nit = 'negocio.nit';
  static const pie = 'negocio.pie';

  // Mesas y domicilios.
  static const numeroMesas = 'mesas.numero';
  static const valorDomicilio = 'domicilio.valor';

  // Medios de pago.
  static const numeroNequi = 'pago.nequi';

  /// Imágenes de los QR (ruta del archivo en el celular).
  static const qrNequi = 'pago.qrNequi';
  static const qrBancolombia = 'pago.qrBancolombia';
  static const referenciaObligatoria = 'pago.referenciaObligatoria';

  // Impresora.
  static const impresoraDireccion = 'impresora.direccion';
  static const impresoraNombre = 'impresora.nombre';
  static const copias = 'impresora.copias';
  static const corte = 'impresora.corte';

  // Respaldo.
  static const respaldoActivo = 'respaldo.activo';
  static const ultimoRespaldo = 'respaldo.ultimo';
  static const tamanoRespaldo = 'respaldo.tamano';

  // Sesión que sigue abierta al volver a la app.
  static const sesion = 'sesion.usuario';
}

/// Valores con los que nace una base nueva.
const _porDefecto = <String, String>{
  Clave.nombreNegocio: 'Al Barril de Keimy',
  // `{telefono}` se cambia por el teléfono del negocio; si no hay teléfono,
  // ese renglón no sale.
  Clave.encabezado:
      'Hamburguesas - Picadas\nCostillas - Salsas al barril\n'
      'Domicilios {telefono}\n@albarrildekeimy',
  Clave.telefono: '',
  Clave.nit: '',
  Clave.pie: 'Gracias por tu visita!\nEl sabor que se vive al Barril',
  Clave.numeroMesas: '9',
  Clave.valorDomicilio: '3000',
  Clave.numeroNequi: '',
  Clave.qrNequi: '',
  Clave.qrBancolombia: '',
  Clave.referenciaObligatoria: 'false',
  Clave.impresoraDireccion: '',
  Clave.impresoraNombre: '',
  Clave.copias: '1',
  Clave.corte: 'true',
  Clave.respaldoActivo: 'true',
  Clave.ultimoRespaldo: '',
  Clave.tamanoRespaldo: '0',
  Clave.sesion: '',
};

class RepoAjustes {
  RepoAjustes(this.db);

  final BaseDatos db;

  Future<String> texto(String clave) async {
    final fila = await (db.select(
      db.ajustes,
    )..where((a) => a.clave.equals(clave))).getSingleOrNull();
    return fila?.valor ?? _porDefecto[clave] ?? '';
  }

  Stream<String> verTexto(String clave) {
    return (db.select(db.ajustes)..where((a) => a.clave.equals(clave)))
        .watchSingleOrNull()
        .map((f) => f?.valor ?? _porDefecto[clave] ?? '');
  }

  Future<int> entero(String clave) async =>
      int.tryParse(await texto(clave)) ?? 0;
  Stream<int> verEntero(String clave) =>
      verTexto(clave).map((v) => int.tryParse(v) ?? 0);

  Future<bool> booleano(String clave) async => await texto(clave) == 'true';
  Stream<bool> verBooleano(String clave) =>
      verTexto(clave).map((v) => v == 'true');

  Future<void> poner(String clave, Object valor) {
    return db
        .into(db.ajustes)
        .insertOnConflictUpdate(
          AjustesCompanion.insert(clave: clave, valor: '$valor'),
        );
  }

  /// Todos los ajustes de una vez (para armar tickets).
  Future<Map<String, String>> todos() async {
    final filas = await db.select(db.ajustes).get();
    return {..._porDefecto, for (final f in filas) f.clave: f.valor};
  }

  Stream<Map<String, String>> verTodos() {
    return db
        .select(db.ajustes)
        .watch()
        .map(
          (filas) => {..._porDefecto, for (final f in filas) f.clave: f.valor},
        );
  }
}

extension LineasTexto on String {
  /// Renglones no vacíos de un texto de varias líneas.
  List<String> get renglones =>
      split('\n').map((l) => l.trim()).where((l) => l.isNotEmpty).toList();
}

/// Para escribir ajustes desde una transacción de drift.
extension Escribir on BaseDatos {
  Future<void> ponerAjuste(String clave, Object valor) => into(ajustes)
      .insertOnConflictUpdate(
        AjustesCompanion.insert(clave: clave, valor: '$valor'),
      );
}

/// Ayuda para valores opcionales en companions.
Value<T> valorSi<T>(T? v) => v == null ? const Value.absent() : Value(v);
