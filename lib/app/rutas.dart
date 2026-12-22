import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../pantallas/acceso_y_mesas/pagina_ingreso.dart';
import '../pantallas/acceso_y_mesas/pagina_mesas.dart';
import '../pantallas/acceso_y_mesas/pagina_pin.dart';
import '../pantallas/administracion/pagina_ajustes.dart';
import '../pantallas/administracion/pagina_cierre_caja.dart';
import '../pantallas/administracion/pagina_entrada_mercancia.dart';
import '../pantallas/administracion/pagina_imprimir_cierre.dart';
import '../pantallas/administracion/pagina_inventario.dart';
import '../pantallas/administracion/pagina_ventas.dart';
import '../pantallas/cobro/pagina_cobrar.dart';
import '../pantallas/cobro/pagina_imprimir_recibo.dart';
import '../pantallas/cobro/pagina_pago_registrado.dart';
import '../pantallas/cobro/pagina_transferencia.dart';
import '../pantallas/pagina_pendiente.dart';
import '../pantallas/pedido_y_comanda/pagina_comandas.dart';
import '../pantallas/pedido_y_comanda/pagina_imprimir_comanda.dart';
import '../pantallas/pedido_y_comanda/pagina_revisar_orden.dart';
import '../pantallas/pedido_y_comanda/pagina_tomar_pedido.dart';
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
  static const imprimirComanda = '/comanda'; // 14

  // 3 · Cobro
  static const cobrar = '/cobro'; // 06
  static const transferencia = '/cobro/transferencia'; // 07
  static const pagoRegistrado = '/pago'; // 08
  static const imprimirRecibo = '/recibo'; // 15

  // 4 · Administración
  static const ventas = '/ventas'; // 09
  static const cierreCaja = '/caja'; // 16
  static const imprimirCierre = '/caja/cierre'; // 16b
  static const inventario = '/inventario'; // 10
  static const entradaMercancia = '/inventario/entrada'; // 17
  static const ajustes = '/ajustes'; // 12
  static const menu = '/ajustes/menu'; // 11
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
        builder: (_, _) => const PaginaTomarPedido(),
      ),
      GoRoute(
        path: Rutas.revisarOrden,
        builder: (_, _) => const PaginaRevisarOrden(),
      ),
      GoRoute(
        path: Rutas.comandas,
        pageBuilder: (_, e) => _sinTransicion(e, const PaginaComandas()),
      ),
      GoRoute(
        path: Rutas.imprimirComanda,
        builder: (_, _) => const PaginaImprimirComanda(),
      ),
      GoRoute(
        path: Rutas.cobrar,
        builder: (_, _) => const PaginaCobrar(),
        routes: [
          GoRoute(
            path: 'transferencia',
            builder: (_, _) => const PaginaTransferencia(),
          ),
        ],
      ),
      GoRoute(
        path: Rutas.pagoRegistrado,
        builder: (_, _) => const PaginaPagoRegistrado(),
      ),
      GoRoute(
        path: Rutas.imprimirRecibo,
        builder: (_, _) => const PaginaImprimirRecibo(),
      ),
      GoRoute(
        path: Rutas.ventas,
        pageBuilder: (_, e) => _sinTransicion(e, const PaginaVentas()),
      ),
      GoRoute(
        path: Rutas.cierreCaja,
        builder: (_, _) => const PaginaCierreCaja(),
        routes: [
          GoRoute(
            path: 'cierre',
            builder: (_, _) => const PaginaImprimirCierre(),
          ),
        ],
      ),
      GoRoute(
        path: Rutas.inventario,
        pageBuilder: (_, e) => _sinTransicion(e, const PaginaInventario()),
        routes: [
          GoRoute(
            path: 'entrada',
            builder: (_, _) => const PaginaEntradaMercancia(),
          ),
        ],
      ),
      GoRoute(
        path: Rutas.ajustes,
        pageBuilder: (_, e) => _sinTransicion(e, const PaginaAjustes()),
        routes: [
          GoRoute(
            path: 'menu',
            builder: (_, _) => const PaginaPendiente(
              numero: '11',
              titulo: 'Menú y precios',
              seccion: 4,
            ),
          ),
        ],
      ),
    ],
  );
}
