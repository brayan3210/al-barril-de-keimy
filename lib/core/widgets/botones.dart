import 'package:material_ui/material_ui.dart';

import '../tema/colores.dart';
import '../tema/tipografia.dart';
import 'icono.dart';

/// Superficie tocable con el fondo, borde y radio del diseño, y efecto de
/// toque (ripple) recortado a su forma.
class Pulsable extends StatelessWidget {
  const Pulsable({
    super.key,
    required this.child,
    this.alTocar,
    this.color,
    this.radio = 16,
    this.borde,
    this.etiqueta,
    this.seleccionado,
  });

  final Widget child;
  final VoidCallback? alTocar;
  final Color? color;
  final double radio;
  final BorderSide? borde;

  /// Nombre para TalkBack cuando el contenido no lo dice solo.
  final String? etiqueta;
  final bool? seleccionado;

  @override
  Widget build(BuildContext context) {
    final forma = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radio),
      side: borde ?? BorderSide.none,
    );
    return Semantics(
      button: alTocar != null,
      selected: seleccionado,
      label: etiqueta,
      child: Material(
        color: color ?? Colors.transparent,
        shape: forma,
        clipBehavior: Clip.antiAlias,
        child: InkWell(onTap: alTocar, customBorder: forma, child: child),
      ),
    );
  }
}

/// Botón principal naranja (alto 56, radio 16, Poppins Bold 16).
class BotonPrimario extends StatelessWidget {
  const BotonPrimario({
    super.key,
    required this.texto,
    required this.alTocar,
    this.icono,
    this.ancho = double.infinity,
    this.alto = 56,
    this.radio = 16,
    this.color = Colores.fuego,
  });

  final String texto;
  final VoidCallback? alTocar;
  final Icono? icono;
  final double ancho;
  final double alto;
  final double radio;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ancho,
      height: alto,
      child: Pulsable(
        alTocar: alTocar,
        color: color,
        radio: radio,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icono != null) ...[
              IconoSvg(icono!, tamano: 22, color: Colores.tinta),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                texto,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Tipo.poppins(16, peso: Peso.bold, color: Colores.tinta),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Botón secundario con borde (alto 56, radio 16, borde 1.5).
class BotonContorno extends StatelessWidget {
  const BotonContorno({
    super.key,
    required this.texto,
    required this.alTocar,
    this.icono,
    this.ancho = double.infinity,
    this.alto = 56,
  });

  final String texto;
  final VoidCallback? alTocar;
  final Icono? icono;
  final double ancho;
  final double alto;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ancho,
      height: alto,
      child: Pulsable(
        alTocar: alTocar,
        radio: 16,
        borde: const BorderSide(color: Colores.borde, width: 1.5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icono != null) ...[
              IconoSvg(icono!, tamano: 20, color: Colores.texto),
              const SizedBox(width: 10),
            ],
            Flexible(
              child: Text(
                texto,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Tipo.poppins(15, peso: Peso.medium),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Botón cuadrado de solo ícono («IconBtn» del Figma).
///
/// Variante grande: 44 px, fondo superficie, ícono 20 (atrás).
/// Variante de hoja: 40 px, fondo superficie 2, ícono 18 (cerrar).
class BotonIcono extends StatelessWidget {
  const BotonIcono({
    super.key,
    required this.icono,
    required this.etiqueta,
    required this.alTocar,
    this.tamano = 44,
    this.tamanoIcono = 20,
    this.color = Colores.superficie,
    this.colorIcono = Colores.texto,
  });

  /// Atrás (44 px).
  const BotonIcono.atras({super.key, required this.alTocar})
    : icono = Icono.back,
      etiqueta = 'Atrás',
      tamano = 44,
      tamanoIcono = 20,
      color = Colores.superficie,
      colorIcono = Colores.texto;

  /// Cerrar hoja (40 px).
  const BotonIcono.cerrar({super.key, required this.alTocar})
    : icono = Icono.x,
      etiqueta = 'Cerrar',
      tamano = 40,
      tamanoIcono = 18,
      color = Colores.superficie2,
      colorIcono = Colores.texto;

  final Icono icono;
  final String etiqueta;
  final VoidCallback? alTocar;
  final double tamano;
  final double tamanoIcono;
  final Color color;
  final Color colorIcono;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: tamano,
      child: Pulsable(
        alTocar: alTocar,
        color: color,
        radio: 14,
        etiqueta: etiqueta,
        child: Center(
          child: IconoSvg(icono, tamano: tamanoIcono, color: colorIcono),
        ),
      ),
    );
  }
}
