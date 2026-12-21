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
