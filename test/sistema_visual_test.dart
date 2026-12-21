import 'package:al_barril_keimy/core/tema/tema.dart';
import 'package:al_barril_keimy/core/widgets/nav_inferior.dart';
import 'package:al_barril_keimy/pantallas/sistema_visual/pagina_sistema_visual.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'ayudas/pantalla.dart';

void main() {
  setUpAll(cargarFuentes);

  testWidgets('nav inferior: el dueño ve 5 pestañas y el mesero 2', (
    tester,
  ) async {
    Pestana? tocada;
    Widget nav(List<Pestana> pestanas) => MaterialApp(
      theme: crearTema(),
      home: Scaffold(
        bottomNavigationBar: NavInferior(
          activa: Pestana.mesas,
          pestanas: pestanas,
          alTocar: (p) => tocada = p,
        ),
      ),
    );

    await tester.pumpWidget(nav(Pestana.values));
    expect(find.text('Inventario'), findsOneWidget);
    await tester.tap(find.text('Ventas'));
    expect(tocada, Pestana.ventas);

    await tester.pumpWidget(nav(Pestana.delMesero));
    expect(find.text('Comandas'), findsOneWidget);
    expect(find.text('Ventas'), findsNothing);
  });

  testWidgets('captura: sistema visual', (tester) async {
    usarTelefonoFigma(tester, alto: 2200);
    await tester.pumpWidget(
      MaterialApp(theme: crearTema(), home: const PaginaSistemaVisual()),
    );
    await esperarSvg(tester);
    await expectLater(
      find.byType(PaginaSistemaVisual),
      matchesGoldenFile('capturas/00_sistema_visual.png'),
    );
  });
}
