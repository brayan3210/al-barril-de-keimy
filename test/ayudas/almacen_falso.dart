import 'package:al_barril_keimy/servicios/respaldo/almacen.dart';

/// Drive de mentiras: guarda los respaldos en memoria.
class AlmacenFalso implements AlmacenRespaldos {
  AlmacenFalso({this.ahora});

  /// Fecha que se pone a cada respaldo subido.
  DateTime Function()? ahora;
  final archivos = <String, (InfoRespaldo, List<int>)>{};
  String? fallar;
  var _id = 0;

  void _revisar() {
    if (fallar != null) throw ErrorRespaldo(fallar!);
  }

  /// Agrega un respaldo con fecha dada (para probar la limpieza).
  void poner(String nombre, DateTime fecha, List<int> bytes) {
    final id = 'r${++_id}';
    archivos[id] = (
      InfoRespaldo(id: id, nombre: nombre, fecha: fecha, tamano: bytes.length),
      bytes,
    );
  }

  @override
  Future<InfoRespaldo> subir(
    String nombre,
    List<int> bytes, {
    bool pedir = false,
  }) async {
    _revisar();
    poner(nombre, ahora?.call() ?? DateTime.now(), bytes);
    return archivos.values.last.$1;
  }

  @override
  Future<List<InfoRespaldo>> listar({bool pedir = false}) async {
    _revisar();
    return [for (final a in archivos.values) a.$1];
  }

  @override
  Future<List<int>> bajar(String id) async {
    _revisar();
    return archivos[id]!.$2;
  }

  @override
  Future<void> borrar(String id) async {
    _revisar();
    archivos.remove(id);
  }
}
