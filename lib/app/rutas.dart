import 'package:go_router/go_router.dart';

import '../pantallas/sistema_visual/pagina_sistema_visual.dart';

/// Direcciones de las pantallas. Los números son los del Figma.
abstract final class Rutas {
  static const sistemaVisual = '/sistema-visual';
}

GoRouter crearRouter() {
  return GoRouter(
    routes: [
      GoRoute(path: '/', redirect: (_, _) => Rutas.sistemaVisual),
      GoRoute(
        path: Rutas.sistemaVisual,
        builder: (_, _) => const PaginaSistemaVisual(),
      ),
    ],
  );
}
