import 'modelos.dart';

/// Datos de ejemplo del prototipo de Figma.
///
/// Solo para el tramo de diseño: en la fase 1 las pantallas los piden a los
/// repositorios sobre la base local (drift) y este archivo se borra.
abstract final class Muestra {
  static final turnoAbierto = DateTime(2026, 12, 20, 18, 2);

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
}
