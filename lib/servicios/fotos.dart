import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Fotos que se guardan en el celular: comprobantes de pago, facturas de
/// mercancía y las imágenes de los QR del negocio.
abstract class Fotos {
  /// Abre la cámara. Devuelve la ruta guardada o `null` si se canceló.
  Future<String?> tomar(String carpeta);

  /// Elige una imagen de la galería (para los QR que llegan como imagen).
  Future<String?> elegir(String carpeta);
}

class FotosCelular implements Fotos {
  final _picker = ImagePicker();

  Future<String?> _guardar(XFile? foto, String carpeta) async {
    if (foto == null) return null;
    final base = await getApplicationSupportDirectory();
    final destino = Directory(p.join(base.path, carpeta));
    await destino.create(recursive: true);
    final nombre =
        '${DateTime.now().millisecondsSinceEpoch}${p.extension(foto.path)}';
    final archivo = await File(foto.path).copy(p.join(destino.path, nombre));
    return archivo.path;
  }

  @override
  Future<String?> tomar(String carpeta) async => _guardar(
    await _picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 1600,
      imageQuality: 70,
    ),
    carpeta,
  );

  @override
  Future<String?> elegir(String carpeta) async => _guardar(
    await _picker.pickImage(source: ImageSource.gallery, maxWidth: 1200),
    carpeta,
  );
}
