import 'dart:ui';

/// Paleta «Noche al barril» del Figma (sección 0 · Sistema visual).
///
/// Los nombres siguen las muestras del Figma. Las variantes con transparencia
/// usan el mismo canal alfa que el diseño (por ejemplo `#F9731629`).
abstract final class Colores {
  // Base
  static const fondo = Color(0xFF14100E);
  static const superficie = Color(0xFF211915);
  static const superficie2 = Color(0xFF2C221C);
  static const borde = Color(0xFF3D2E25);

  // Texto
  static const texto = Color(0xFFFFF4E6);
  static const texto2 = Color(0xFFB9A493);

  /// Texto apagado: pestañas inactivas, ayudas y avisos al pie.
  static const texto3 = Color(0xFF8A7667);

  /// Texto oscuro sobre botones de color (fuego, dorado).
  static const tinta = Color(0xFF111111);

  /// Texto secundario sobre la barra naranja del pedido.
  static const tintaFuego = Color(0xFF3B1A06);

  // Marca y estados
  static const fuego = Color(0xFFF97316);
  static const brasa = Color(0xFFEA580C);
  static const dorado = Color(0xFFFBBF24);
  static const alerta = Color(0xFFEF4444);
  static const pagado = Color(0xFF22C55E);
  static const nequi = Color(0xFFDA0081);

  // Botón de Google
  static const blanco = Color(0xFFFFFFFF);
  static const textoGoogle = Color(0xFF1F1F1F);

  // Transparencias usadas en el diseño
  static const fuego12 = Color(0x1FF97316);
  static const fuego14 = Color(0x24F97316);
  static const fuego15 = Color(0x26F97316);
  static const fuego16 = Color(0x29F97316);
  static const fuego18 = Color(0x2EF97316);
  static const fuego35 = Color(0x59F97316);
  static const fuego45 = Color(0x73F97316);
  static const fuego60 = Color(0x99F97316);
  static const fuego90 = Color(0xE6F97316);
  static const dorado12 = Color(0x1FFBBF24);
  static const dorado14 = Color(0x24FBBF24);
  static const dorado10 = Color(0x1AFBBF24);
  static const dorado35 = Color(0x59FBBF24);
  static const dorado50 = Color(0x80FBBF24);
  static const dorado90 = Color(0xE6FBBF24);
  static const alerta10 = Color(0x1AEF4444);
  static const alerta14 = Color(0x24EF4444);
  static const alerta40 = Color(0x66EF4444);
  static const pagado08 = Color(0x1422C55E);
  static const pagado10 = Color(0x1A22C55E);
  static const pagado12 = Color(0x1F22C55E);
  static const pagado14 = Color(0x2422C55E);
  static const pagado16 = Color(0x2922C55E);
  static const pagado18 = Color(0x2E22C55E);
  static const pagado35 = Color(0x5922C55E);
  static const pagado40 = Color(0x6622C55E);
  static const nequi14 = Color(0x24DA0081);
  static const nequi18 = Color(0x2EDA0081);

  /// Fondo oscuro detrás de las hojas inferiores.
  static const velo = Color(0x9E000000);

  /// Velo de la hoja «Nota para cocina» (04), un poco más claro.
  static const velo60 = Color(0x99000000);

  /// Etiqueta sobre la vista previa del ticket («Tamaño real 58 mm»).
  static const veloEtiqueta = Color(0x8C000000);

  // Ticket térmico
  static const papel = Color(0xFFFCFBF7);
  static const tintaTicket = Color(0xFF121212);
  static const sombraTicket = Color(0x80000000);

  /// Sombra del botón flotante «Nueva orden».
  static const sombraFuego = Color(0x66FA7317);
  static const sombraFuego35 = Color(0x59FA7317);
}
