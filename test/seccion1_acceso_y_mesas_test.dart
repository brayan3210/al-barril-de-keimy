import 'package:al_barril_keimy/app/rutas.dart';
import 'package:al_barril_keimy/app/sesion.dart';
import 'package:al_barril_keimy/core/widgets/hoja_inferior.dart';
import 'package:al_barril_keimy/datos/modelos.dart';
import 'package:al_barril_keimy/pantallas/acceso_y_mesas/hoja_nueva_orden.dart';
import 'package:al_barril_keimy/pantallas/acceso_y_mesas/pagina_mesas.dart';
import 'package:al_barril_keimy/pantallas/acceso_y_mesas/pagina_pin.dart';
import 'package:al_barril_keimy/pantallas/pedido_y_comanda/pagina_revisar_orden.dart';
import 'package:al_barril_keimy/pantallas/pedido_y_comanda/pagina_tomar_pedido.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'ayudas/app_prueba.dart';
import 'ayudas/pantalla.dart';

void main() {
  setUpAll(cargarFuentes);

  group('flujo', () {
    testWidgets('Google entra como dueño y ve las 5 pestañas', (tester) async {
      usarTelefonoFigma(tester);
      final sesion = Sesion()..entrarComoMesero('x');
      await tester.pumpWidget(appEn(Rutas.ingreso, sesion: sesion));
      await tester.tap(find.text('Continuar con Google'));
      await tester.pumpAndSettle();
      expect(sesion.esDuenio, isTrue);
      expect(find.byType(PaginaMesas), findsOneWidget);
      expect(find.text('Inventario'), findsOneWidget);
    });

    testWidgets('el PIN pide 4 dígitos y entra como mesero', (tester) async {
      usarTelefonoFigma(tester);
      final sesion = Sesion();
      await tester.pumpWidget(appEn(Rutas.ingreso, sesion: sesion));
      await tester.tap(find.text('Entrar con PIN de mesero'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaPin), findsOneWidget);

      await tester.tap(find.text('Carolina'));
      for (final d in ['1', '2', '3']) {
        await tester.tap(find.text(d));
      }
      await tester.tap(find.bySemanticsLabel('Entrar'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaPin), findsOneWidget, reason: 'faltan dígitos');

      await tester.tap(find.text('4'));
      await tester.pump();
      await tester.tap(find.bySemanticsLabel('Entrar'));
      await tester.pumpAndSettle();
      expect(sesion.esDuenio, isFalse);
      expect(sesion.nombre, 'Carolina');
      expect(find.byType(PaginaMesas), findsOneWidget);
      expect(find.text('Comandas'), findsOneWidget);
      expect(find.text('Ventas'), findsNothing);
    });

    testWidgets('mesa libre va a tomar pedido y ocupada a revisar orden', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(appEn(Rutas.mesas));
      await tester.tap(find.bySemanticsLabel(RegExp(r'^Mesa 1, libre')));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaTomarPedido), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Atrás'));
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel(RegExp(r'^Mesa 2, ocupada')));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaRevisarOrden), findsOneWidget);
    });

    testWidgets('Domicilio abre la hoja y crear orden va a tomar pedido', (
      tester,
    ) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(appEn(Rutas.mesas));
      await tester.tap(find.text('Domicilio'));
      await tester.pumpAndSettle();
      expect(find.text('NUEVA ORDEN'), findsOneWidget);
      expect(find.text('Dirección'), findsOneWidget);

      await tester.tap(find.text('Para llevar').last);
      await tester.pumpAndSettle();
      expect(find.text('Dirección'), findsNothing);

      await tester.tap(find.text('Crear orden y tomar pedido'));
      await tester.pumpAndSettle();
      expect(find.byType(PaginaTomarPedido), findsOneWidget);
    });
  });

  group('capturas', () {
    testWidgets('01 ingreso', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(appEn(Rutas.ingreso));
      await esperarSvg(tester);
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('capturas/01_ingreso.png'),
      );
    });

    testWidgets('01b pin', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(pantallaSola(const PaginaPin(pinInicial: '12')));
      await esperarSvg(tester);
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('capturas/01b_pin.png'),
      );
    });

    testWidgets('02 mesas', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(appEn(Rutas.mesas));
      await esperarSvg(tester);
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('capturas/02_mesas.png'),
      );
    });

    testWidgets('02b nueva orden', (tester) async {
      usarTelefonoFigma(tester);
      await tester.pumpWidget(appEn(Rutas.mesas));
      final contexto = tester.element(find.byType(PaginaMesas));
      mostrarHoja<bool>(
        contexto,
        (_) => const HojaNuevaOrden(
          tipoInicial: TipoOrden.domicilio,
          cliente: 'Carlos Rodríguez',
          telefono: '312 456 7890',
          direccion: 'Cra 10 # 15-22, barrio Centro',
        ),
      );
      await tester.pumpAndSettle();
      await esperarSvg(tester);
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('capturas/02b_nueva_orden.png'),
      );
    });
  });
}
