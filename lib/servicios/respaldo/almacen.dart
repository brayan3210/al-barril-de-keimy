import 'dart:async';

import 'package:googleapis/drive/v3.dart' as drive;
import 'package:http/http.dart' as http;

import '../cuenta_google.dart';

/// Un respaldo guardado.
class InfoRespaldo {
  const InfoRespaldo({
    required this.id,
    required this.nombre,
    required this.fecha,
    required this.tamano,
  });

  final String id;
  final String nombre;
  final DateTime fecha;

  /// Bytes.
  final int tamano;
}

class ErrorRespaldo implements Exception {
  const ErrorRespaldo(this.mensaje);
  final String mensaje;

  @override
  String toString() => mensaje;
}

/// Dónde se guardan los respaldos (Drive real o uno falso en pruebas).
abstract class AlmacenRespaldos {
  /// [pedir]: si no hay permiso de Drive, se lo pide al dueño.
  Future<InfoRespaldo> subir(
    String nombre,
    List<int> bytes, {
    bool pedir = false,
  });
  Future<List<InfoRespaldo>> listar({bool pedir = false});
  Future<List<int>> bajar(String id);
  Future<void> borrar(String id);
}

/// La carpeta oculta de la app en el Google Drive del dueño
/// (`appDataFolder`): solo esta app la ve; no cuenta archivos del dueño.
class AlmacenDrive implements AlmacenRespaldos {
  AlmacenDrive(this._google);

  final CuentaGoogle _google;

  Future<drive.DriveApi> _api({bool pedir = false}) async {
    if (!_google.configurada) {
      throw const ErrorRespaldo(
        'Google no está configurado en esta compilación (docs/05).',
      );
    }
    final String? token;
    try {
      token = await _google.tokenDrive(pedir: pedir);
    } catch (e) {
      throw ErrorRespaldo('No se pudo entrar a Drive: $e');
    }
    if (token == null) {
      throw const ErrorRespaldo(
        'Falta el permiso de Drive: toca «Respaldar ahora» en Ajustes.',
      );
    }
    return drive.DriveApi(_ConToken(token));
  }

  Future<T> _intentar<T>(Future<T> Function() hacer) async {
    try {
      return await hacer();
    } on ErrorRespaldo {
      rethrow;
    } on drive.DetailedApiRequestError catch (e) {
      throw ErrorRespaldo('Drive respondió ${e.status}: ${e.message ?? ''}');
    } catch (e) {
      throw ErrorRespaldo('No se pudo hablar con Drive. ¿Hay internet? ($e)');
    }
  }

  @override
  Future<InfoRespaldo> subir(
    String nombre,
    List<int> bytes, {
    bool pedir = false,
  }) => _intentar(() async {
    final api = await _api(pedir: pedir);
    final f = await api.files.create(
      drive.File()
        ..name = nombre
        ..parents = ['appDataFolder'],
      uploadMedia: drive.Media(Stream.value(bytes), bytes.length),
      $fields: 'id,name,size,createdTime',
    );
    return _info(f);
  });

  @override
  Future<List<InfoRespaldo>> listar({bool pedir = false}) =>
      _intentar(() async {
        final api = await _api(pedir: pedir);
        final r = await api.files.list(
          spaces: 'appDataFolder',
          orderBy: 'createdTime desc',
          pageSize: 400,
          $fields: 'files(id,name,size,createdTime)',
        );
        return [for (final f in r.files ?? <drive.File>[]) _info(f)];
      });

  @override
  Future<List<int>> bajar(String id) => _intentar(() async {
    final api = await _api();
    final media = await api.files.get(
      id,
      downloadOptions: drive.DownloadOptions.fullMedia,
    ) as drive.Media;
    final bytes = <int>[];
    await for (final parte in media.stream) {
      bytes.addAll(parte);
    }
    return bytes;
  });

  @override
  Future<void> borrar(String id) => _intentar(() async {
    final api = await _api();
    await api.files.delete(id);
  });

  static InfoRespaldo _info(drive.File f) => InfoRespaldo(
    id: f.id!,
    nombre: f.name ?? '',
    fecha: (f.createdTime ?? DateTime.now()).toLocal(),
    tamano: int.tryParse(f.size ?? '') ?? 0,
  );
}

/// Cliente HTTP que pone el token de Google en cada pedido.
class _ConToken extends http.BaseClient {
  _ConToken(this._token);

  final String _token;
  final _cliente = http.Client();

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    request.headers['Authorization'] = 'Bearer $_token';
    return _cliente.send(request);
  }

  @override
  void close() => _cliente.close();
}
