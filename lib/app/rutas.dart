import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/widgets/nav_inferior.dart';
import '../pantallas/acceso_y_mesas/pagina_ingreso.dart';
import '../pantallas/acceso_y_mesas/pagina_mesas.dart';
import '../pantallas/acceso_y_mesas/pagina_pin.dart';
import '../pantallas/pagina_pendiente.dart';
import '../pantallas/sistema_visual/pagina_sistema_visual.dart';

/// Direcciones de las pantallas. Los números son los del Figma.
abstract final class Rutas {
  static const sistemaVisual = '/sistema-visual';

  // 1 · Acceso y mesas
  static const ingreso = '/ingreso'; // 01
  static const pin = '/ingreso/pin'; // 01b
  static const mesas = '/mesas'; // 02 (02b es una hoja sobre Mesas)

  // 2 · Pedido y comanda
  static const tomarPedido = '/pedido'; // 03 (04 es una hoja)
  static const revisarOrden = '/orden'; // 05
  static const comandas = '/comandas'; // 13

  // 4 · Administración
  static const ventas = '/ventas'; // 09
  static const inventario = '/inventario'; // 10
  static const ajustes = '/ajustes'; // 12
}

/// Las pestañas cambian sin animación, como en el prototipo.
Page<void> _sinTransicion(GoRouterState estado, Widget pagina) =>
    NoTransitionPage<void>(key: estado.pageKey, child: pagina);

/// [inicio] solo se usa en pruebas; en la app se arranca en `/` (→ Ingreso)
/// o en la ruta que pida `flutter run --route=...`.
GoRouter crearRouter({String? inicio}) {
  return GoRouter(
    initialLocation: inicio,
    routes: [
      GoRoute(path: '/', redirect: (_, _) => Rutas.ingreso),
      GoRoute(
        path: Rutas.sistemaVisual,
        builder: (_, _) => const PaginaSistemaVisual(),
      ),
      GoRoute(
        path: Rutas.ingreso,
        builder: (_, _) => const PaginaIngreso(),
        routes: [GoRoute(path: 'pin', builder: (_, _) => const PaginaPin())],
      ),
      GoRoute(
        path: Rutas.mesas,
        pageBuilder: (_, e) => _sinTransicion(e, const PaginaMesas()),
      ),
      GoRoute(
        path: Rutas.tomarPedido,
        builder: (_, _) => const PaginaPendiente(
          numero: '03',
          titulo: 'Tomar pedido',
          seccion: 2,
        ),
      ),
      GoRoute(
        path: Rutas.revisarOrden,
        builder: (_, _) => const PaginaPendiente(
          numero: '05',
          titulo: 'Revisar orden',
          seccion: 2,
        ),
      ),
      GoRoute(
        path: Rutas.comandas,
        pageBuilder: (_, e) => _sinTransicion(
          e,
          const PaginaPendiente(
            numero: '13',
            titulo: 'Comandas',
            seccion: 2,
            pestana: Pestana.comandas,
          ),
        ),
      ),
      GoRoute(
        path: Rutas.ventas,
        pageBuilder: (_, e) => _sinTransicion(
          e,
          const PaginaPendiente(
            numero: '09',
            titulo: 'Ventas',
            seccion: 4,
            pestana: Pestana.ventas,
          ),
        ),
      ),
      GoRoute(
        path: Rutas.inventario,
        pageBuilder: (_, e) => _sinTransicion(
          e,
          const PaginaPendiente(
            numero: '10',
            titulo: 'Inventario',
            seccion: 4,
            pestana: Pestana.inventario,
          ),
        ),
      ),
      GoRoute(
        path: Rutas.ajustes,
        pageBuilder: (_, e) => _sinTransicion(
          e,
          const PaginaPendiente(
            numero: '12',
            titulo: 'Ajustes',
            seccion: 4,
            pestana: Pestana.ajustes,
          ),
        ),
      ),
    ],
  );
}
