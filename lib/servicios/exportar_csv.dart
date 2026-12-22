import 'dart:convert';

/// Una orden cobrada, como la necesita el contador.
class FilaVenta {
  const FilaVenta({
    required this.fecha,
    required this.turno,
    required this.orden,
    required this.tipo,
    required this.mesero,
    required this.productos,
    required this.subtotal,
    required this.domicilio,
    required this.propina,
    required this.efectivo,
    required this.nequi,
    required this.qr,
    required this.referencias,
  });

  /// Hora en que se cobró.
  final DateTime fecha;
  final int turno;
  final int orden;

  /// `Mesa 3`, `Para llevar`, `Domicilio`.
  final String tipo;
  final String mesero;

  /// `2 Águila; 1 Picada para 2`.
  final String productos;
  final int subtotal;
  final int domicilio;
  final int propina;
  final int efectivo;
  final int nequi;
  final int qr;
  final String referencias;

  int get total => subtotal + domicilio + propina;
}

/// CSV para abrir en Excel o Google Sheets: separado por «;», UTF-8 con
/// BOM (para que Excel lea las tildes) y valores en pesos sin puntos.
abstract final class ExportarCsv {
  static const columnas = [
    'Fecha',
    'Hora',
    'Turno',
    'Orden',
    'Tipo',
    'Mesero',
    'Productos',
    'Subtotal',
    'Domicilio',
    'Propina',
    'Total',
    'Efectivo',
    'Nequi',
    'QR',
    'Referencias',
  ];

  static String ventas(List<FilaVenta> filas) {
    String dos(int n) => n.toString().padLeft(2, '0');
    final b = StringBuffer('\uFEFF')..writeln(columnas.join(';'));
    for (final f in filas) {
      final t = f.fecha;
      b.writeln(
        [
          '${t.year}-${dos(t.month)}-${dos(t.day)}',
          '${dos(t.hour)}:${dos(t.minute)}',
          '${f.turno}',
          '${f.orden}',
          _campo(f.tipo),
          _campo(f.mesero),
          _campo(f.productos),
          '${f.subtotal}',
          '${f.domicilio}',
          '${f.propina}',
          '${f.total}',
          '${f.efectivo}',
          '${f.nequi}',
          '${f.qr}',
          _campo(f.referencias),
        ].join(';'),
      );
    }
    return b.toString();
  }

  /// Entre comillas si trae «;», comillas o saltos de línea.
  static String _campo(String v) {
    if (!v.contains(RegExp('[;"\n\r]'))) return v;
    return '"${v.replaceAll('"', '""')}"';
  }

  static List<int> bytes(String csv) => utf8.encode(csv);
}
