import 'dart:typed_data';

import '../../core/widgets/ticket_termico.dart';

/// Convierte las líneas del ticket a comandos ESC/POS para una térmica de
/// 58 mm (384 puntos, 32 caracteres por línea en la fuente A).
///
/// El texto ya llega sin tildes (los armadores de tickets las quitan); la
/// página de códigos es la PC850, que casi todas las térmicas genéricas
/// traen, para el «·» de los tickets del Figma.
class Escpos {
  Escpos._();

  static const _esc = 0x1B;
  static const _gs = 0x1D;

  /// [logo]: imagen de 1 bit ya armada (ancho en bytes × alto) que se
  /// imprime centrada arriba.
  static Uint8List armar(
    List<LineaTicket> lineas, {
    int copias = 1,
    bool corte = true,
    LogoBits? logo,
  }) {
    final b = BytesBuilder();
    for (var c = 0; c < copias; c++) {
      b.add([_esc, 0x40]); // inicializar
      b.add([_esc, 0x74, 2]); // página de códigos PC850
      if (logo != null) {
        b.add([_esc, 0x61, 1]); // centrado
        b.add(logo.comando());
        b.add([0x0A]);
        b.add([_esc, 0x61, 0]); // a la izquierda
      }
      for (final l in lineas) {
        b.add(_estilo(l.estilo));
        final texto = l.estilo == EstiloTicket.invertido
            ? ' ${l.texto} '
            : l.texto;
        b.add(pc850(texto));
        b.add(_normal());
        b.add([0x0A]);
      }
      // Tres renglones para que el corte no se coma el final.
      b.add([0x0A, 0x0A, 0x0A]);
      if (corte) b.add([_gs, 0x56, 0x42, 0x00]);
    }
    return b.toBytes();
  }

  static List<int> _estilo(EstiloTicket e) => switch (e) {
    EstiloTicket.normal => const [],
    EstiloTicket.negrita => const [_esc, 0x45, 1],
    // Doble ancho y doble alto, en negrilla: 16 caracteres por línea.
    EstiloTicket.grande => const [_gs, 0x21, 0x11, _esc, 0x45, 1],
    EstiloTicket.invertido => const [_gs, 0x42, 1, _esc, 0x45, 1],
  };

  static List<int> _normal() => const [
    _gs,
    0x21,
    0,
    _esc,
    0x45,
    0,
    _gs,
    0x42,
    0,
  ];

  /// Texto a bytes PC850; lo que no exista sale como `?`.
  static List<int> pc850(String texto) => [
    for (final r in texto.runes)
      if (r < 0x80) r else _tabla850[r] ?? 0x3F,
  ];

  static const _tabla850 = {
    0xB7: 0xFA, // ·
    0xE1: 0xA0, 0xE9: 0x82, 0xED: 0xA1, 0xF3: 0xA2, 0xFA: 0xA3, // á é í ó ú
    0xC1: 0xB5, 0xC9: 0x90, 0xCD: 0xD6, 0xD3: 0xE0, 0xDA: 0xE9, // Á É Í Ó Ú
    0xF1: 0xA4, 0xD1: 0xA5, 0xFC: 0x81, 0xDC: 0x9A, // ñ Ñ ü Ü
    0xBF: 0xA8, 0xA1: 0xAD, 0xB0: 0xF8, // ¿ ¡ °
  };
}

/// Imagen de 1 bit para `GS v 0` (raster).
class LogoBits {
  const LogoBits({
    required this.anchoBytes,
    required this.alto,
    required this.datos,
  });

  /// Bytes por fila (8 puntos por byte).
  final int anchoBytes;
  final int alto;

  /// Filas de arriba abajo; bit 1 = punto negro.
  final Uint8List datos;

  List<int> comando() => [
    Escpos._gs, 0x76, 0x30, 0, //
    anchoBytes & 0xFF, anchoBytes >> 8,
    alto & 0xFF, alto >> 8,
    ...datos,
  ];
}
