import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../app/marco.dart';
import '../app/rutas.dart';
import '../core/tema/colores.dart';
import '../core/tema/tipografia.dart';
import '../core/widgets/botones.dart';
import '../core/widgets/nav_inferior.dart';

/// Marcador para una pantalla del Figma que llega en una sección posterior.
///
/// Permite recorrer la navegación del prototipo mientras se construye; cada
/// sección reemplaza los suyos.
class PaginaPendiente extends StatelessWidget {
  const PaginaPendiente({
    super.key,
    required this.numero,
    required this.titulo,
    required this.seccion,
    this.pestana,
  });

  final String numero;
  final String titulo;
  final int seccion;

  /// Si es una pantalla de pestaña, se muestra con la nav inferior.
  final Pestana? pestana;

  @override
  Widget build(BuildContext context) {
    final cuerpo = Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (pestana == null)
            BotonIcono.atras(
              alTocar: () =>
                  context.canPop() ? context.pop() : context.go(Rutas.mesas),
            ),
          const SizedBox(height: 16),
          Text(numero, style: Tipo.poppins(12, color: Colores.texto2)),
          Text(titulo.toUpperCase(), style: Tipo.bebas(40, tracking: 0.02)),
          const SizedBox(height: 8),
          Text(
            'Esta pantalla llega en la sección $seccion.',
            style: Tipo.poppins(14, color: Colores.texto2),
          ),
        ],
      ),
    );
    if (pestana != null) {
      return MarcoConNav(pestana: pestana!, cuerpo: cuerpo);
    }
    return Scaffold(body: SafeArea(child: cuerpo));
  }
}
