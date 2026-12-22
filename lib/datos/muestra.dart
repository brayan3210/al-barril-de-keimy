import '../core/widgets/ticket_termico.dart';
import 'modelos.dart';

/// Datos de ejemplo del prototipo de Figma.
///
/// Solo para el tramo de diseño: en la fase 1 las pantallas los piden a los
/// repositorios sobre la base local (drift) y este archivo se borra.
abstract final class Muestra {
  /// El ticket de comanda del Figma es del 19/12.
  static final turnoAbierto = DateTime(2026, 12, 19, 18, 2);

  static const meseros = [
    Mesero('Andrés'),
    Mesero('Carolina'),
    Mesero('Julián'),
  ];

  static const mesas = [
    Mesa(numero: 1),
    Mesa(
      numero: 2,
      estado: EstadoMesa.ocupada,
      total: 54000,
      tiempo: Duration(minutes: 38),
    ),
    Mesa(
      numero: 3,
      estado: EstadoMesa.porCobrar,
      total: 82000,
      tiempo: Duration(hours: 1, minutes: 5),
    ),
    Mesa(numero: 4),
    Mesa(
      numero: 5,
      estado: EstadoMesa.ocupada,
      total: 30000,
      tiempo: Duration(minutes: 12),
    ),
    Mesa(numero: 6),
    Mesa(
      numero: 7,
      estado: EstadoMesa.ocupada,
      total: 95000,
      tiempo: Duration(minutes: 52),
    ),
    Mesa(numero: 8),
    Mesa(numero: 9),
  ];

  static const paraLlevarAbiertos = 2;
  static const domiciliosEnCamino = 1;

  /// Valor del domicilio que propone la hoja de nueva orden.
  static const valorDomicilio = 3000;

  // ── 2 · Pedido y comanda ───────────────────────────────────────────────

  /// Catálogo inicial del plan (25 productos). Los marcados con * en el plan
  /// están por confirmar con Keimy. «Al barril» sigue el orden del Figma.
  static const catalogo = [
    _picadaPersonal,
    _picadaPara2,
    _picada34,
    Producto('Picada pequeña', 20000, Categoria.alBarril),
    _hamburguesa,
    Producto('Sándwich', 20000, Categoria.alBarril),
    _wrap,
    Producto('Mixta (rellena + chinchulina)', 10000, Categoria.alBarril),
    Producto('Chinchulina', 5000, Categoria.alBarril),
    Producto('Rellena', 5000, Categoria.alBarril),
    _aguila,
    Producto('Águila Light', 5000, Categoria.cervezas),
    Producto('Andina', 5000, Categoria.cervezas),
    Producto('Andina Light', 5000, Categoria.cervezas),
    Producto('Bacana', 5000, Categoria.cervezas),
    Producto('Heineken', 5000, Categoria.cervezas),
    Producto('Coca-Cola 400 ml', 4000, Categoria.gaseosas),
    Producto('Coca-Cola Zero 400 ml', 4000, Categoria.gaseosas),
    _cocaCola15,
    Producto('Quatro 1,5 L', 9000, Categoria.gaseosas),
    Producto('Colombiana 1,5 L', 9000, Categoria.gaseosas),
    Producto('Pepsi 1,5 L', 9000, Categoria.gaseosas),
    Producto('Sprite 1,5 L', 9000, Categoria.gaseosas),
    Producto('Cola y Pola lata', 3000, Categoria.gaseosas),
    Producto('Promo 1×2 al barril', 40000, Categoria.promos),
  ];

  static const _picadaPersonal = Producto(
    'Picada personal',
    30000,
    Categoria.alBarril,
  );
  static const _picadaPara2 = Producto(
    'Picada para 2',
    45000,
    Categoria.alBarril,
  );
  static const _picada34 = Producto(
    'Picada 3–4 personas',
    60000,
    Categoria.alBarril,
  );
  static const _hamburguesa = Producto(
    'Hamburguesa al barril',
    18000,
    Categoria.alBarril,
  );
  static const _wrap = Producto('Wrap', 15000, Categoria.alBarril);
  static const _aguila = Producto('Águila', 5000, Categoria.cervezas);
  static const _cocaCola15 = Producto(
    'Coca-Cola 1,5 L',
    9000,
    Categoria.gaseosas,
  );

