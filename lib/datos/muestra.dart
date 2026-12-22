import 'modelos.dart';

/// Datos de ejemplo del prototipo de Figma para las pantallas que aún no se
/// conectan a la base (inventario y respaldo). Se borra cuando la fase 5
/// las conecte.
abstract final class Muestra {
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
