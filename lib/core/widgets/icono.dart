import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Íconos del Figma (Lucide), exportados tal cual a `assets/icons`.
///
/// Se usan los SVG del diseño y no un paquete de íconos porque el Figma usa
/// trazos de una versión anterior de Lucide (por ejemplo el gráfico y los
/// deslizadores): así quedan idénticos.
///
/// Las variantes `…Grueso` tienen el trazo más grueso, como los botones
/// naranja del pedido (2.5 en vez de 2) o el check de pago registrado (3).
enum Icono {
  alert,
  back,
  bag,
  bike,
  book,
  bt,
  camera,
  cash,
  chart,
  check,
  checkGrueso,
  chev,
  clock,
  cloud,
  copy,
  del,
  download,
  eye,
  flame,

  /// «G» de Google a color: se dibuja sin [IconoSvg.color].
  google,
  grid,
  info,
  lock,
  minus,
  minusGrueso,
  msg,
  package,
  pencil,
  phone,
  pin,
  plus,
  plusGrueso,
  printer,
  qr,
  refresh,
  right,
  scissors,
  search,
  share,
  sliders,
  store,
  truck,
  up,
  user,
  users,
  wifioff,
  x;

  /// `minusGrueso` → `assets/icons/minus_grueso.svg`.
  String get ruta {
    final archivo = name.replaceAllMapped(
      RegExp('[A-Z]'),
      (m) => '_${m[0]!.toLowerCase()}',
    );
    return 'assets/icons/$archivo.svg';
  }
}

/// Dibuja un [Icono] del tamaño y color pedidos.
///
/// Es decorativo por defecto (no lo lee TalkBack); pasa [etiqueta] cuando el
/// ícono va solo, sin texto al lado.
class IconoSvg extends StatelessWidget {
  const IconoSvg(
    this.icono, {
    super.key,
    this.tamano = 20,
    this.color,
    this.etiqueta,
  });

  final Icono icono;
  final double tamano;
  final Color? color;
  final String? etiqueta;

  @override
  Widget build(BuildContext context) {
    final dibujo = SvgPicture.asset(
      icono.ruta,
      width: tamano,
      height: tamano,
      colorFilter: color == null
          ? null
          : ColorFilter.mode(color!, BlendMode.srcIn),
      excludeFromSemantics: etiqueta == null,
      semanticsLabel: etiqueta,
    );
    return SizedBox.square(dimension: tamano, child: dibujo);
  }
}
