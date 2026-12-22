import 'package:material_ui/material_ui.dart';

import 'colores.dart';

/// Familias incluidas en `assets/fonts` (ver pubspec.yaml).
abstract final class Fuentes {
  /// Bebas Neue: títulos y totales.
  static const bebas = 'BebasNeue';

  /// Poppins: interfaz.
  static const poppins = 'Poppins';

  /// Space Mono: tickets térmicos.
  static const mono = 'SpaceMono';
}

/// Estilos de texto con las medidas del Figma.
///
/// [tracking] va en fracción del tamaño, como en Figma (2 % = 0.02).
/// [alto] es el interlineado en píxeles; si se omite se usa el «normal»
/// de la fuente, igual que `leading-[normal]` en el diseño.
abstract final class Tipo {
  /// Sin [alto], Bebas usa 1.2 del tamaño: es el «normal» de Figma (Flutter
  /// daría 1.3 y todo quedaría más alto que el diseño).
  static TextStyle bebas(
    double tamano, {
    Color color = Colores.texto,
    double tracking = 0,
    double? alto,
  }) => _estilo(
    Fuentes.bebas,
    tamano,
    FontWeight.w400,
    color,
    tracking,
    alto ?? tamano * 1.2,
  );

  /// Sin [alto], Poppins usa 1.5 del tamaño, el «normal» de Figma.
  static TextStyle poppins(
    double tamano, {
    FontWeight peso = FontWeight.w400,
    Color color = Colores.texto,
    double tracking = 0,
    double? alto,
  }) => _estilo(
    Fuentes.poppins,
    tamano,
    peso,
    color,
    tracking,
    alto ?? tamano * 1.5,
  );

  static TextStyle mono(
    double tamano, {
    FontWeight peso = FontWeight.w400,
    Color color = Colores.texto,
    double? alto,
  }) => _estilo(Fuentes.mono, tamano, peso, color, 0, alto);

  static TextStyle _estilo(
    String familia,
    double tamano,
    FontWeight peso,
    Color color,
    double tracking,
    double? alto,
  ) => TextStyle(
    fontFamily: familia,
    fontSize: tamano,
    fontWeight: peso,
    color: color,
    letterSpacing: tracking == 0 ? null : tamano * tracking,
    height: alto == null ? null : alto / tamano,
    leadingDistribution: TextLeadingDistribution.even,
  );
}

/// Pesos de Poppins que trae el proyecto.
abstract final class Peso {
  static const regular = FontWeight.w400;
  static const medium = FontWeight.w500;
  static const semibold = FontWeight.w600;
  static const bold = FontWeight.w700;
}
