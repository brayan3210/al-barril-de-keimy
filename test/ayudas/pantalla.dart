import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Carga las fuentes reales del proyecto (por defecto las pruebas usan una
/// fuente de cajas y las capturas no se parecerían al Figma).
Future<void> cargarFuentes() async {
  const familias = {
    'BebasNeue': ['BebasNeue-Regular'],
    'Poppins': [
      'Poppins-Regular',
      'Poppins-Medium',
      'Poppins-SemiBold',
      'Poppins-Bold',
    ],
    'SpaceMono': ['SpaceMono-Regular', 'SpaceMono-Bold'],
  };
  for (final MapEntry(key: familia, value: archivos) in familias.entries) {
    final cargador = FontLoader(familia);
    for (final archivo in archivos) {
      cargador.addFont(rootBundle.load('assets/fonts/$archivo.ttf'));
    }
    await cargador.load();
  }
}

/// Simula el teléfono del Figma: 390 × 844 con 44 px de barra de estado.
void usarTelefonoFigma(WidgetTester tester, {double alto = 844}) {
  tester.view.devicePixelRatio = 2;
  tester.view.physicalSize = Size(390 * 2, alto * 2);
  tester.view.padding = const FakeViewPadding(top: 44 * 2);
  tester.view.viewPadding = const FakeViewPadding(top: 44 * 2);
  addTearDown(tester.view.reset);
  // Las pruebas dibujan las sombras sin desenfoque; para comparar con el
  // Figma se dibujan como en el celular.
  debugDisableShadows = false;
  addTearDown(() => debugDisableShadows = true);
}

/// Deja que terminen de cargar los SVG (se decodifican fuera del ciclo de
/// prueba) y vuelve a dibujar.
Future<void> esperarSvg(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
  }
}
