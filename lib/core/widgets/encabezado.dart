import 'package:material_ui/material_ui.dart';

import '../tema/colores.dart';
import '../tema/tipografia.dart';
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
              Text(contexto, style: Tipo.poppins(12, color: Colores.texto2)),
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

/// Aviso del respaldo en Drive («Respaldado» en verde).
class ChipRespaldo extends StatelessWidget {
  const ChipRespaldo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const IconoSvg(Icono.cloud, tamano: 16, color: Colores.pagado),
          const SizedBox(width: 6),
          Text(
            'Respaldado',
            style: Tipo.poppins(11, peso: Peso.medium, color: Colores.pagado),
          ),
        ],
      ),
    );
  }
}

/// Círculo de 40 px con el ícono de usuario.
class AvatarUsuario extends StatelessWidget {
  const AvatarUsuario({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: Colores.superficie2,
        shape: BoxShape.circle,
      ),
      child: const IconoSvg(
        Icono.user,
        tamano: 20,
        color: Colores.texto2,
        etiqueta: 'Usuario',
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
