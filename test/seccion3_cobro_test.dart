import 'package:al_barril_keimy/app/rutas.dart';
import 'package:al_barril_keimy/app/servicios.dart';
import 'package:al_barril_keimy/datos/modelos.dart';
import 'package:al_barril_keimy/datos/repos/repo_ajustes.dart';
import 'package:al_barril_keimy/pantallas/acceso_y_mesas/pagina_mesas.dart';
import 'package:al_barril_keimy/pantallas/cobro/pagina_cobrar.dart';
import 'package:al_barril_keimy/pantallas/cobro/pagina_imprimir_recibo.dart';
import 'package:al_barril_keimy/pantallas/cobro/pagina_pago_registrado.dart';
import 'package:al_barril_keimy/pantallas/cobro/pagina_transferencia.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'ayudas/app_prueba.dart';
import 'ayudas/demo.dart';
import 'ayudas/pantalla.dart';

void main() {
  setUpAll(cargarFuentes);

  test('los billetes sugeridos son los del Figma', () {
    expect(sugerenciasEfectivo(82000), [90000, 100000]);
    expect(sugerenciasEfectivo(45000), [50000]);
    expect(sugerenciasEfectivo(100000), isEmpty);
  });

  /// Abre [ruta] de la orden de la mesa 3 y devuelve los servicios y la id.
  Future<(Servicios, int)> abrir(
    WidgetTester tester,
    String Function(int orden) ruta, {
    Servicios? servicios,
  }) async {
    final s = servicios ?? await serviciosDemo();
    final id = await ordenDemo(s, mesa: 3);
    await tester.pumpWidget(await appEn(ruta(id), servicios: s));
    await tester.pumpAndSettle();
    return (s, id);
  }

  /// La mesa 3 pagada en efectivo con $100.000 (como en el Figma).
  Future<(Servicios, int)> pagada() async {
    final s = await serviciosDemo();
    final id = await ordenDemo(s, mesa: 3);
    final keimy = (await s.usuarios.duenio())!.id;
    await s.ordenes.registrarPago(
      id,
      metodo: MetodoPago.efectivo,
      monto: 82000,
      recibido: 100000,
      usuarioId: keimy,
    );
    return (s, id);
  }

  group('flujo', () {
    testWidgets('el cambio sigue al efectivo recibido', (tester) async {
      usarTelefonoFigma(tester);
      await abrir(tester, Rutas.cobrarDe);
      // Arranca en «Exacto».
      expect(find.text(r'$0'), findsOneWidget);

      await tester.tap(find.text(r'$90.000'));
      await tester.pump();
      expect(find.text(r'$8.000'), findsOneWidget);

      await tester.enterText(find.byType(TextField), '120000');
      await tester.pump();
      expect(find.text(r'$120.000'), findsOneWidget);
      expect(find.text(r'$38.000'), findsOneWidget);
    });

    testWidgets('efectivo → pago registrado → recibo impreso → mesas', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      final (s, id) = await abrir(tester, Rutas.cobrarDe);
      await tester.tap(find.text(r'$100.000'));
      await tester.pump();
      await tester.tap(find.text(r'Confirmar pago · $82.000'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaPagoRegistrado), findsOneWidget);
      expect(find.text(r'$18.000'), findsOneWidget);
      expect((await s.ordenes.orden(id))!.estado, EstadoOrden.cobrada);

      await tester.tap(find.text('Imprimir recibo'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaImprimirRecibo), findsOneWidget);
      await tester.tap(find.text('Imprimir recibo'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaMesas), findsOneWidget);
      expect(impresoraDe(s).enviados, hasLength(1));
      // La mesa 3 quedó libre.
      expect(await s.ordenes.ordenAbiertaDeMesa(3), isNull);
    });

    testWidgets('pago mixto: abono en efectivo y el resto por Nequi', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      final (s, id) = await abrir(tester, Rutas.cobrarDe);
      await tester.enterText(find.byType(TextField), '50000');
      await tester.pump();
      await tester.tap(find.text(r'Registrar abono · $50.000'));
      await tester.pumpAndSettle();
      expect(find.textContaining(r'falta $32.000'), findsWidgets);
      expect(find.text(r'$32.000'), findsWidgets);

      await tester.tap(find.text('Nequi'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaTransferencia), findsOneWidget);
      await tester.tap(find.text('Ya recibí el pago'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaPagoRegistrado), findsOneWidget);
      expect(find.text('Mixto'), findsOneWidget);
      final o = (await s.ordenes.orden(id))!;
      expect(o.pagos.map((p) => p.metodo), [
        MetodoPago.efectivo,
        MetodoPago.nequi,
      ]);
      expect(o.restante, 0);
    });

    testWidgets('dividir entre 2 cobra la mitad dos veces', (tester) async {
      usarTelefonoFigma(tester);
      final (s, id) = await abrir(tester, Rutas.cobrarDe);
      await tester.tap(find.bySemanticsLabel(RegExp('^Dividir entre 2')));
      await tester.pump();
      expect(find.text(r'$41.000'), findsWidgets);
      expect(find.text(r'Parte 1 de 2 · total $82.000'), findsOneWidget);
      await tester.tap(find.text(r'Confirmar pago · $41.000'));
      await tester.pumpAndSettle();
      expect(find.text(r'Parte 2 de 2 · total $82.000'), findsOneWidget);
      await tester.tap(find.text(r'Confirmar pago · $41.000'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaPagoRegistrado), findsOneWidget);
      expect((await s.ordenes.orden(id))!.pagos, hasLength(2));
    });

    testWidgets('la referencia obligatoria se pide antes de confirmar', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      final s = await serviciosDemo();
      await s.ajustes.poner(Clave.referenciaObligatoria, true);
      await abrir(
        tester,
        (id) => Rutas.transferenciaDe(id, MetodoPago.nequi, 82000),
        servicios: s,
      );
      await tester.tap(find.text('Ya recibí el pago'));
      await tester.pumpAndSettle();
      expect(find.text('Escribe la referencia del pago.'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'm1234');
      await tester.tap(find.text('Ya recibí el pago'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaPagoRegistrado), findsOneWidget);
    });

    testWidgets('Nequi y QR abren 07, y atrás vuelve a 06', (tester) async {
      usarTelefonoFigma(tester);
      await abrir(tester, Rutas.cobrarDe);
      for (final medio in ['Nequi', 'QR']) {
        await tester.tap(find.text(medio));
        await tester.pumpAndSettle();
        expect(find.byType(PaginaTransferencia), findsOneWidget);
        await tester.tap(find.bySemanticsLabel('Atrás'));
        await tester.pumpAndSettle();
        expect(find.byType(PaginaCobrar), findsOneWidget);
      }
    });

    testWidgets('liberar mesa vuelve al plano con la mesa libre', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      final (s, id) = await pagada();
      await tester.pumpWidget(await appEn(Rutas.pagoDe(id), servicios: s));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Liberar mesa 3 y volver'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaMesas), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp(r'^Mesa 3, libre')), findsOneWidget);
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
      await abrir(tester, Rutas.cobrarDe);
      await tester.tap(find.text(r'$100.000'));
      await tester.pumpAndSettle();
      await capturar(tester, '06_cobrar_mesa');
    });

    testWidgets('07 pago nequi', (tester) async {
      usarTelefonoFigma(tester);
      await abrir(
        tester,
        (id) => Rutas.transferenciaDe(id, MetodoPago.nequi, 82000),
      );
      await capturar(tester, '07_pago_nequi');
    });

    testWidgets('08 pago registrado', (tester) async {
      usarTelefonoFigma(tester);
      final (s, id) = await pagada();
      await tester.pumpWidget(await appEn(Rutas.pagoDe(id), servicios: s));
      await tester.pumpAndSettle();
      await capturar(tester, '08_pago_registrado');
    });

    testWidgets('15 imprimir recibo', (tester) async {
      usarTelefonoFigma(tester);
      final (s, id) = await pagada();
      await tester.pumpWidget(await appEn(Rutas.reciboDe(id), servicios: s));
      await tester.pumpAndSettle();
      await capturar(tester, '15_imprimir_recibo');
    });
  });
}
