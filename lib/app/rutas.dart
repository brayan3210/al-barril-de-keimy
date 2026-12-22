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
import '../pantallas/administracion/pagina_medios_pago.dart';
import '../pantallas/administracion/pagina_menu.dart';
import '../pantallas/administracion/pagina_negocio.dart';
import '../pantallas/administracion/pagina_usuarios.dart';
import '../pantallas/administracion/pagina_ventas.dart';
import '../pantallas/cobro/pagina_cobrar.dart';
import '../pantallas/cobro/pagina_imprimir_recibo.dart';
import '../pantallas/cobro/pagina_pago_registrado.dart';
import '../pantallas/cobro/pagina_transferencia.dart';
import '../pantallas/pedido_y_comanda/pagina_comandas.dart';
import '../pantallas/pedido_y_comanda/pagina_imprimir_comanda.dart';
import '../pantallas/pedido_y_comanda/pagina_revisar_orden.dart';
import '../pantallas/pedido_y_comanda/pagina_tomar_pedido.dart';
import '../pantallas/sistema_visual/pagina_sistema_visual.dart';
import '../datos/base/tablas.dart' show MetodoPago;
import '../datos/repos/repo_ordenes.dart';
import 'sesion.dart';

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

  /// 03 de una orden que ya existe (sin orden: [tomarPedido] con el
  /// borrador como `extra`).
  static String pedidoDe(int orden) => '$tomarPedido/$orden';
  static String ordenDe(int orden) => '$revisarOrden/$orden';

  /// 14 con lo nuevo de la orden (se envía a cocina al imprimir).
  static String enviarComanda(int orden) => '$imprimirComanda/orden/$orden';

  /// 14 para reimprimir una comanda ya enviada.
  static String reimprimir(int comanda) => '$imprimirComanda/$comanda';

  // 3 · Cobro
  static const cobrar = '/cobro'; // 06
  static const transferencia = '/cobro/transferencia'; // 07
  static const pagoRegistrado = '/pago'; // 08
  static const imprimirRecibo = '/recibo'; // 15

  static String cobrarDe(int orden) => '$cobrar/$orden';
  static String transferenciaDe(int orden, MetodoPago metodo, int monto) =>
      '$cobrar/$orden/transferencia?metodo=${metodo.name}&monto=$monto';
  static String pagoDe(int orden) => '$pagoRegistrado/$orden';
  static String cierreDe(int turno) => '$imprimirCierre/$turno';
  static String reciboDe(int orden) => '$imprimirRecibo/$orden';

  // 4 · Administración
  static const ventas = '/ventas'; // 09
  static const cierreCaja = '/caja'; // 16
  static const imprimirCierre = '/cierre'; // 16b
  static const inventario = '/inventario'; // 10
  static const entradaMercancia = '/inventario/entrada'; // 17
  static const ajustes = '/ajustes'; // 12
  static const menu = '/ajustes/menu'; // 11
  static const usuarios = '/ajustes/usuarios';
  static const negocio = '/ajustes/negocio';
  static const mediosPago = '/ajustes/pagos';
}

/// Las pestañas cambian sin animación, como en el prototipo.
Page<void> _sinTransicion(GoRouterState estado, Widget pagina) =>
    NoTransitionPage<void>(key: estado.pageKey, child: pagina);

int _id(GoRouterState e, String nombre) => int.parse(e.pathParameters[nombre]!);

/// Pantallas que se ven sin haber entrado.
const _publicas = {Rutas.ingreso, Rutas.pin, Rutas.sistemaVisual};

/// Pantallas del dueño (el mesero solo ve Mesas, Comandas, el pedido y el
/// cobro).
const _delDuenio = [
  Rutas.ventas,
  Rutas.cierreCaja,
  Rutas.imprimirCierre,
  Rutas.inventario,
  Rutas.ajustes,
];

