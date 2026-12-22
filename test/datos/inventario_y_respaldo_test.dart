import 'dart:io';

import 'package:al_barril_keimy/app/reloj.dart';
import 'package:al_barril_keimy/datos/base/base_datos.dart';
import 'package:al_barril_keimy/datos/repos/repo_ajustes.dart';
import 'package:al_barril_keimy/datos/repos/repo_inventario.dart';
import 'package:al_barril_keimy/datos/repos/repo_ordenes.dart';
import 'package:al_barril_keimy/datos/repos/repo_usuarios.dart';
import 'package:al_barril_keimy/servicios/respaldo/respaldos.dart';
import 'package:flutter_test/flutter_test.dart';

import '../ayudas/almacen_falso.dart';

void main() {
  late BaseDatos db;
  late RelojFijo reloj;
  late RepoInventario inventario;
  late RepoOrdenes ordenes;
  late int mesero;
  late Map<String, Producto> menu;

  Future<Insumo> insumo(String nombre) => (db.select(
    db.insumos,
  )..where((i) => i.nombre.equals(nombre))).getSingle();

  setUp(() async {
    db = BaseDatos.memoria();
    reloj = RelojFijo(DateTime(2026, 12, 19, 20));
    inventario = RepoInventario(db, reloj);
    ordenes = RepoOrdenes(db, reloj, RepoAjustes(db));
    inventario.conectar(ordenes);
    mesero = await RepoUsuarios(db, reloj).crearMesero('Andrés', '1234');
    menu = {for (final p in await db.select(db.productos).get()) p.nombre: p};
  });
  tearDown(() => db.close());

  group('inventario', () {
    test('enviar a cocina descuenta por receta y anular devuelve', () async {
      final id = await ordenes.crearOrden(
        const BorradorOrden(tipo: TipoOrden.mesa, mesa: 1),
        meseroId: mesero,
      );
      await ordenes.agregar(id, menu['Hamburguesa al barril']!, cantidad: 2);
      // Sin enviar no se descuenta nada.
      expect((await insumo('Pan hamburguesa')).stock, 0);

      await ordenes.enviarACocina(id);
      expect((await insumo('Pan hamburguesa')).stock, -2);
      expect((await insumo('Carne de res')).stock, closeTo(-0.3, 1e-9));
      expect((await insumo('Queso (tajadas)')).stock, -2);

      final item = (await ordenes.orden(id))!.lineas.single;
      await ordenes.anular(item.itemId, 1, 'Error', usuarioId: mesero);
      expect((await insumo('Pan hamburguesa')).stock, -1);
      expect((await insumo('Carne de res')).stock, closeTo(-0.15, 1e-9));
    });

    test('la entrada suma, guarda el costo y deja movimientos', () async {
      final coca = await insumo('Coca-Cola 1,5 L');
      final carne = await insumo('Carne de res');
      await inventario.registrarEntrada(
        proveedor: 'Distribuidora Postobón',
        lineas: [
          LineaEntrada(insumo: coca, cantidad: 24, costo: 5200),
          LineaEntrada(insumo: carne, cantidad: 10, costo: 28000),
        ],
        usuarioId: mesero,
      );
      expect((await insumo('Coca-Cola 1,5 L')).stock, 24);
      expect((await insumo('Coca-Cola 1,5 L')).costo, 5200);
      final entrada = await db.select(db.entradas).getSingle();
      expect(entrada.total, 24 * 5200 + 10 * 28000);
      expect(await db.select(db.movimientos).get(), hasLength(2));
    });

    test('nivel y barra según el mínimo', () async {
      Existencia con(double stock, double minimo) => Existencia(
        Insumo(
          id: 1,
          nombre: 'x',
          tipo: TipoInsumo.insumo,
          unidad: 'und',
          stock: stock,
          minimo: minimo,
          costo: 0,
          activo: true,
        ),
      );
      expect(con(6, 6).nivel, Nivel.bajo);
      expect(con(12, 8).nivel, Nivel.cerca);
      expect(con(15, 8).nivel, Nivel.bien);
      expect(con(30, 12).llenado, closeTo(0.625, 1e-9));
      expect(con(-2, 5).llenado, 0);
      expect(con(0, 0).controlado, isFalse);
    });

    test('la receta se cambia completa', () async {
      final pan = await insumo('Pan hamburguesa');
      final wrap = menu['Wrap']!;
      await inventario.ponerReceta(wrap.id, {pan.id: 1, 999: 0});
      final r = await inventario.receta(wrap.id);
      expect(r.single.insumoId, pan.id);
    });
  });

  group('respaldos', () {
    late AlmacenFalso almacen;
    late RepoAjustes ajustes;
    late Respaldos respaldos;

    setUp(() {
      almacen = AlmacenFalso(ahora: reloj.ahora);
      ajustes = RepoAjustes(db);
      respaldos = Respaldos(
        db,
        almacen,
        ajustes,
        reloj,
        carpetaTemporal: () async => Directory.systemTemp,
      );
    });

    test('respaldar sube una copia válida y la anota', () async {
      final info = await respaldos.respaldar();
      expect(info.nombre, 'al-barril-20261219-200000.sqlite');
      final bytes = await respaldos.bajar(info);
      expect(String.fromCharCodes(bytes.take(15)), 'SQLite format 3');
      expect(
        await ajustes.texto(Clave.ultimoRespaldo),
        startsWith('2026-12-19'),
      );
      expect(await ajustes.entero(Clave.tamanoRespaldo), bytes.length);
    });

    test('se guardan 30 días y el último de cada mes', () async {
      final hoy = reloj.ahora();
      DateTime hace(int dias) => hoy.subtract(Duration(days: dias));
      final todos = [
        for (final (i, d) in [1, 10, 29, 31, 40, 45, 70, 75].indexed)
          InfoRespaldo(
            id: 'r$i',
            nombre: Respaldos.nombreDe(hace(d)),
            fecha: hace(d),
            tamano: 1,
          ),
      ];
      final borrar = Respaldos.sobrantes(todos, hoy).map((r) => r.id).toSet();
      // Noviembre ya tiene su más reciente (20 nov, 29 días): se borran
      // 18, 9 y 4 nov. Octubre se queda con el 10 y se borra el 5.
      expect(borrar, {'r3', 'r4', 'r5', 'r7'});
    });

    test('un archivo que no es base no se restaura', () async {
      almacen.poner('al-barril-x.sqlite', reloj.ahora(), [1, 2, 3]);
      final r = (await respaldos.listar()).single;
      expect(() => respaldos.bajar(r), throwsA(isA<ErrorRespaldo>()));
    });

    test('sin Drive el respaldo falla con un mensaje claro', () async {
      almacen.fallar = 'Sin internet';
      expect(respaldos.respaldar, throwsA(isA<ErrorRespaldo>()));
    });

    test('el detalle de 12 es el del Figma', () {
      expect(
        Respaldos.detalle(
          DateTime(2026, 12, 19, 19, 2).toIso8601String(),
          1258291,
          reloj.ahora(),
        ),
        'Último: hoy 7:02 p. m. · 1,2 MB · se respalda solo al cerrar caja',
      );
    });
  });
}
