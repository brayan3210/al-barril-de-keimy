import 'package:al_barril_keimy/app/reloj.dart';
import 'package:al_barril_keimy/datos/base/base_datos.dart';
import 'package:al_barril_keimy/datos/repos/repo_usuarios.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late BaseDatos db;
  late RelojFijo reloj;
  late RepoUsuarios repo;

  setUp(() {
    db = BaseDatos.memoria(sembrar: false);
    reloj = RelojFijo(DateTime(2026, 12, 19, 18));
    repo = RepoUsuarios(db, reloj);
  });
  tearDown(() => db.close());

  test('la primera cuenta de Google queda como dueño', () async {
    final d = await repo.entrarConGoogle(
      correo: 'Keimy@Ejemplo.com',
      nombre: 'Keimy Pérez',
    );
    expect(d.rol, RolUsuario.duenio);
    expect(d.nombre, 'Keimy');
    expect(d.correo, 'keimy@ejemplo.com');
    // La misma cuenta vuelve a entrar; otra no.
    expect(
      (await repo.entrarConGoogle(correo: 'keimy@ejemplo.com', nombre: '')).id,
      d.id,
    );
    expect(
      () => repo.entrarConGoogle(correo: 'otra@ejemplo.com', nombre: 'Otra'),
      throwsA(isA<CuentaAjena>()),
    );
  });

  test('el PIN se guarda como hash, nunca el número', () async {
    final id = await repo.crearMesero('Andrés', '1234');
    final u = (await repo.porId(id))!;
    expect(u.pinHash, isNot(contains('1234')));
    expect(await repo.verificarPin(id, '1234'), isA<PinCorrecto>());
  });

  test('5 fallos bloquean 30 s y el bloqueo crece', () async {
    final id = await repo.crearMesero('Carolina', '1234');
    for (var i = 4; i >= 1; i--) {
      final r = await repo.verificarPin(id, '0000');
      expect((r as PinIncorrecto).quedan, i);
    }
    final b1 = await repo.verificarPin(id, '0000') as PinBloqueado;
    expect(b1.hasta, reloj.ahora().add(const Duration(seconds: 30)));
    // Bloqueado: ni el PIN correcto entra.
    expect(await repo.verificarPin(id, '1234'), isA<PinBloqueado>());

    reloj.avanzar(const Duration(seconds: 31));
    for (var i = 0; i < 4; i++) {
      await repo.verificarPin(id, '0000');
    }
    final b2 = await repo.verificarPin(id, '0000') as PinBloqueado;
    expect(b2.hasta, reloj.ahora().add(const Duration(minutes: 1)));

    reloj.avanzar(const Duration(minutes: 2));
    expect(await repo.verificarPin(id, '1234'), isA<PinCorrecto>());
    expect((await repo.porId(id))!.intentosFallidos, 0);
  });

  test('un mesero apagado no entra', () async {
    final id = await repo.crearMesero('Julián', '1234');
    await repo.activar(id, false);
    expect(await repo.verificarPin(id, '1234'), isA<PinIncorrecto>());
  });
}
