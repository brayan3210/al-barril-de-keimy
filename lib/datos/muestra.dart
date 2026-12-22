import '../core/widgets/ticket_termico.dart';
import 'modelos.dart';

/// Datos de ejemplo del prototipo de Figma para las pantallas que aún no se
/// conectan a la base (cobro y administración). Se borra cuando la última
/// fase las conecte.
abstract final class Muestra {
  /// El ticket de comanda del Figma es del 19/12.
  static final turnoAbierto = DateTime(2026, 12, 19, 18, 2);

  /// Orden de la mesa 3 que se cobra en 06, 07, 08 y 15.
  static final ordenMesa3 = Orden(
    id: 0,
    numero: 142,
    tipo: TipoOrden.mesa,
    mesa: 3,
    mesero: 'Andrés',
    abierta: DateTime(2026, 12, 19, 18, 10),
    duracion: const Duration(hours: 1, minutes: 5),
    envios: 2,
    lineas: const [
      LineaOrden(
        itemId: 1,
        productoId: 2,
        nombre: 'Picada para 2',
        precio: 45000,
      ),
      LineaOrden(
        itemId: 2,
        productoId: 11,
        nombre: 'Águila',
        precio: 5000,
        cantidad: 2,
      ),
      LineaOrden(
        itemId: 3,
        productoId: 5,
        nombre: 'Hamburguesa al barril',
        precio: 18000,
      ),
      LineaOrden(
        itemId: 4,
        productoId: 19,
        nombre: 'Coca-Cola 1,5 L',
        precio: 9000,
      ),
    ],
  );

  /// Impresora térmica del prototipo (el modelo real está por confirmar).
  static const impresora = 'PT-210';

  // ── 3 · Cobro ──────────────────────────────────────────────────────────

  /// Número de ejemplo. El Figma trae el número del negocio, pero este
  /// repositorio es público: el real se escribe en el celular, en Ajustes →
  /// Medios de pago, y nunca se sube aquí.
  static const telefonoNegocio = '300 000 0000';

  /// Efectivo que entrega el cliente en el ejemplo del Figma.
  static const recibidoEfectivo = 100000;

  /// Hora del pago de la mesa 3.
  static final horaPago = DateTime(2026, 12, 19, 19, 15);

  /// Recibo de la mesa 3, tal cual el Figma (con el teléfono de ejemplo).
  static const ticketRecibo = [
    LineaTicket('     Hamburguesas - Picadas'),
    LineaTicket('  Costillas - Salsas al barril'),
    LineaTicket('    Domicilios $telefonoNegocio'),
    LineaTicket('        @albarrildekeimy'),
    LineaTicket('================================'),
    LineaTicket('RECIBO #0142          19/12/2026', EstiloTicket.negrita),
    LineaTicket('Mesa 3 - Andres        7:15 p.m.'),
    LineaTicket('--------------------------------'),
    LineaTicket('CANT  DESCRIPCION          VALOR', EstiloTicket.negrita),
    LineaTicket('1     Picada para 2       45.000'),
    LineaTicket('2     Aguila              10.000'),
    LineaTicket('1     Hamburguesa barril  18.000'),
    LineaTicket('1     Coca-Cola 1,5 L      9.000'),
    LineaTicket('--------------------------------'),
    LineaTicket('Subtotal                  82.000'),
    LineaTicket('TOTAL    \$82.000', EstiloTicket.grande),
    LineaTicket('--------------------------------'),
    LineaTicket('Efectivo                 100.000'),
    LineaTicket('Cambio                    18.000', EstiloTicket.negrita),
    LineaTicket('================================'),
    LineaTicket('     Gracias por tu visita!', EstiloTicket.negrita),
    LineaTicket(' El sabor que se vive al Barril'),
    LineaTicket.vacia(),
    LineaTicket(' Comprobante interno de venta.'),
    LineaTicket('   No es factura electronica.'),
  ];

  // ── 4 · Administración ─────────────────────────────────────────────────

  /// Turno del sábado 19 de diciembre, como en el Figma.
  static const diaTurno = 'Sábado 19 dic';
  static const horarioTurno = '6 p. m. – 12 a. m.';

  static const ventasTurno = 1284000;
  static const ventasSabadoAnterior = 1146000;
  static const ordenesCobradas = 38;

  /// Ventas del turno por medio de pago (suman [ventasTurno]).
  static const ventasPorMedio = {
    MedioPago.efectivo: 742000,
    MedioPago.nequi: 398000,
    MedioPago.qr: 144000,
  };

  /// Alto de cada barra de «Ventas por hora» en el Figma (el pico mide 70).
  /// El Figma solo da el valor del pico; los demás valores en pesos llegan
  /// con los turnos reales (fase 4).
  static const barrasPorHora = [
    (hora: '6p', alto: 21.0),
    (hora: '7p', alto: 46.0),
    (hora: '8p', alto: 70.0),
    (hora: '9p', alto: 63.0),
    (hora: '10p', alto: 45.0),
    (hora: '11p', alto: 27.0),
    (hora: '12a', alto: 11.0),
  ];
  static const horaPico = '8 p. m.';
  static const ventasHoraPico = 318000;

  /// Cierre de caja (16): el turno se cerró a las 12:04 a. m.
  static const diaTurnoCorto = 'sáb 19 dic';
  static final cierreTurno = DateTime(2026, 12, 20, 0, 4);
  static const baseInicial = 100000;

