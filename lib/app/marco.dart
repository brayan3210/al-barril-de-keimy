import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/widgets/nav_inferior.dart';
import 'rutas.dart';
import 'sesion.dart';

/// Pantalla de pestaña: cuerpo dentro de la zona segura y nav inferior según
/// el rol (el mesero solo ve Mesas y Comandas).
class MarcoConNav extends StatelessWidget {
  const MarcoConNav({
    super.key,
    required this.pestana,
    required this.cuerpo,
    this.flotante,
    this.margenFlotante = 24,
  });

  final Pestana pestana;
  final Widget cuerpo;

  /// Botón flotante (por ejemplo «Nueva orden»), a 20 px del borde derecho y
  /// 24 px sobre la nav, como en el Figma.
  final Widget? flotante;

  /// Distancia del botón flotante a la nav (24 en Mesas, 16 en Inventario).
  final double margenFlotante;

  static String rutaDe(Pestana p) => switch (p) {
    Pestana.mesas => Rutas.mesas,
    Pestana.comandas => Rutas.comandas,
    Pestana.ventas => Rutas.ventas,
    Pestana.inventario => Rutas.inventario,
    Pestana.ajustes => Rutas.ajustes,
  };

  @override
  Widget build(BuildContext context) {
    final sesion = AlcanceSesion.de(context);
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: SafeArea(bottom: false, child: cuerpo)),
          if (flotante != null)
            Positioned(right: 20, bottom: margenFlotante, child: flotante!),
        ],
      ),
      bottomNavigationBar: NavInferior(
        activa: pestana,
        pestanas: sesion.esDuenio ? Pestana.values : Pestana.delMesero,
        alTocar: (p) => context.go(rutaDe(p)),
      ),
    );
  }
}
