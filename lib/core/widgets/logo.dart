import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Logo «Al Barril de Keimy» a color, calcado del letrero (574 × 410).
class Logo extends StatelessWidget {
  const Logo({super.key, required this.ancho});

  final double ancho;

  static const proporcion = 574 / 410;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/logo/logo_color.svg',
      width: ancho,
      height: ancho / proporcion,
      semanticsLabel: 'Al Barril de Keimy',
    );
  }
}

/// Logo en blanco y negro (1 bit) para los tickets de la térmica.
class LogoMono extends StatelessWidget {
  const LogoMono({super.key, required this.ancho});

  final double ancho;

  static const proporcion = 300 / 214.286;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/logo/logo_mono.svg',
      width: ancho,
      height: ancho / proporcion,
      semanticsLabel: 'Al Barril de Keimy',
    );
  }
}