  /// Billetes contados (denominación y cantidad) y monto en monedas y
  /// billetes de $5.000.
  static const billetesContados = [
    (valor: 100000, cantidad: 5),
    (valor: 50000, cantidad: 4),
    (valor: 20000, cantidad: 5),
    (valor: 10000, cantidad: 3),
  ];
  static const monedasContadas = 10000;

  /// Ticket de cierre del turno, tal cual el Figma.
  static const ticketCierre = [
    LineaTicket('       AL BARRIL DE KEIMY', EstiloTicket.negrita),
    LineaTicket(' CIERRE DE CAJA', EstiloTicket.grande),
    LineaTicket('================================'),
    LineaTicket('Sab 19/12/2026             Keimy'),
    LineaTicket('Apertura               6:02 p.m.'),
    LineaTicket('Cierre                12:04 a.m.'),
    LineaTicket.vacia(),
    LineaTicket('VENTAS', EstiloTicket.invertido),
    LineaTicket('Ordenes cobradas              38'),
    LineaTicket('Ordenes anuladas               1'),
    LineaTicket('Ticket promedio           33.800'),
    LineaTicket('. . . . . . . . . . . . . . . .'),
    LineaTicket('Efectivo                 742.000'),
    LineaTicket('Nequi                    398.000'),
    LineaTicket('QR                       144.000'),
    LineaTicket('TOTAL                  1.284.000', EstiloTicket.negrita),
    LineaTicket.vacia(),
    LineaTicket('CAJA', EstiloTicket.invertido),
    LineaTicket('Base inicial             100.000'),
    LineaTicket('Efectivo esperado        842.000'),
    LineaTicket('Efectivo contado         840.000'),
    LineaTicket('DIFERENCIA                -2.000', EstiloTicket.negrita),
    LineaTicket.vacia(),
    LineaTicket('MAS VENDIDOS', EstiloTicket.invertido),
    LineaTicket('Aguila                        52'),
    LineaTicket('Hamburguesa al barril         21'),
    LineaTicket('Picada para 2                 14'),
    LineaTicket('--------------------------------'),
    LineaTicket('Stock bajo           3 productos'),
    LineaTicket('Respaldo Drive     OK 12:04 a.m.'),
    LineaTicket.vacia(),
    LineaTicket('Firma: _______________'),
  ];

  /// Inventario (10) tal cual el Figma. El llenado y el nivel de cada barra
  /// son los del diseño; la regla para calcularlos llega en la fase 5.
  static const existencias = [
    Existencia(
      nombre: 'Águila (lata)',
      tipo: TipoExistencia.bebida,
      cantidad: 30,
      minimo: 12,
      unidad: 'und',
      llenado: 134 / 214,
      nivel: NivelExistencia.bien,
    ),
    Existencia(
      nombre: 'Heineken',
      tipo: TipoExistencia.bebida,
      cantidad: 6,
      minimo: 6,
      unidad: 'und',
      llenado: 54 / 214,
      nivel: NivelExistencia.bajo,
    ),
    Existencia(
      nombre: 'Coca-Cola 1,5 L',
      tipo: TipoExistencia.bebida,
      cantidad: 4,
      minimo: 6,
      unidad: 'und',
      llenado: 36 / 214,
      nivel: NivelExistencia.bajo,
    ),
    Existencia(
      nombre: 'Pan hamburguesa',
      tipo: TipoExistencia.insumo,
      cantidad: 24,
      minimo: 10,
      unidad: 'und',
      llenado: 128 / 214,
      nivel: NivelExistencia.bien,
    ),
    Existencia(
      nombre: 'Carne de res',
      tipo: TipoExistencia.insumo,
      cantidad: 3.5,
      minimo: 4,
      unidad: 'kg',
      llenado: 50 / 214,
      nivel: NivelExistencia.bajo,
    ),
    Existencia(
      nombre: 'Chorizo',
      tipo: TipoExistencia.insumo,
      cantidad: 40,
      minimo: 15,
      unidad: 'und',
      llenado: 143 / 214,
      nivel: NivelExistencia.bien,
    ),
    Existencia(
      nombre: 'Rellena (morcilla)',
      tipo: TipoExistencia.insumo,
      cantidad: 15,
      minimo: 8,
      unidad: 'und',
      llenado: 107 / 214,
      nivel: NivelExistencia.bien,
    ),
    Existencia(
      nombre: 'Tortilla para wrap',
      tipo: TipoExistencia.insumo,
      cantidad: 12,
      minimo: 8,
      unidad: 'und',
      llenado: 86 / 214,
      nivel: NivelExistencia.cerca,
    ),
  ];

  /// Entrada de mercancía (17) tal cual el Figma.
  static const proveedorEntrada = 'Distribuidora Postobón';
  static const productosEntrada = [
    (nombre: 'Coca-Cola 1,5 L', costo: 5200, unidad: 'und', cantidad: 24),
    (nombre: 'Heineken', costo: 2900, unidad: 'und', cantidad: 24),
    (nombre: 'Carne de res', costo: 28000, unidad: 'kg', cantidad: 10),
    (nombre: 'Pan hamburguesa', costo: 700, unidad: 'und', cantidad: 40),
  ];

  /// Ajustes (12). El correo del Figma se cambia por uno ficticio porque el
  /// repositorio es público (igual que el número de Nequi).
  static const correoDuenio = 'keimy@ejemplo.com';
  static const ultimoRespaldo =
      'Último: hoy 7:02 p. m. · 1,2 MB · se respalda solo al cerrar caja';
}
