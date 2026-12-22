/// Modelos que ven las pantallas. Los arman los repositorios a partir de
/// las tablas de drift (`lib/datos/base/`).
library;

import 'base/base_datos.dart';

export 'base/tablas.dart' show TipoOrden, EstadoOrden, MetodoPago;

enum EstadoMesa { libre, ocupada, porCobrar }

class Mesa {
  const Mesa({
    required this.numero,
    this.estado = EstadoMesa.libre,
    this.total = 0,
    this.tiempo = Duration.zero,
    this.ordenId,
  });

  final int numero;
  final EstadoMesa estado;

  /// Total de la cuenta abierta en pesos.
  final int total;

  /// Tiempo desde que se abrió la cuenta.
  final Duration tiempo;

  /// Orden abierta en la mesa (`null` si está libre).
  final int? ordenId;
}

extension EtiquetaTipoOrden on TipoOrden {
  String get etiqueta => switch (this) {
    TipoOrden.mesa => 'Mesa',
    TipoOrden.paraLlevar => 'Para llevar',
    TipoOrden.domicilio => 'Domicilio',
  };
}

/// Un producto pedido, con su cantidad y notas para cocina.
class LineaOrden {
  const LineaOrden({
    required this.itemId,
    required this.productoId,
    required this.nombre,
    required this.precio,
    this.cantidad = 1,
    this.notas = const [],
    this.enviada,
    this.envio,
  });

  final int itemId;
  final int productoId;

  /// Nombre y precio del momento de la venta.
  final String nombre;
  final int precio;

  /// Unidades vigentes (lo pedido menos lo anulado).
  final int cantidad;
  final List<String> notas;

  /// Hora en que salió a cocina; `null` si es nueva y no se ha enviado.
  final DateTime? enviada;

  /// Número de envío a cocina (1, 2…).
  final int? envio;

  bool get esNueva => enviada == null;
  int get total => precio * cantidad;
}

class Orden {
  const Orden({
    required this.id,
    required this.numero,
    required this.tipo,
    required this.mesero,
    required this.abierta,
    required this.duracion,
    required this.envios,
    required this.lineas,
    this.mesa,
    this.cliente,
    this.telefono,
    this.direccion,
    this.valorDomicilio = 0,
    this.propina = 0,
    this.personas,
    this.pagado = 0,
    this.pagos = const [],
    this.cerrada,
    this.porCobrar = false,
    this.estado = EstadoOrden.abierta,
  });

  final int id;
  final int numero;
  final TipoOrden tipo;
  final int? mesa;
  final String? cliente;
  final String? telefono;
  final String? direccion;
  final int valorDomicilio;

  /// Nombre de quien abrió la orden.
  final String mesero;
  final DateTime abierta;

  /// Tiempo que lleva abierta.
  final Duration duracion;

  /// Comandas ya enviadas a cocina.
  final int envios;
  final List<LineaOrden> lineas;
  final int propina;
  final int? personas;

  /// Suma de los pagos registrados.
  final int pagado;

  /// Pagos en el orden en que se hicieron (efectivo, Nequi, QR).
  final List<Pago> pagos;

  /// Hora en que se cobró o se anuló.
  final DateTime? cerrada;
  final bool porCobrar;
  final EstadoOrden estado;

  /// `#0142`
  String get codigo => '#${numero.toString().padLeft(4, '0')}';

  /// `Mesa 3`, `Para llevar #0145`, `Domicilio #0146`.
  String get nombre => switch (tipo) {
    TipoOrden.mesa => 'Mesa $mesa',
    TipoOrden.paraLlevar => 'Para llevar $codigo',
    TipoOrden.domicilio => 'Domicilio $codigo',
  };

  int get subtotal => lineas.fold(0, (s, l) => s + l.total);
  int get total => subtotal + valorDomicilio + propina;
  int get restante => total - pagado;
  List<LineaOrden> get nuevas => lineas.where((l) => l.esNueva).toList();
  List<LineaOrden> get enCocina =>
      lineas.where((l) => !l.esNueva && l.cantidad > 0).toList();
}

/// Una comanda en la cola de cocina.
class Comanda {
  const Comanda({
    required this.id,
    required this.ordenId,
    required this.envio,
    required this.titulo,
    required this.responsable,
    required this.espera,
    required this.creada,
    required this.lineas,
    this.impresa,
    this.lista,
  });

  final int id;
  final int ordenId;
  final int envio;

  /// `MESA 7 · ENVÍO #1`, `PARA LLEVAR #0145`.
  final String titulo;

  /// `Mesero: Andrés`, `Cliente: Carlos`.
  final String responsable;

  /// Tiempo desde que se envió.
  final Duration espera;
  final DateTime creada;
  final List<LineaOrden> lineas;

  /// Hora en que salió impresa; `null` si no se ha impreso.
  final DateTime? impresa;

  /// Hora en que cocina la marcó lista.
  final DateTime? lista;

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
