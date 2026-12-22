import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../tema/colores.dart';
import '../tema/tipografia.dart';
import 'botones.dart';
import 'icono.dart';

/// Encabezado de las pantallas de pestaña: línea de contexto (Poppins 12) y
/// título grande (Bebas 40), con controles a la derecha.
class Encabezado extends StatelessWidget {
  const Encabezado({
    super.key,
    required this.contexto,
    required this.titulo,
    this.derecha = const [],
  });

  final String contexto;
  final String titulo;
  final List<Widget> derecha;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // En una sola línea, como en el Figma (puede llegar al borde
              // de los botones de la derecha).
              Text(
                contexto,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.visible,
                style: Tipo.poppins(12, color: Colores.texto2),
              ),
              Text(titulo, style: Tipo.bebas(40, tracking: 0.02)),
            ],
          ),
        ),
        for (final (i, w) in derecha.indexed) ...[
          if (i > 0) const SizedBox(width: 8),
          w,
        ],
      ],
    );
  }
}

/// Encabezado de las pantallas de detalle: botón atrás, título Bebas 30 y
/// una línea de contexto, con un control opcional a la derecha.
///
/// Atrás vuelve a la pantalla anterior; si se llegó directo (por ejemplo
/// con `--route`), va a [siNoHayAnterior].
class EncabezadoConAtras extends StatelessWidget {
  const EncabezadoConAtras({
    super.key,
    required this.titulo,
    required this.subtitulo,
    required this.siNoHayAnterior,
    this.derecha,
  });

  final String titulo;
  final String subtitulo;
  final String siNoHayAnterior;
  final Widget? derecha;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        BotonIcono.atras(
          alTocar: () =>
              context.canPop() ? context.pop() : context.go(siNoHayAnterior),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Tipo.bebas(30, tracking: 0.02),
              ),
              Text(
                subtitulo,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Tipo.poppins(12, color: Colores.texto2),
              ),
            ],
          ),
        ),
        if (derecha != null) ...[const SizedBox(width: 12), derecha!],
      ],
    );
  }
}

/// Chip pequeño con ícono y texto de estado (Respaldado, Impresora OK).
class ChipAviso extends StatelessWidget {
  const ChipAviso({
    super.key,
    required this.icono,
    required this.texto,
    this.tamanoIcono = 16,
    this.color = Colores.pagado,
    this.fondo = Colores.superficie,
  });

  final Icono icono;
  final String texto;
  final double tamanoIcono;
  final Color color;
  final Color fondo;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconoSvg(icono, tamano: tamanoIcono, color: color),
          const SizedBox(width: 6),
          Text(
            texto,
            style: Tipo.poppins(11, peso: Peso.medium, color: color),
          ),
        ],
      ),
    );
  }
}

/// Aviso del respaldo en Drive («Respaldado» en verde).
class ChipRespaldo extends StatelessWidget {
  const ChipRespaldo({super.key, this.respaldado = true});

  /// Verde si hay un respaldo reciente; dorado si no.
  final bool respaldado;

  @override
  Widget build(BuildContext context) => respaldado
      ? const ChipAviso(icono: Icono.cloud, texto: 'Respaldado')
      : const ChipAviso(
          icono: Icono.cloud,
          texto: 'Sin respaldo',
          color: Colores.dorado,
          fondo: Colores.dorado12,
        );
}

/// Círculo de 40 px con el ícono de usuario.
class AvatarUsuario extends StatelessWidget {
  const AvatarUsuario({super.key, this.alTocar});

  /// Abre la hoja de la sesión (quién entró y «Cerrar sesión»).
  final VoidCallback? alTocar;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      height: 40,
      child: Pulsable(
        alTocar: alTocar,
        color: Colores.superficie2,
        radio: 20,
        etiqueta: 'Usuario',
        child: const Center(
          child: IconoSvg(Icono.user, tamano: 20, color: Colores.texto2),
        ),
      ),
    );
  }
}

/// Chip de conteo con punto de color (Libres 5, Ocupadas 3…).
class ChipConteo extends StatelessWidget {
  const ChipConteo({
    super.key,
    required this.texto,
    required this.color,
    required this.fondo,
  });

  final String texto;
  final Color color;
  final Color fondo;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: const SizedBox.square(dimension: 8),
          ),
          const SizedBox(width: 6),
          Text(
            texto,
            style: Tipo.poppins(12, peso: Peso.semibold, color: color),
          ),
        ],
      ),
    );
  }
}
