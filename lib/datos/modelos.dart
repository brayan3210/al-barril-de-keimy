/// Modelos de la app. En la fase 1 se respaldan con tablas de drift.
library;

enum EstadoMesa { libre, ocupada, porCobrar }

class Mesa {
  const Mesa({
    required this.numero,
    this.estado = EstadoMesa.libre,
    this.total = 0,
    this.tiempo = Duration.zero,
  });

  final int numero;
  final EstadoMesa estado;

  /// Total de la cuenta abierta en pesos.
  final int total;

  /// Tiempo desde que se abrió la cuenta.
  final Duration tiempo;
}

class Mesero {
  const Mesero(this.nombre);

  final String nombre;

  String get inicial => nombre.substring(0, 1).toUpperCase();
}

enum TipoOrden {
  mesa('Mesa'),
  paraLlevar('Para llevar'),
  domicilio('Domicilio');

  const TipoOrden(this.etiqueta);

  final String etiqueta;
}

enum Categoria {
  alBarril('Al barril'),
  cervezas('Cervezas'),
  gaseosas('Gaseosas'),
  promos('Promos');

  const Categoria(this.etiqueta);

  final String etiqueta;
}

class Producto {
  const Producto(this.nombre, this.precio, this.categoria);

  final String nombre;

  /// Precio en pesos.
  final int precio;
  final Categoria categoria;
}

/// Un producto pedido, con su cantidad y notas para cocina.
class LineaOrden {
  const LineaOrden({
    required this.producto,
    this.cantidad = 1,
    this.notas = const [],
    this.enviada,
  });

  final Producto producto;
  final int cantidad;
  final List<String> notas;

  /// Hora en que salió a cocina; `null` si es nueva y no se ha enviado.
  final DateTime? enviada;

  bool get esNueva => enviada == null;
  int get total => producto.precio * cantidad;

  LineaOrden copiar({int? cantidad, List<String>? notas}) => LineaOrden(
    producto: producto,
    cantidad: cantidad ?? this.cantidad,
    notas: notas ?? this.notas,
    enviada: enviada,
  );
}

class Orden {
  const Orden({
    required this.numero,
    required this.mesa,
    required this.mesero,
    required this.abierta,
    required this.duracion,
    required this.envios,
    required this.lineas,
    this.propina = 0,
  });

  final int numero;
  final int mesa;
  final Mesero mesero;
  final DateTime abierta;

  /// Tiempo que lleva abierta.
  final Duration duracion;

  /// Comandas ya enviadas a cocina.
  final int envios;
  final List<LineaOrden> lineas;
  final int propina;

  /// `#0142`
  String get codigo => '#${numero.toString().padLeft(4, '0')}';

  int get subtotal => lineas.fold(0, (s, l) => s + l.total);
  int get total => subtotal + propina;
  List<LineaOrden> get nuevas => lineas.where((l) => l.esNueva).toList();
}

/// Una comanda en la cola de cocina.
class Comanda {
  const Comanda({
    required this.titulo,
    required this.responsable,
    required this.espera,
    required this.lineas,
    this.impresa,
  });

  /// `MESA 7 · ENVÍO #1`, `PARA LLEVAR #0145`.
  final String titulo;

  /// `Mesero: Andrés`, `Cliente: Carlos`.
  final String responsable;

  /// Tiempo desde que se envió.
  final Duration espera;
  final List<LineaOrden> lineas;

  /// Hora en que salió impresa; `null` si la impresora falló.
  final DateTime? impresa;

  bool get fallo => impresa == null;
}

enum MedioPago {
  efectivo('Efectivo', 'Caja'),
  nequi('Nequi', 'Transferencia'),
  qr('QR', 'Bancolombia');

  const MedioPago(this.nombre, this.detalle);

  final String nombre;

  /// Segunda línea de la tarjeta del medio de pago.
  final String detalle;
}

enum TipoExistencia {
  bebida('Bebida'),
  insumo('Insumo');

  const TipoExistencia(this.nombre);
  final String nombre;
}

/// Cómo va la existencia frente a su mínimo (color de la barra en 10).
enum NivelExistencia { bien, cerca, bajo }

/// Una línea del inventario (10).
class Existencia {
  const Existencia({
    required this.nombre,
    required this.tipo,
    required this.cantidad,
    required this.minimo,
    required this.unidad,
    required this.llenado,
    required this.nivel,
  });

  final String nombre;
  final TipoExistencia tipo;
  final double cantidad;
  final double minimo;

  /// «und» o «kg».
  final String unidad;

  /// Parte llena de la barra (0 a 1), como la dibuja el Figma.
  final double llenado;
  final NivelExistencia nivel;
}
