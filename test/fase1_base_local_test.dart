import 'package:al_barril_keimy/app/rutas.dart';
import 'package:al_barril_keimy/datos/repos/repo_ajustes.dart';
import 'package:al_barril_keimy/pantallas/acceso_y_mesas/pagina_pin.dart';
import 'package:al_barril_keimy/pantallas/administracion/pagina_negocio.dart';
import 'package:al_barril_keimy/pantallas/administracion/pagina_usuarios.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'ayudas/app_prueba.dart';
import 'ayudas/demo.dart';
import 'ayudas/pantalla.dart';

void main() {
  setUpAll(cargarFuentes);

  testWidgets('el dueño agrega un mesero y ese mesero entra con su PIN', (
    tester,
  ) async {
    usarTelefonoFigma(tester);
    final s = await serviciosDemo();
    await tester.pumpWidget(await appEn(Rutas.ajustes, servicios: s));
    await tester.tap(find.text('Usuarios y PIN'));
    await tester.pumpAndSettle();
    expect(find.byType(PaginaUsuarios), findsOneWidget);

    await tester.tap(find.text('Agregar mesero'));
    await tester.pumpAndSettle();
    final campos = find.byType(TextField);
    await tester.enterText(campos.at(0), 'Sofía');
    await tester.enterText(campos.at(1), '4321');
    await tester.enterText(campos.at(2), '4320');
    await tester.tap(find.text('Agregar mesero').last);
    await tester.pumpAndSettle();
    expect(find.text('Los dos PIN no coinciden.'), findsOneWidget);
    await tester.enterText(campos.at(2), '4321');
    await tester.tap(find.text('Agregar mesero').last);
    await tester.pumpAndSettle();
    expect(find.text('Sofía'), findsOneWidget);

    // Sale en 01b y entra con su PIN.
    await tester.pumpWidget(await appEn(Rutas.pin, como: null, servicios: s));
    await tester.pumpAndSettle();
    expect(find.byType(PaginaPin), findsOneWidget);
    await tester.tap(find.text('Sofía'));
    for (final d in '4321'.split('')) {
      await tester.tap(find.text(d));
    }
    await tester.pump();
    await tester.tap(find.bySemanticsLabel('Entrar'));
    await tester.pumpAndSettle();
    expect(find.text('Comandas'), findsOneWidget);
    expect(find.text('Ventas'), findsNothing);
  });

  testWidgets('apagar un mesero lo quita del ingreso con PIN', (tester) async {
    usarTelefonoFigma(tester);
    final s = await serviciosDemo();
    await tester.pumpWidget(await appEn(Rutas.usuarios, servicios: s));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Activo: Julián'));
    await tester.pumpAndSettle();
    expect(find.text('Apagado · no sale al entrar'), findsOneWidget);

    await tester.pumpWidget(await appEn(Rutas.pin, como: null, servicios: s));
    await tester.pumpAndSettle();
    expect(find.text('Julián'), findsNothing);
    expect(find.text('Carolina'), findsOneWidget);
  });

  testWidgets('los datos del negocio y las mesas se guardan', (tester) async {
    usarTelefonoFigma(tester);
    final s = await serviciosDemo();
    await tester.pumpWidget(await appEn(Rutas.ajustes, servicios: s));
    await tester.tap(find.text('Datos del negocio'));
    await tester.pumpAndSettle();
    expect(find.byType(PaginaNegocio), findsOneWidget);
    await tester.enterText(find.byType(TextField).at(2), '901.234.567-8');
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
    expect(await s.ajustes.texto(Clave.nit), '901.234.567-8');

    // La opción de Ajustes (la nav también dice «Mesas»).
    await tester.tap(find.text('Mesas').first);
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Agregar uno'));
    await tester.pump();
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
    expect(await s.ajustes.entero(Clave.numeroMesas), 10);
    expect(find.text('10 mesas + para llevar + domicilio'), findsOneWidget);
  });
}
