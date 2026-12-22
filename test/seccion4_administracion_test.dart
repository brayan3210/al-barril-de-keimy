import 'package:al_barril_keimy/app/rutas.dart';
import 'package:al_barril_keimy/pantallas/acceso_y_mesas/pagina_ingreso.dart';
import 'package:al_barril_keimy/pantallas/administracion/pagina_ajustes.dart';
import 'package:al_barril_keimy/pantallas/administracion/pagina_cierre_caja.dart';
import 'package:al_barril_keimy/pantallas/administracion/pagina_entrada_mercancia.dart';
import 'package:al_barril_keimy/pantallas/administracion/pagina_imprimir_cierre.dart';
import 'package:al_barril_keimy/pantallas/administracion/pagina_inventario.dart';
import 'package:al_barril_keimy/pantallas/administracion/pagina_menu.dart';
import 'package:al_barril_keimy/pantallas/administracion/pagina_ventas.dart';
import 'package:al_barril_keimy/datos/base/base_datos.dart';
import 'package:al_barril_keimy/datos/repos/repo_inventario.dart';
import 'package:al_barril_keimy/datos/repos/repo_ordenes.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'ayudas/app_prueba.dart';
import 'ayudas/demo.dart';
import 'ayudas/pantalla.dart';

void main() {
  setUpAll(cargarFuentes);

  test('las existencias se escriben como en el Figma', () {
    expect(cantidadExistencia(30, 'und'), '30 und');
    expect(cantidadExistencia(3.5, 'kg'), '3,5 kg');
    expect(cantidadExistencia(4, 'kg'), '4 kg');
  });

  group('flujo', () {
    testWidgets('ventas → cerrar caja → imprimir cierre → ingreso', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      final s = await serviciosDemo(escena: Escena.cierre);
      await tester.pumpWidget(await appEn(Rutas.ventas, servicios: s));
      await tester.pumpAndSettle();
      expect(find.text(r'$1.284.000'), findsOneWidget);
      expect(find.text('+12%'), findsOneWidget);
      expect(find.text('Pico 8 p. m. · \$318.000'), findsOneWidget);

      await tester.tap(find.text('Cerrar caja'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaCierreCaja), findsOneWidget);

      await tester.tap(find.text('Cerrar turno e imprimir cierre'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaImprimirCierre), findsOneWidget);
      expect(await s.ordenes.turnoAbierto(), isNull);

      await tester.tap(find.text('Imprimir y respaldar'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaIngreso), findsOneWidget);
      expect(impresoraDe(s).enviados, hasLength(1));
    });

    testWidgets('la diferencia del cierre sigue al conteo y la nota', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      final s = await serviciosDemo(escena: Escena.cierre);
      await tester.pumpWidget(
        await pantallaSola(
          const PaginaCierreCaja(conteo: conteoDemo, monedas: 10000),
          servicios: s,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(r'Contado $840.000'), findsOneWidget);
      expect(find.text(r'Faltan $2.000 · agrega una nota'), findsOneWidget);
      expect(find.text(r'−$2.000'), findsOneWidget);

      // Un billete más de $10.000 (cuarta fila).
      await tester.tap(find.bySemanticsLabel('Agregar uno').at(3));
      await tester.pump();
      expect(find.text(r'Contado $850.000'), findsOneWidget);
      expect(find.text(r'+$8.000'), findsOneWidget);

      await tester.tap(find.text(r'Sobran $8.000 · agrega una nota'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, 'Propina en caja');
      await tester.tap(find.text('Guardar nota'));
      await tester.pumpAndSettle();
      expect(find.text('Nota: Propina en caja'), findsOneWidget);
    });

    testWidgets('no se cierra caja con cuentas abiertas', (tester) async {
      usarTelefonoFigma(tester);
      // El servicio de las 7:15 tiene mesas abiertas.
      final s = await serviciosDemo();
      await (s.db.update(s.db.turnos))
          .write(const TurnosCompanion(base: Value(100000)));
      await tester.pumpWidget(await appEn(Rutas.cierreCaja, servicios: s));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cerrar turno e imprimir cierre'));
      await tester.pumpAndSettle();
      expect(find.textContaining('cuentas abiertas'), findsOneWidget);
      expect(await s.ordenes.turnoAbierto(), isNotNull);
    });

    testWidgets('la base se registra una sola vez', (tester) async {
      usarTelefonoFigma(tester);
      final s = await serviciosDemo();
      await tester.pumpWidget(await appEn(Rutas.cierreCaja, servicios: s));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Registrar'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, '80000');
      await tester.tap(find.text('Registrar base'));
      await tester.pumpAndSettle();
      expect(find.text('Registrar'), findsNothing);
      expect(find.text(r'$80.000'), findsOneWidget);
      final t = (await s.ordenes.turnoAbierto())!;
      expect(t.base, 80000);
      expect(
        () => s.turnos.registrarBase(t.id, 5000),
        throwsA(isA<OperacionInvalida>()),
      );
    });

    testWidgets('inventario → entrada de mercancía → suma al stock', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      final s = await serviciosDemo();
      await tester.pumpWidget(await appEn(Rutas.inventario, servicios: s));
      await tester.pumpAndSettle();
      expect(find.text('3 productos por agotarse'), findsOneWidget);
      expect(find.text('Bajo stock · 3'), findsOneWidget);

      await tester.tap(find.text('Entrada de mercancía'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaEntradaMercancia), findsOneWidget);

      await tester.tap(find.text('Agregar producto'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Heineken').last);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, '2900');
      await tester.tap(find.text('Agregar'));
      await tester.pumpAndSettle();
      expect(find.text('+1'), findsOneWidget);
      for (var i = 0; i < 23; i++) {
        await tester.tap(find.bySemanticsLabel('Agregar uno').first);
        await tester.pump();
      }
      expect(find.text('+24'), findsOneWidget);
      expect(find.text(r'$69.600'), findsOneWidget);

      await tester.tap(find.text('Guardar entrada'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaInventario), findsOneWidget);
      // Heineken pasó de 6 a 30 y ya no está en el mínimo.
      expect(find.text('2 productos por agotarse'), findsOneWidget);
      final heineken = await (s.db.select(
        s.db.insumos,
      )..where((i) => i.nombre.equals('Heineken'))).getSingle();
      expect(heineken.stock, 30);
      expect(heineken.costo, 2900);
    });

    testWidgets('el conteo físico ajusta el stock', (tester) async {
      usarTelefonoFigma(tester);
      final s = await serviciosDemo();
      await tester.pumpWidget(await appEn(Rutas.inventario, servicios: s));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Chorizo'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, '38');
      await tester.tap(find.text('Guardar'));
      await tester.pumpAndSettle();
      expect(find.text('38 UND'), findsNothing);
      expect(find.text('38 und'), findsOneWidget);
      final ajuste = await (s.db.select(
        s.db.movimientos,
      )..where((m) => m.tipo.equalsValue(TipoMovimiento.ajuste))).getSingle();
      expect(ajuste.cantidad, -2);
    });

    testWidgets('el filtro «Bajo stock» y la búsqueda', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(await appEn(Rutas.inventario));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Bajo stock · 3'));
      await tester.pumpAndSettle();
      expect(find.text('Chorizo'), findsNothing);
      expect(find.text('Carne de res'), findsOneWidget);

      await tester.tap(find.text('Todo'));
      await tester.tap(find.bySemanticsLabel('Buscar insumo'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'pan');
      await tester.pumpAndSettle();
      expect(find.text('Pan hamburguesa'), findsOneWidget);
      expect(find.text('Chorizo'), findsNothing);
    });

    testWidgets('ajustes → menú y precios → atrás', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(await appEn(Rutas.ajustes));
      await tester.tap(find.text('Menú y precios'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaMenu), findsOneWidget);
      await tester.tap(find.text('Cervezas'));
      await tester.pumpAndSettle();
      expect(find.text('Agotado · oculto en ventas'), findsOneWidget);

      // Volver a poner la Heineken a la venta.
      await tester.tap(find.bySemanticsLabel('Disponible: Heineken'));
      await tester.pumpAndSettle();
      expect(find.text('Agotado · oculto en ventas'), findsNothing);

      await tester.tap(find.bySemanticsLabel('Atrás'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaAjustes), findsOneWidget);
    });

    testWidgets('la nav del dueño lleva a ventas, inventario y ajustes', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(await appEn(Rutas.mesas));
      for (final (pestana, pagina) in [
        ('Ventas', PaginaVentas),
        ('Inventario', PaginaInventario),
        ('Ajustes', PaginaAjustes),
      ]) {
        await tester.tap(find.text(pestana));
        await tester.pumpAndSettle();
        expect(find.byType(pagina), findsOneWidget);
      }
    });
  });

  group('capturas', () {
    Future<void> capturar(WidgetTester tester, String archivo) async {
      await esperarSvg(tester);
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('capturas/$archivo.png'),
      );
    }

    testWidgets('09 ventas', (tester) async {
      usarTelefonoFigma(tester);
      final s = await serviciosDemo(escena: Escena.cierre);
      await tester.pumpWidget(await appEn(Rutas.ventas, servicios: s));
      await tester.pumpAndSettle();
      await capturar(tester, '09_ventas');
    });

    testWidgets('16 cerrar caja', (tester) async {
      usarTelefonoFigma(tester);
      final s = await serviciosDemo(escena: Escena.cierre);
      await tester.pumpWidget(
        await pantallaSola(
          const PaginaCierreCaja(conteo: conteoDemo, monedas: 10000),
          servicios: s,
        ),
      );
      await tester.pumpAndSettle();
      await capturar(tester, '16_cerrar_caja');
    });

    testWidgets('16b imprimir cierre', (tester) async {
      usarTelefonoFigma(tester);
      final s = await serviciosDemo(escena: Escena.cierre);
      final keimy = (await s.usuarios.duenio())!.id;
      final t = await s.turnos.cerrar(
        conteo: conteoDemo,
        monedas: 10000,
        nota: '',
        usuarioId: keimy,
      );
      await tester.pumpWidget(await appEn(Rutas.cierreDe(t.id), servicios: s));
      await tester.pumpAndSettle();
      await capturar(tester, '16b_imprimir_cierre');
    });

    testWidgets('17 entrada mercancia', (tester) async {
      usarTelefonoFigma(tester);
      final s = await serviciosDemo();
      final insumos = {
        for (final i in await s.db.select(s.db.insumos).get()) i.nombre: i,
      };
      LineaEntrada linea(String nombre, double cantidad, int costo) =>
          LineaEntrada(
            insumo: insumos[nombre]!,
            cantidad: cantidad,
            costo: costo,
          );
      await tester.pumpWidget(
        await pantallaSola(
          PaginaEntradaMercancia(
            proveedor: 'Distribuidora Postobón',
            inicial: [
              linea('Coca-Cola 1,5 L', 24, 5200),
              linea('Heineken', 24, 2900),
              linea('Carne de res', 10, 28000),
              linea('Pan hamburguesa', 40, 700),
            ],
          ),
          servicios: s,
        ),
      );
      await tester.pumpAndSettle();
      await capturar(tester, '17_entrada_mercancia');
    });

    for (final (ruta, archivo) in [
      (Rutas.inventario, '10_inventario'),
      (Rutas.menu, '11_menu_y_precios'),
      (Rutas.ajustes, '12_ajustes'),
    ]) {
      testWidgets(archivo.replaceAll('_', ' '), (tester) async {
        usarTelefonoFigma(tester);
        await tester.pumpWidget(await appEn(ruta));
        await tester.pumpAndSettle();
        // El Figma de 11 muestra la categoría Cervezas.
        if (ruta == Rutas.menu) {
          await tester.tap(find.text('Cervezas'));
          await tester.pumpAndSettle();
        }
        await capturar(tester, archivo);
      });
    }
  });
}
