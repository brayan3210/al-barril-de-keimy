import 'package:material_ui/material_ui.dart';

import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';

/// «QR del negocio (placeholder)» del Figma: 200 × 200, módulos de 8 px.
///
/// No es un QR que se pueda leer. El QR real del negocio se carga como
/// imagen en Ajustes → Medios de pago.
class QrMuestra extends StatelessWidget {
  const QrMuestra({super.key, this.letraCentro, this.colorCentro});

  /// Letra del sello del centro («N» de Nequi); sin ella no hay sello.
  final String? letraCentro;
  final Color? colorCentro;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Código QR de ejemplo',
      child: Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: Colores.blanco,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            const Positioned.fill(child: CustomPaint(painter: _PintorQr())),
            if (letraCentro != null)
              Positioned(
                left: 80,
                top: 80,
                child: Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colorCentro ?? Colores.nequi,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colores.blanco, width: 3),
                  ),
                  child: Text(
                    letraCentro!,
                    style: Tipo.bebas(26, color: Colores.blanco),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PintorQr extends CustomPainter {
  const _PintorQr();

  /// Módulos (columna, fila) del dibujo del Figma, sin los tres buscadores.
  /// Los de la última fila van debajo del sello del centro.
  static const _modulos = [
    (10, 5), (13, 5), (11, 6), (12, 6), (13, 6), (14, 6), (10, 7), (12, 7), //
    (13, 7), (13, 8), (12, 9), (8, 10), (15, 10), (16, 10), (18, 10), //
    (2, 11), (4, 11), (5, 11), (7, 11), (9, 11), (16, 11), (19, 11), //
    (20, 11), (3, 12), (4, 12), (6, 12), (16, 12), (17, 12), (18, 12), //
    (3, 13), (5, 13), (6, 13), (8, 13), (17, 13), (18, 13), (20, 13), //
    (7, 14), (9, 14), (15, 14), (17, 14), (19, 14), (20, 14), (11, 15), //
    (12, 15), (13, 15), (16, 15), (17, 15), (22, 15), (11, 16), (13, 16), //
    (16, 16), (17, 16), (18, 16), (20, 16), (22, 16), (11, 17), (12, 17), //
    (13, 17), (14, 17), (17, 17), (18, 17), (19, 17), (11, 18), (12, 18), //
    (16, 18), (17, 18), (21, 18), (22, 18), (11, 19), (14, 19), (16, 19), //
    (10, 20), (11, 20), (15, 20), (20, 20), (21, 20), (10, 21), (11, 21), //
    (12, 21), (14, 21), (16, 21), (17, 21), (18, 21), (20, 21), (21, 21), //
    (10, 22), (12, 22), (14, 22), (16, 22), (17, 22), (18, 22), (19, 22), //
    (22, 22), //
    (10, 10), (10, 12), (10, 13), (11, 11), (11, 14), (12, 12), (13, 10), //
    (14, 10),
  ];

  static const _buscadores = [Offset(16, 16), Offset(128, 16), Offset(16, 128)];

  @override
  void paint(Canvas canvas, Size size) {
    final tinta = Paint()..color = Colores.tinta;
    final blanco = Paint()..color = Colores.blanco;

    RRect caja(double x, double y, double lado, double radio) =>
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, y, lado, lado),
          Radius.circular(radio),
        );

    for (final (c, f) in _modulos) {
      canvas.drawRRect(caja(c * 8.0, f * 8.0, 8, 1.5), tinta);
    }
    for (final b in _buscadores) {
      canvas.drawRRect(caja(b.dx, b.dy, 56, 6), tinta);
      canvas.drawRRect(caja(b.dx + 8, b.dy + 8, 40, 3), blanco);
      canvas.drawRRect(caja(b.dx + 16, b.dy + 16, 24, 3), tinta);
    }
  }

  @override
  bool shouldRepaint(_PintorQr oldDelegate) => false;
}
