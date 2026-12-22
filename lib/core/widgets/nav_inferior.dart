import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../tema/colores.dart';
import '../tema/tipografia.dart';
import 'icono.dart';

/// Pestañas de la navegación inferior, en el orden del Figma.
enum Pestana {
  mesas('Mesas', Icono.grid),
  comandas('Comandas', Icono.flame),
  ventas('Ventas', Icono.chart),
  inventario('Inventario', Icono.package),
  ajustes('Ajustes', Icono.sliders);

  const Pestana(this.etiqueta, this.icono);

  final String etiqueta;
  final Icono icono;

  /// Las que ve el mesero; el dueño ve todas.
  static const delMesero = [mesas, comandas];
}

/// Componente «Nav inferior» del Figma (390 × 80).
///
/// Cajero/mesero: Mesas y Comandas. Dueño: además Ventas, Inventario y
/// Ajustes.
class NavInferior extends StatelessWidget {
  const NavInferior({
    super.key,
    required this.activa,
    required this.pestanas,
    required this.alTocar,
  });

  final Pestana activa;
  final List<Pestana> pestanas;
  final ValueChanged<Pestana> alTocar;

  @override
  Widget build(BuildContext context) {
    // En el Figma el pie mide 18 px para la barra de gestos; si el celular
    // reserva más, se respeta.
    final abajo = math.max(18.0, MediaQuery.viewPaddingOf(context).bottom);
    return Container(
      height: 62 + abajo,
      padding: EdgeInsets.fromLTRB(8, 10, 8, 0),
      decoration: const BoxDecoration(
        color: Colores.superficie,
        border: Border(top: BorderSide(color: Colores.borde)),
      ),
      alignment: Alignment.topCenter,
      child: LayoutBuilder(
        builder: (context, limites) {
          // 70 px por pestaña como en el Figma; en pantallas angostas se
          // reparten el ancho para no desbordarse.
          final ancho = math.min(
            70.0,
            limites.maxWidth / Pestana.values.length,
          );
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: pestanas.length > 2
                ? MainAxisAlignment.spaceBetween
                : MainAxisAlignment.spaceEvenly,
            children: [
              for (final p in pestanas)
                _Pestana(
                  pestana: p,
                  activa: p == activa,
                  ancho: ancho,
                  alTocar: alTocar,
                ),
            ],
          );
        },
      ),
    );
  }
}

class _Pestana extends StatelessWidget {
  const _Pestana({
    required this.pestana,
    required this.activa,
    required this.ancho,
    required this.alTocar,
  });

  final Pestana pestana;
  final bool activa;
  final double ancho;
  final ValueChanged<Pestana> alTocar;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: activa,
      label: pestana.etiqueta,
      excludeSemantics: true,
      child: InkWell(
        onTap: () => alTocar(pestana),
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          width: ancho,
          child: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: activa ? Colores.fuego16 : null,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: IconoSvg(
                    pestana.icono,
                    tamano: 22,
                    color: activa ? Colores.fuego : Colores.texto3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  pestana.etiqueta,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.visible,
                  style: Tipo.poppins(
                    11,
                    peso: activa ? Peso.semibold : Peso.medium,
                    color: activa ? Colores.fuego : Colores.texto3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
