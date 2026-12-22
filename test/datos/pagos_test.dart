import 'package:al_barril_keimy/app/reloj.dart';
import 'package:al_barril_keimy/datos/base/base_datos.dart';
import 'package:al_barril_keimy/datos/modelos.dart';
import 'package:al_barril_keimy/datos/repos/repo_ajustes.dart';
import 'package:al_barril_keimy/datos/repos/repo_ordenes.dart';
import 'package:al_barril_keimy/datos/repos/repo_usuarios.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late BaseDatos db;
  late RepoOrdenes repo;
  late int cajero;
  late int orden;

  setUp(() async {
    db = BaseDatos.memoria();
    final reloj = RelojFijo(DateTime(2026, 12, 19, 20));
    repo = RepoOrdenes(db, reloj, RepoAjustes(db));
    cajero = await RepoUsuarios(db, reloj).crearMesero('Andrés', '1234');
    final menu = {
      for (final p in await db.select(db.productos).get()) p.nombre: p,
    };
    orden = await repo.crearOrden(
      const BorradorOrden(tipo: TipoOrden.mesa, mesa: 1),
      meseroId: cajero,
    );
    await repo.agregar(orden, menu['Picada para 2']!); // 45.000
    await repo.agregar(orden, menu['Águila']!, cantidad: 2); // 10.000
  });
  tearDown(() => db.close());

  test('un abono deja la cuenta abierta; el resto la cierra', () async {
    final pagada = await repo.registrarPago(
      orden,
      metodo: MetodoPago.efectivo,
      monto: 30000,
      recibido: 30000,
      usuarioId: cajero,
    );
    expect(pagada, isFalse);
    var o = (await repo.orden(orden))!;
    expect(o.estado, EstadoOrden.abierta);
    expect(o.restante, 25000);
    // Con pagos, la mesa sale «Por cobrar».
    final plano = await repo.plano();
    expect(plano.mesas.first.estado, EstadoMesa.porCobrar);

    expect(
      await repo.registrarPago(
        orden,
        metodo: MetodoPago.nequi,
        monto: 25000,
        referencia: ' M1234 ',
        usuarioId: cajero,
      ),
      isTrue,
    );
    o = (await repo.orden(orden))!;
    expect(o.estado, EstadoOrden.cobrada);
    expect(o.pagos.last.referencia, 'M1234');
    expect(o.pagos.last.cambio, isNull);
  });

  test('el efectivo guarda lo recibido y el cambio', () async {
    await repo.registrarPago(
      orden,
      metodo: MetodoPago.efectivo,
      monto: 55000,
      recibido: 100000,
      usuarioId: cajero,
    );
    final p = (await repo.pagosDe(orden)).single;
    expect(p.recibido, 100000);
    expect(p.cambio, 45000);
  });

  test('no se cobra más de lo que falta ni una cuenta cerrada', () async {
    expect(
      () => repo.registrarPago(
        orden,
        metodo: MetodoPago.qr,
        monto: 60000,
        usuarioId: cajero,
      ),
      throwsA(isA<OperacionInvalida>()),
    );
    await repo.registrarPago(
      orden,
      metodo: MetodoPago.qr,
      monto: 55000,
      usuarioId: cajero,
    );
    expect(
      () => repo.registrarPago(
        orden,
        metodo: MetodoPago.qr,
        monto: 1000,
        usuarioId: cajero,
      ),
      throwsA(isA<OperacionInvalida>()),
    );
  });

  test('con pagos no se anula por debajo de lo pagado', () async {
    await repo.enviarACocina(orden);
    await repo.registrarPago(
      orden,
      metodo: MetodoPago.efectivo,
      monto: 50000,
      usuarioId: cajero,
    );
    final picada = (await repo.orden(orden))!.lineas.first;
    expect(
      () => repo.anular(picada.itemId, 1, 'error', usuarioId: cajero),
      throwsA(isA<OperacionInvalida>()),
    );
  });

  test('la propina se suma al total', () async {
    await repo.ponerPropina(orden, 5500);
    expect((await repo.orden(orden))!.total, 60500);
  });
}
