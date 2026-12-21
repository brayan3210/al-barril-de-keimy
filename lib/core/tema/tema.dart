import 'package:material_ui/material_ui.dart';

import 'colores.dart';
import 'tipografia.dart';

/// Tema oscuro único de la app (se usa de noche).
ThemeData crearTema() {
  const esquema = ColorScheme(
    brightness: Brightness.dark,
    primary: Colores.fuego,
    onPrimary: Colores.tinta,
    secondary: Colores.dorado,
    onSecondary: Colores.tinta,
    error: Colores.alerta,
    onError: Colores.texto,
    surface: Colores.fondo,
    onSurface: Colores.texto,
    surfaceContainer: Colores.superficie,
    surfaceContainerHigh: Colores.superficie2,
    outline: Colores.borde,
    outlineVariant: Colores.borde,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: esquema,
    scaffoldBackgroundColor: Colores.fondo,
    fontFamily: Fuentes.poppins,
    splashFactory: InkRipple.splashFactory,
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: Colores.fuego,
      selectionColor: Colores.fuego16,
      selectionHandleColor: Colores.fuego,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Colores.superficie,
      modalBarrierColor: Colores.velo,
    ),
  );
}
