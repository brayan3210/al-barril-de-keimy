import 'package:al_barril_keimy/app/rutas.dart';
import 'package:al_barril_keimy/app/sesion.dart';
import 'package:al_barril_keimy/pantallas/pedido_y_comanda/hoja_nota_cocina.dart';
import 'package:al_barril_keimy/pantallas/pedido_y_comanda/pagina_comandas.dart';
import 'package:al_barril_keimy/pantallas/pedido_y_comanda/pagina_imprimir_comanda.dart';
import 'package:al_barril_keimy/pantallas/pedido_y_comanda/pagina_revisar_orden.dart';
import 'package:al_barril_keimy/pantallas/pedido_y_comanda/pagina_tomar_pedido.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'ayudas/app_prueba.dart';
import 'ayudas/pantalla.dart';

void main() {
  setUpAll(cargarFuentes);

  group('flujo', () {
    testWidgets('un producto con nota entra a la orden como nuevo', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(appEn(Rutas.tomarPedido));
      expect(find.text('2 nuevos sin enviar'), findsOneWidget);
      expect(find.text(r'$82.000'), findsOneWidget);

      await tester.tap(find.text('Picada personal'));
      await tester.pumpAndSettle();
      expect(find.byType(HojaNotaCocina), findsOneWidget);
      await tester.tap(find.text('Sin salsas'));
      await tester.tap(find.bySemanticsLabel('Agregar uno').last);
      await tester.pump();
      await tester.tap(find.text(r'Agregar a la orden · $60.000'));
      await tester.pumpAndSettle();

      expect(find.byType(HojaNotaCocina), findsNothing);
      expect(find.text('3 nuevos sin enviar'), findsOneWidget);
      expect(find.text(r'$142.000'), findsOneWidget);
      expect(find.text('5'), findsOneWidget, reason: 'productos en la orden');
    });

    testWidgets('el contador quita productos de la orden', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(appEn(Rutas.tomarPedido));
      // El primer contador es el de «Picada para 2».
      await tester.tap(find.bySemanticsLabel('Quitar uno').first);
      await tester.pump();
      expect(find.text(r'$37.000'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
    });

    testWidgets('pedido → revisar orden → comanda → cola de cocina', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(appEn(Rutas.tomarPedido));
      await tester.tap(find.text('Ver orden'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaRevisarOrden), findsOneWidget);

      await tester.tap(find.text('Enviar 2 nuevos a cocina'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaImprimirComanda), findsOneWidget);

      await tester.tap(find.text('Imprimir comanda'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaComandas), findsOneWidget);
    });

    testWidgets('cobrar mesa lleva a la pantalla 06', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(appEn(Rutas.revisarOrden));
      await tester.tap(find.text('Cobrar mesa'));
      await tester.pumpAndSettle();
      expect(find.text('COBRAR'), findsOneWidget);
    });

    testWidgets('reintentar la comanda fallida abre la vista previa', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(appEn(Rutas.comandas));
      await tester.tap(find.text('Reintentar'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaImprimirComanda), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Atrás'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaComandas), findsOneWidget);
    });

    testWidgets('el mesero llega a Comandas desde la nav', (tester) async {
      usarTelefonoFigma(tester);
      final sesion = Sesion()..entrarComoMesero('Andrés');
      await tester.pumpWidget(appEn(Rutas.mesas, sesion: sesion));
      await tester.tap(find.text('Comandas'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaComandas), findsOneWidget);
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

    testWidgets('03 tomar pedido', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(appEn(Rutas.tomarPedido));
      await capturar(tester, '03_tomar_pedido');
    });

    testWidgets('04 nota para cocina', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(appEn(Rutas.tomarPedido));
      await tester.tap(find.text('Hamburguesa al barril'));
      await tester.pumpAndSettle();
      await capturar(tester, '04_nota_cocina');
    });

    testWidgets('05 revisar orden', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(appEn(Rutas.revisarOrden));
      await capturar(tester, '05_revisar_orden');
    });

    testWidgets('13 comandas', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(appEn(Rutas.comandas));
      await capturar(tester, '13_comandas');
    });

    testWidgets('14 imprimir comanda', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(appEn(Rutas.imprimirComanda));
      await capturar(tester, '14_imprimir_comanda');
    });
  });
}
