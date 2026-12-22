import 'package:al_barril_keimy/app/rutas.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'ayudas/app_prueba.dart';
import 'ayudas/demo.dart';
import 'ayudas/pantalla.dart';

void main() {
  setUpAll(cargarFuentes);

  testWidgets('«Respaldar ahora» sube una copia al Drive', (tester) async {
    usarTelefonoFigma(tester);
    final s = await serviciosDemo();
    await tester.pumpWidget(await appEn(Rutas.ajustes, servicios: s));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Último: hoy 7:02 p. m. · 1,2 MB · se respalda solo al cerrar caja',
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('Respaldar ahora'));
    await tester.pumpAndSettle();
    expect(almacenDe(s).archivos, hasLength(1));
    expect(find.text('Respaldo guardado.'), findsOneWidget);
    expect(find.textContaining('Último: hoy 7:15 p. m.'), findsOneWidget);
  });

  testWidgets('si Drive falla, el aviso lo dice', (tester) async {
    usarTelefonoFigma(tester);
    final s = await serviciosDemo();
    almacenDe(s).fallar = 'Sin internet';
    await tester.pumpWidget(await appEn(Rutas.ajustes, servicios: s));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Respaldar ahora'));
    await tester.pumpAndSettle();
    expect(find.text('Sin internet'), findsOneWidget);
  });

  testWidgets('el cierre respalda y lo anota en el ticket', (tester) async {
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
    await tester.tap(find.text('Imprimir y respaldar'));
    await tester.pumpAndSettle();
    expect(almacenDe(s).archivos, hasLength(1));
    expect((await s.turnos.turno(t.id))!.respaldo, 'OK 12:04 a.m.');
    expect(impresoraDe(s).enviados, hasLength(1));
  });

  testWidgets('la receta se edita desde el menú', (tester) async {
    usarTelefonoFigma(tester);
    final s = await serviciosDemo();
    await tester.pumpWidget(await appEn(Rutas.menu, servicios: s));
    await tester.pumpAndSettle();
    await tester.tap(
      find.bySemanticsLabel(RegExp('^Receta de Picada personal')),
    );
    await tester.pumpAndSettle();
    expect(find.text('RECETA'), findsOneWidget);
    await tester.tap(find.text('+ Chorizo'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '2');
    await tester.tap(find.text('Guardar receta'));
    await tester.pumpAndSettle();
    // La tarjeta de receta va al final de la lista.
    await tester.scrollUntilVisible(
      find.text('Receta · Picada personal'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Receta · Picada personal'), findsOneWidget);
    expect(find.text('2 Chorizo'), findsOneWidget);
  });

  testWidgets('un producto nuevo entra al menú', (tester) async {
    usarTelefonoFigma(tester);
    await tester.pumpWidget(await appEn(Rutas.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Agregar producto'));
    await tester.pumpAndSettle();
    final campos = find.byType(TextField);
    await tester.enterText(campos.at(0), 'Costillas al barril');
    await tester.enterText(campos.at(1), '35000');
    await tester.tap(find.text('Agregar al menú'));
    await tester.pumpAndSettle();
    expect(find.text('26 productos · 4 categorías'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Costillas al barril'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Costillas al barril'), findsOneWidget);
  });
}
