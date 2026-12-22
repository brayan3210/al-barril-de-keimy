import 'package:al_barril_keimy/app/rutas.dart';
import 'package:al_barril_keimy/pantallas/cobro/pagina_cobrar.dart';
import 'package:al_barril_keimy/pantallas/pedido_y_comanda/hoja_nota_cocina.dart';
import 'package:al_barril_keimy/pantallas/pedido_y_comanda/pagina_comandas.dart';
import 'package:al_barril_keimy/pantallas/pedido_y_comanda/pagina_imprimir_comanda.dart';
import 'package:al_barril_keimy/pantallas/pedido_y_comanda/pagina_revisar_orden.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'ayudas/app_prueba.dart';
import 'ayudas/demo.dart';
import 'ayudas/pantalla.dart';

void main() {
  setUpAll(cargarFuentes);

  /// La app abierta en [ruta] de la orden de la mesa 3.
  Future<int> abrirMesa3(
    WidgetTester tester,
    String Function(int orden) ruta, {
    DateTime? ahora,
  }) async {
    final s = await serviciosDemo(ahora: ahora);
    final id = await ordenDemo(s, mesa: 3);
    await tester.pumpWidget(await appEn(ruta(id), servicios: s));
    await tester.pumpAndSettle();
    return id;
  }

  group('flujo', () {
    testWidgets('un producto con nota entra a la orden como nuevo', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      await abrirMesa3(tester, Rutas.pedidoDe);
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

    testWidgets('lo nuevo se quita con el contador', (tester) async {
      usarTelefonoFigma(tester);
      await abrirMesa3(tester, Rutas.pedidoDe);
      // Contadores de «Picada para 2» (en cocina) y «Hamburguesa» (nueva).
      await tester.tap(find.bySemanticsLabel('Quitar uno').at(1));
      await tester.pumpAndSettle();
      expect(find.text(r'$64.000'), findsOneWidget);
      expect(find.text('1 nuevo sin enviar'), findsOneWidget);
    });

    testWidgets('lo que está en cocina se quita con motivo', (tester) async {
      usarTelefonoFigma(tester);
      await abrirMesa3(tester, Rutas.pedidoDe);
      await tester.tap(find.bySemanticsLabel('Quitar uno').first);
      await tester.pumpAndSettle();
      expect(find.text('QUITAR DE LA ORDEN'), findsOneWidget);

      await tester.tap(find.text(r'Quitar · $45.000'));
      await tester.pumpAndSettle();
      expect(find.text('Elige o escribe por qué se quita.'), findsOneWidget);

      await tester.tap(find.text('Se pidió por error'));
      await tester.tap(find.text(r'Quitar · $45.000'));
      await tester.pumpAndSettle();
      expect(find.text('QUITAR DE LA ORDEN'), findsNothing);
      expect(find.text(r'$37.000'), findsOneWidget);
    });

    testWidgets('mesa libre: la orden nace con el primer producto', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      final s = await serviciosDemo();
      await tester.pumpWidget(await appEn(Rutas.mesas, servicios: s));
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel(RegExp(r'^Mesa 4, libre')));
      await tester.pumpAndSettle();
      expect(find.text('Orden nueva · Mesero: Keimy'), findsOneWidget);
      expect(await s.ordenes.ordenAbiertaDeMesa(4), isNull);

      await tester.tap(find.bySemanticsLabel('Agregar Picada personal'));
      await tester.pumpAndSettle();
      expect(await s.ordenes.ordenAbiertaDeMesa(4), isNotNull);
      expect(find.text('Orden #0149 · Mesero: Keimy'), findsOneWidget);

      // Quitar lo único que tenía borra la orden: la mesa vuelve a libre.
      await tester.tap(find.bySemanticsLabel('Quitar uno'));
      await tester.pumpAndSettle();
      expect(await s.ordenes.ordenAbiertaDeMesa(4), isNull);
    });

    testWidgets('enviar a cocina imprime la comanda y la pone en la cola', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      final s = await serviciosDemo();
      final id = await ordenDemo(s, mesa: 3);
      await tester.pumpWidget(await appEn(Rutas.pedidoDe(id), servicios: s));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Ver orden'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaRevisarOrden), findsOneWidget);

      await tester.tap(find.text('Enviar 2 nuevos a cocina'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaImprimirComanda), findsOneWidget);

      await tester.tap(find.text('Imprimir comanda'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaComandas), findsOneWidget);
      expect(impresoraDe(s).enviados, hasLength(1));
      expect(find.text('MESA 3 · ENVÍO #2'), findsOneWidget);
      final o = (await s.ordenes.orden(id))!;
      expect(o.nuevas, isEmpty);
      expect(o.envios, 2);
    });

    testWidgets('si la impresora falla la comanda queda para reintentar', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      final s = await serviciosDemo();
      impresoraDe(s).fallar = 'No se pudo conectar con la impresora';
      final id = await ordenDemo(s, mesa: 3);
      await tester.pumpWidget(
        await appEn(Rutas.enviarComanda(id), servicios: s),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Imprimir comanda'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaComandas), findsOneWidget);
      expect(find.textContaining('La comanda no se imprimió'), findsOneWidget);
      expect(find.text('Reintentar'), findsNWidgets(2));

      impresoraDe(s).fallar = null;
      // Que se vaya el aviso, que tapa la última comanda.
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Reintentar').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Reintentar').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Imprimir otra vez'));
      await tester.pumpAndSettle();
      expect(find.text('Reintentar'), findsOneWidget);
    });

    testWidgets('«Lista» pasa la comanda a Listas', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(await appEn(Rutas.comandas));
      await tester.pumpAndSettle();
      expect(find.text('Pendientes · 2'), findsOneWidget);
      await tester.tap(find.text('Lista').first);
      await tester.pumpAndSettle();
      expect(find.text('Pendientes · 1'), findsOneWidget);
      expect(find.text('Listas · 13'), findsOneWidget);
    });

    testWidgets('cobrar mesa lleva a la pantalla 06', (tester) async {
      usarTelefonoFigma(tester);
      await abrirMesa3(tester, Rutas.ordenDe);
      await tester.tap(find.text('Cobrar mesa'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaCobrar), findsOneWidget);
    });

    testWidgets('reintentar la comanda fallida abre la vista previa', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(await appEn(Rutas.comandas));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Reintentar'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaImprimirComanda), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Atrás'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaComandas), findsOneWidget);
    });

    testWidgets('el mesero llega a Comandas desde la nav', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(await appEn(Rutas.mesas, como: 'Andrés'));
      await tester.pumpAndSettle();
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
      await abrirMesa3(tester, Rutas.pedidoDe);
      await capturar(tester, '03_tomar_pedido');
    });

    testWidgets('04 nota para cocina', (tester) async {
      usarTelefonoFigma(tester);
      await abrirMesa3(tester, Rutas.pedidoDe);
      await tester.tap(find.text('Hamburguesa al barril'));
      await tester.pumpAndSettle();
      await capturar(tester, '04_nota_cocina');
    });

    testWidgets('05 revisar orden', (tester) async {
      usarTelefonoFigma(tester);
      await abrirMesa3(tester, Rutas.ordenDe);
      await capturar(tester, '05_revisar_orden');
    });

    testWidgets('13 comandas', (tester) async {
      usarTelefonoFigma(tester);
      final s = await serviciosDemo();
      await enviarMesa3(s);
      await tester.pumpWidget(await appEn(Rutas.comandas, servicios: s));
      await tester.pumpAndSettle();
      await capturar(tester, '13_comandas');
    });

    testWidgets('14 imprimir comanda', (tester) async {
      usarTelefonoFigma(tester);
      await abrirMesa3(
        tester,
        Rutas.enviarComanda,
        ahora: DateTime(2026, 12, 19, 19, 12, 45),
      );
      await capturar(tester, '14_imprimir_comanda');
    });
  });
}
