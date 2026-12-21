import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

/// Borde punteado redondeado (mesa libre en el Figma: trazo 6, espacio 4).
class BordePunteado extends StatelessWidget {
  const BordePunteado({
    super.key,
    required this.child,
    required this.color,
    this.radio = 18,
    this.grosor = 1.5,
    this.trazo = 6,
    this.espacio = 4,
  });

  final Widget child;
  final Color color;
  final double radio;
  final double grosor;
  final double trazo;
  final double espacio;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      foregroundPainter: _PintorPunteado(
        color: color,
        radio: radio,
        grosor: grosor,
        trazo: trazo,
        espacio: espacio,
      ),
      child: child,
    );
  }
}

class _PintorPunteado extends CustomPainter {
  _PintorPunteado({
    required this.color,
    required this.radio,
    required this.grosor,
    required this.trazo,
    required this.espacio,
  });

  final Color color;
  final double radio;
  final double grosor;
  final double trazo;
  final double espacio;

  @override
  void paint(Canvas canvas, Size size) {
    // El borde va por dentro, como en Figma (stroke inside).
    final mitad = grosor / 2;
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(mitad, mitad, size.width - grosor, size.height - grosor),
      Radius.circular(radio - mitad),
    );
    final pincel = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = grosor;
    for (final metrica in (Path()..addRRect(rect)).computeMetrics()) {
      var d = 0.0;
      while (d < metrica.length) {
        final fin = (d + trazo).clamp(0, metrica.length).toDouble();
        canvas.drawPath(metrica.extractPath(d, fin), pincel);
        d += trazo + espacio;
      }
    }
  }

  @override
  bool shouldRepaint(_PintorPunteado viejo) =>
      viejo.color != color ||
      viejo.radio != radio ||
      viejo.grosor != grosor ||
      viejo.trazo != trazo ||
      viejo.espacio != espacio;
}

/// Resplandor naranja difuso detrás del logo (pantalla 01).
///
/// Círculo de [diametro] con desenfoque gaussiano 60, igual al «Ellipse» del
/// Figma.
class Brillo extends StatelessWidget {
  const Brillo({
    super.key,
    required this.color,
    this.diametro = 420,
    this.desenfoque = 60,
  });

  final Color color;
  final double diametro;
  final double desenfoque;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ImageFiltered(
        imageFilter: ui.ImageFilter.blur(
          sigmaX: desenfoque,
          sigmaY: desenfoque,
          tileMode: TileMode.decal,
        ),
        child: SizedBox.square(
          dimension: diametro,
          child: DecoratedBox(
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
        ),
      ),
    );
  }
}

/// Punto de color de los chips y tarjetas de mesa.
class Punto extends StatelessWidget {
  const Punto({super.key, required this.color, this.tamano = 8});

  final Color color;
  final double tamano;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: tamano,
      child: DecoratedBox(
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}
