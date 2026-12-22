import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_svg/flutter_svg.dart';

import 'escpos.dart';

/// El logo en blanco y negro listo para la térmica (raster de 1 bit).
///
/// Se dibuja el SVG a [anchoPuntos] puntos (260 de los 384 del papel, como
/// en el Figma) y cada punto oscuro se imprime.
Future<LogoBits> logoUnBit({
  String asset = 'assets/logo/logo_mono.svg',
  int anchoPuntos = 260,
}) async {
  final info = await vg.loadPicture(SvgAssetLoader(asset), null);
  final escala = anchoPuntos / info.size.width;
  final alto = (info.size.height * escala).round();
  final grabador = ui.PictureRecorder();
  ui.Canvas(grabador)
    ..drawColor(const ui.Color(0xFFFFFFFF), ui.BlendMode.src)
    ..scale(escala)
    ..drawPicture(info.picture);
  final imagen = await grabador.endRecording().toImage(anchoPuntos, alto);
  info.picture.dispose();
  final rgba = (await imagen.toByteData(format: ui.ImageByteFormat.rawRgba))!;
  imagen.dispose();

  final anchoBytes = (anchoPuntos + 7) ~/ 8;
  final datos = Uint8List(anchoBytes * alto);
  for (var y = 0; y < alto; y++) {
    for (var x = 0; x < anchoPuntos; x++) {
      final i = (y * anchoPuntos + x) * 4;
      final luz =
          (rgba.getUint8(i) * 299 +
              rgba.getUint8(i + 1) * 587 +
              rgba.getUint8(i + 2) * 114) ~/
          1000;
      if (luz < 128) datos[y * anchoBytes + x ~/ 8] |= 0x80 >> (x % 8);
    }
  }
  return LogoBits(anchoBytes: anchoBytes, alto: alto, datos: datos);
}