  /// Notas rápidas de la hoja «Nota para cocina» (04).
  static const notasRapidas = [
    'Sin cebolla',
    'Sin salsas',
    'Bien asada',
    'Término medio',
    'Salsas aparte',
    'Para llevar',
  ];

  /// Orden de la mesa 3 en las pantallas 03, 04 y 05: dos productos ya en
  /// cocina (envío 1) y dos nuevos sin enviar.
  static final ordenMesa3 = Orden(
    numero: 142,
    mesa: 3,
    mesero: meseros.first,
    abierta: DateTime(2026, 12, 19, 18, 10),
    duracion: const Duration(hours: 1, minutes: 5),
    envios: 1,
    lineas: [
      LineaOrden(
        producto: _picadaPara2,
        enviada: DateTime(2026, 12, 19, 18, 14),
      ),
      LineaOrden(
        producto: _aguila,
        cantidad: 2,
        enviada: DateTime(2026, 12, 19, 18, 14),
      ),
      const LineaOrden(
        producto: _hamburguesa,
        notas: ['Sin cebolla', 'Bien asada'],
      ),
      const LineaOrden(producto: _cocaCola15),
    ],
  );

  /// Impresora térmica del prototipo (el modelo real está por confirmar).
  static const impresora = 'PT-210';

  /// Cola de cocina (13).
  static final comandas = [
    const Comanda(
      titulo: 'MESA 7 · ENVÍO #1',
      responsable: 'Mesero: Andrés',
      espera: Duration(minutes: 14),
      lineas: [
        LineaOrden(producto: _picada34),
        LineaOrden(producto: _aguila, cantidad: 4),
      ],
    ),
    Comanda(
      titulo: 'PARA LLEVAR #0145',
      responsable: 'Cliente: Carlos',
      espera: const Duration(minutes: 6),
      impresa: DateTime(2026, 12, 19, 19, 12),
      lineas: const [
        LineaOrden(producto: _picadaPersonal, cantidad: 2),
        LineaOrden(producto: _wrap, notas: ['Salsas aparte']),
      ],
    ),
    Comanda(
      titulo: 'MESA 3 · ENVÍO #2',
      responsable: 'Mesero: Andrés',
      espera: const Duration(minutes: 2),
      impresa: DateTime(2026, 12, 19, 19, 12),
      lineas: const [
        LineaOrden(
          producto: _hamburguesa,
          notas: ['Sin cebolla', 'Bien asada'],
        ),
        LineaOrden(producto: _cocaCola15),
      ],
    ),
  ];

  /// Comandas ya marcadas como listas en el turno.
  static const comandasListas = 12;

  /// Comanda de cocina del envío 2 de la mesa 3, tal cual el Figma.
  static const ticketComanda = [
    LineaTicket('       AL BARRIL DE KEIMY', EstiloTicket.negrita),
    LineaTicket('       COMANDA DE COCINA'),
    LineaTicket('================================'),
    LineaTicket('MESA 3   ENVIO 2', EstiloTicket.grande),
    LineaTicket('Orden #0142      19/12 7:12 p.m.'),
    LineaTicket('Mesero: Andres        2 personas'),
    LineaTicket('--------------------------------'),
    LineaTicket('NUEVO  ·  2 PRODUCTOS', EstiloTicket.invertido),
    LineaTicket.vacia(),
    LineaTicket('1 HAMBURGUESA', EstiloTicket.grande),
    LineaTicket('  AL BARRIL', EstiloTicket.grande),
    LineaTicket('    > SIN CEBOLLA', EstiloTicket.negrita),
    LineaTicket('    > BIEN ASADA', EstiloTicket.negrita),
    LineaTicket.vacia(),
    LineaTicket('1 COCA-COLA 1,5L', EstiloTicket.grande),
    LineaTicket('--------------------------------'),
    LineaTicket('Ya en cocina (envio 1 - 6:14p)'),
    LineaTicket('  1 Picada para 2'),
    LineaTicket('  2 Aguila'),
    LineaTicket('--------------------------------'),
    LineaTicket(' Impreso 7:12:45 p.m. - Caja 1'),
  ];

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
      nombre: 'Coca-Cola 1.5 L',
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
