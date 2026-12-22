import 'package:al_barril_keimy/app/rutas.dart';
import 'package:al_barril_keimy/pantallas/acceso_y_mesas/pagina_ingreso.dart';
import 'package:al_barril_keimy/pantallas/administracion/pagina_ajustes.dart';
import 'package:al_barril_keimy/pantallas/administracion/pagina_cierre_caja.dart';
import 'package:al_barril_keimy/pantallas/administracion/pagina_entrada_mercancia.dart';
import 'package:al_barril_keimy/pantallas/administracion/pagina_imprimir_cierre.dart';
import 'package:al_barril_keimy/pantallas/administracion/pagina_inventario.dart';
import 'package:al_barril_keimy/pantallas/administracion/pagina_menu.dart';
import 'package:al_barril_keimy/pantallas/administracion/pagina_ventas.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'ayudas/app_prueba.dart';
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
      await tester.pumpWidget(await appEn(Rutas.ventas));
      expect(find.text(r'$1.284.000'), findsOneWidget);
      expect(find.text('+12%'), findsOneWidget);

      await tester.tap(find.text('Cerrar caja'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaCierreCaja), findsOneWidget);

      await tester.tap(find.text('Cerrar turno e imprimir cierre'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaImprimirCierre), findsOneWidget);
      await tester.tap(find.bySemanticsLabel('Atrás'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaCierreCaja), findsOneWidget);

      await tester.tap(find.text('Cerrar turno e imprimir cierre'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Imprimir y respaldar'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaIngreso), findsOneWidget);
    });

    testWidgets('la diferencia del cierre sigue al conteo', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(await appEn(Rutas.cierreCaja));
      expect(find.text(r'Contado $840.000'), findsOneWidget);
      expect(find.text(r'Faltan $2.000 · agrega una nota'), findsOneWidget);
      expect(find.text(r'−$2.000'), findsOneWidget);

      // Un billete más de $10.000 (cuarta fila).
      await tester.tap(find.bySemanticsLabel('Agregar uno').at(3));
      await tester.pump();
      expect(find.text(r'Contado $850.000'), findsOneWidget);
      expect(find.text(r'+$8.000'), findsOneWidget);
    });

    testWidgets('inventario → entrada de mercancía → guardar', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(await appEn(Rutas.inventario));
      expect(find.text('3 productos por agotarse'), findsOneWidget);
      expect(find.text('Bajo stock · 3'), findsOneWidget);

      await tester.tap(find.text('Entrada de mercancía'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaEntradaMercancia), findsOneWidget);
      expect(find.text(r'$502.400'), findsOneWidget);

      // Una Coca-Cola más (costo $5.200).
      await tester.tap(find.bySemanticsLabel('Agregar uno').first);
      await tester.pump();
      expect(find.text('+25'), findsOneWidget);
      expect(find.text(r'$507.600'), findsOneWidget);

      await tester.tap(find.text('Guardar entrada'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaInventario), findsOneWidget);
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

    for (final (ruta, archivo) in [
      (Rutas.ventas, '09_ventas'),
      (Rutas.inventario, '10_inventario'),
      (Rutas.menu, '11_menu_y_precios'),
      (Rutas.ajustes, '12_ajustes'),
      (Rutas.cierreCaja, '16_cerrar_caja'),
      (Rutas.imprimirCierre, '16b_imprimir_cierre'),
      (Rutas.entradaMercancia, '17_entrada_mercancia'),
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
