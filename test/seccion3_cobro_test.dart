import 'package:al_barril_keimy/app/rutas.dart';
import 'package:al_barril_keimy/pantallas/acceso_y_mesas/pagina_mesas.dart';
import 'package:al_barril_keimy/pantallas/cobro/pagina_cobrar.dart';
import 'package:al_barril_keimy/pantallas/cobro/pagina_imprimir_recibo.dart';
import 'package:al_barril_keimy/pantallas/cobro/pagina_pago_registrado.dart';
import 'package:al_barril_keimy/pantallas/cobro/pagina_transferencia.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'ayudas/app_prueba.dart';
import 'ayudas/pantalla.dart';

void main() {
  setUpAll(cargarFuentes);

  test('los billetes sugeridos son los del Figma', () {
    expect(sugerenciasEfectivo(82000), [90000, 100000]);
    expect(sugerenciasEfectivo(45000), [50000]);
    expect(sugerenciasEfectivo(100000), isEmpty);
  });

  group('flujo', () {
    testWidgets('el cambio sigue al efectivo recibido', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(await appEn(Rutas.cobrar));
      expect(find.text(r'$18.000'), findsOneWidget);

      await tester.tap(find.text(r'$90.000'));
      await tester.pump();
      expect(find.text(r'$8.000'), findsOneWidget);

      await tester.tap(find.text('Exacto'));
      await tester.pump();
      expect(find.text(r'$0'), findsOneWidget);

      await tester.enterText(find.byType(TextField), '120000');
      await tester.pump();
      expect(find.text(r'$120.000'), findsOneWidget);
      expect(find.text(r'$38.000'), findsOneWidget);
    });

    testWidgets('Nequi y QR abren 07, y atrás vuelve a 06', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(await appEn(Rutas.cobrar));
      for (final medio in ['Nequi', 'QR']) {
        await tester.tap(find.text(medio));
        await tester.pumpAndSettle();
        expect(find.byType(PaginaTransferencia), findsOneWidget);
        await tester.tap(find.bySemanticsLabel('Atrás'));
        await tester.pumpAndSettle();
        expect(find.byType(PaginaCobrar), findsOneWidget);
      }
    });

    testWidgets('efectivo → pago registrado → recibo → mesas', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(await appEn(Rutas.cobrar));
      await tester.tap(find.text(r'Confirmar pago · $82.000'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaPagoRegistrado), findsOneWidget);

      await tester.tap(find.text('Imprimir recibo'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaImprimirRecibo), findsOneWidget);
      await tester.tap(find.bySemanticsLabel('Atrás'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaPagoRegistrado), findsOneWidget);

      await tester.tap(find.text('Enviar recibo por WhatsApp'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Imprimir recibo'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaMesas), findsOneWidget);
    });

    testWidgets('Nequi confirmado → pago registrado → liberar mesa', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(await appEn(Rutas.transferencia));
      await tester.tap(find.text('Ya recibí el pago'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaPagoRegistrado), findsOneWidget);

      await tester.tap(find.text('Liberar mesa 3 y volver'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaMesas), findsOneWidget);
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

    testWidgets('06 cobrar mesa', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(await appEn(Rutas.cobrar));
      await capturar(tester, '06_cobrar_mesa');
    });

    testWidgets('07 pago nequi', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(await appEn(Rutas.transferencia));
      await capturar(tester, '07_pago_nequi');
    });

    testWidgets('08 pago registrado', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(await appEn(Rutas.pagoRegistrado));
      await capturar(tester, '08_pago_registrado');
    });

    testWidgets('15 imprimir recibo', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(await appEn(Rutas.imprimirRecibo));
      await capturar(tester, '15_imprimir_recibo');
    });
  });
}