/// Sin sesión se va a Ingreso; con sesión, Ingreso lleva a Mesas; el mesero
/// no entra a las pantallas del dueño.
String? _guardia(Sesion sesion, GoRouterState estado) {
  final ruta = estado.matchedLocation;
  if (!sesion.activa) return _publicas.contains(ruta) ? null : Rutas.ingreso;
  if (ruta == Rutas.ingreso || ruta == Rutas.pin) return Rutas.mesas;
  if (!sesion.esDuenio && _delDuenio.any(ruta.startsWith)) return Rutas.mesas;
  return null;
}

/// [inicio] solo se usa en pruebas; en la app se arranca en `/` (→ Ingreso
/// o Mesas si hay sesión) o en la ruta que pida `flutter run --route=...`.
GoRouter crearRouter(Sesion sesion, {String? inicio}) {
  return GoRouter(
    initialLocation: inicio,
    refreshListenable: sesion,
    redirect: (_, estado) => _guardia(sesion, estado),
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
        // Sin borrador (por ejemplo, al volver a abrir la app aquí) no hay
        // qué pedir: va a Mesas.
        redirect: (_, e) => e.extra is BorradorOrden ? null : Rutas.mesas,
        builder: (_, e) =>
            PaginaTomarPedido(borrador: e.extra! as BorradorOrden),
      ),
      GoRoute(
        path: '${Rutas.tomarPedido}/:orden',
        builder: (_, e) => PaginaTomarPedido(ordenId: _id(e, 'orden')),
      ),
      GoRoute(
        path: '${Rutas.revisarOrden}/:orden',
        builder: (_, e) => PaginaRevisarOrden(ordenId: _id(e, 'orden')),
      ),
      GoRoute(
        path: Rutas.comandas,
        pageBuilder: (_, e) => _sinTransicion(e, const PaginaComandas()),
      ),
      GoRoute(
        path: '${Rutas.imprimirComanda}/orden/:orden',
        builder: (_, e) => PaginaImprimirComanda(ordenId: _id(e, 'orden')),
      ),
      GoRoute(
        path: '${Rutas.imprimirComanda}/:comanda',
        builder: (_, e) => PaginaImprimirComanda(comandaId: _id(e, 'comanda')),
      ),
      GoRoute(
        path: '${Rutas.cobrar}/:orden',
        builder: (_, e) => PaginaCobrar(ordenId: _id(e, 'orden')),
        routes: [
          GoRoute(
            path: 'transferencia',
            builder: (_, e) => PaginaTransferencia(
              ordenId: _id(e, 'orden'),
              metodo: MetodoPago.values.byName(
                e.uri.queryParameters['metodo'] ?? 'nequi',
              ),
              monto: int.parse(e.uri.queryParameters['monto'] ?? '0'),
            ),
          ),
        ],
      ),
      GoRoute(
        path: '${Rutas.pagoRegistrado}/:orden',
        builder: (_, e) => PaginaPagoRegistrado(ordenId: _id(e, 'orden')),
      ),
      GoRoute(
        path: '${Rutas.imprimirRecibo}/:orden',
        builder: (_, e) => PaginaImprimirRecibo(ordenId: _id(e, 'orden')),
      ),
      GoRoute(
        path: Rutas.ventas,
        pageBuilder: (_, e) => _sinTransicion(e, const PaginaVentas()),
      ),
      GoRoute(
        path: Rutas.cierreCaja,
        builder: (_, _) => const PaginaCierreCaja(),
      ),
      GoRoute(
        path: '${Rutas.imprimirCierre}/:turno',
        builder: (_, e) => PaginaImprimirCierre(turnoId: _id(e, 'turno')),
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
          GoRoute(path: 'menu', builder: (_, _) => const PaginaMenu()),
          GoRoute(path: 'usuarios', builder: (_, _) => const PaginaUsuarios()),
          GoRoute(path: 'negocio', builder: (_, _) => const PaginaNegocio()),
          GoRoute(path: 'pagos', builder: (_, _) => const PaginaMediosPago()),
        ],
      ),
    ],
  );
}
