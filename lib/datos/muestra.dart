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
}
