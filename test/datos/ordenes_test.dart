import 'package:al_barril_keimy/app/reloj.dart';
import 'package:al_barril_keimy/datos/base/base_datos.dart';
import 'package:al_barril_keimy/datos/modelos.dart';
import 'package:al_barril_keimy/datos/repos/repo_ajustes.dart';
import 'package:al_barril_keimy/datos/repos/repo_ordenes.dart';
import 'package:al_barril_keimy/datos/repos/repo_usuarios.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';

void main() {
  late BaseDatos db;
  late RelojFijo reloj;
  late RepoOrdenes repo;
  late int mesero;
  late Map<String, Producto> menu;

  setUp(() async {
    db = BaseDatos.memoria();
    reloj = RelojFijo(DateTime(2026, 12, 19, 18));
    repo = RepoOrdenes(db, reloj, RepoAjustes(db));
    mesero = await RepoUsuarios(db, reloj).crearMesero('Andrés', '1234');
    menu = {for (final p in await db.select(db.productos).get()) p.nombre: p};
  });
  tearDown(() => db.close());

  Future<int> mesa(int n) => repo.crearOrden(
    BorradorOrden(tipo: TipoOrden.mesa, mesa: n),
    meseroId: mesero,
  );

  test('el turno nace con la primera orden y las órdenes se numeran', () async {
    expect(await repo.turnoAbierto(), isNull);
    final a = await mesa(1);
    final turno = await repo.turnoAbierto();
    expect(turno!.apertura, reloj.ahora());
    final b = await mesa(2);
    expect((await repo.orden(a))!.numero, 1);
    expect((await repo.orden(b))!.numero, 2);
    // La misma mesa no abre otra orden.
    expect(await mesa(1), a);
  });

  test('lo nuevo se suma y se quita; la orden vacía se borra', () async {
    final id = await mesa(3);
    await repo.agregar(id, menu['Águila']!);
    await repo.agregar(id, menu['Águila']!);
    var o = (await repo.orden(id))!;
    expect(o.lineas.single.cantidad, 2);
    expect(o.total, 10000);
    await repo.quitarUno(id, menu['Águila']!.id);
    await repo.quitarUno(id, menu['Águila']!.id);
    expect(await repo.orden(id), isNull);
    expect(await repo.ordenAbiertaDeMesa(3), isNull);
  });

  test('el precio de la orden es el del momento', () async {
    final id = await mesa(3);
    await repo.agregar(id, menu['Wrap']!);
    await (db.update(db.productos)..where((p) => p.nombre.equals('Wrap')))
        .write(const ProductosCompanion(precio: Value(20000)));
    expect((await repo.orden(id))!.total, 15000);
  });

  test('enviar a cocina numera los envíos', () async {
    final id = await mesa(3);
    await repo.agregar(id, menu['Wrap']!);
    final c1 = await repo.enviarACocina(id);
    await repo.agregar(id, menu['Águila']!);
    final c2 = await repo.enviarACocina(id);
    expect((await repo.comanda(c1))!.titulo, 'MESA 3 · ENVÍO #1');
    expect((await repo.comanda(c2))!.titulo, 'MESA 3 · ENVÍO #2');
    expect(
      () => repo.enviarACocina(id),
      throwsA(isA<OperacionInvalida>()),
      reason: 'ya no hay nada nuevo',
    );
  });

  test('lo enviado se anula con motivo y nunca se borra', () async {
    final id = await mesa(3);
    await repo.agregar(id, menu['Águila']!, cantidad: 3);
    await repo.enviarACocina(id);
    final item = (await repo.orden(id))!.lineas.single;
    expect(
      () => repo.anular(item.itemId, 1, '  ', usuarioId: mesero),
      throwsA(isA<OperacionInvalida>()),
    );
    expect(
      () => repo.anular(item.itemId, 4, 'error', usuarioId: mesero),
      throwsA(isA<OperacionInvalida>()),
    );
    await repo.anular(item.itemId, 1, 'Se pidió por error', usuarioId: mesero);
    final o = (await repo.orden(id))!;
    expect(o.lineas.single.cantidad, 2);
    expect(o.total, 10000);
    expect(await db.select(db.anulaciones).get(), hasLength(1));
  });

  test(
    'todo anulado y sin pagos: la orden queda anulada y la mesa libre',
    () async {
      final id = await mesa(5);
      await repo.agregar(id, menu['Wrap']!);
      await repo.enviarACocina(id);
      final item = (await repo.orden(id))!.lineas.single;
      await repo.anular(item.itemId, 1, 'El cliente se fue', usuarioId: mesero);
      expect((await repo.orden(id))!.estado, EstadoOrden.anulada);
      final plano = await repo.plano();
      expect(
        plano.mesas.firstWhere((m) => m.numero == 5).estado,
        EstadoMesa.libre,
      );
    },
  );
}
