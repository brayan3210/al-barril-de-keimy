import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../app/reloj.dart';
import '../../core/formato/tiempo.dart';
import '../../datos/base/base_datos.dart';
import '../../datos/repos/repo_ajustes.dart';
import 'almacen.dart';

export 'almacen.dart';

/// Copias de la base en el Drive del dueño.
///
/// Se respalda al cerrar caja (si está activo) y con «Respaldar ahora». Se
/// guardan los de los últimos 30 días y el más reciente de cada mes; los
/// demás se borran (regla reciclada de FoodTrack).
class Respaldos {
  Respaldos(
    this._db,
    this._almacen,
    this._ajustes,
    this._reloj, {
    Future<Directory> Function()? carpetaTemporal,
  }) : _carpeta = carpetaTemporal ?? getTemporaryDirectory;

  final BaseDatos _db;
  final AlmacenRespaldos _almacen;
  final RepoAjustes _ajustes;
  final Reloj _reloj;
  final Future<Directory> Function() _carpeta;

  static const prefijo = 'al-barril-';

  /// Sube una copia de la base. Devuelve el respaldo subido.
  Future<InfoRespaldo> respaldar({bool pedir = false}) async {
    final Uint8List bytes;
    try {
      final carpeta = await _carpeta();
      final copia = File(p.join(carpeta.path, 'respaldo.sqlite'));
      await _db.copiarA(copia);
      bytes = copia.readAsBytesSync();
      copia.deleteSync();
    } catch (e) {
      throw ErrorRespaldo('No se pudo copiar la base: $e');
    }
    final info = await _almacen.subir(
      nombreDe(_reloj.ahora()),
      bytes,
      pedir: pedir,
    );
    await _ajustes.poner(
      Clave.ultimoRespaldo,
      _reloj.ahora().toIso8601String(),
    );
    await _ajustes.poner(Clave.tamanoRespaldo, bytes.length);
    // Limpiar no debe tumbar un respaldo que ya subió.
    try {
      await limpiar();
    } on ErrorRespaldo {
      // Se limpia en el próximo respaldo.
    }
    return info;
  }

  /// `al-barril-20261220-0004.sqlite`
  static String nombreDe(DateTime t) {
    String dos(int n) => n.toString().padLeft(2, '0');
    return '$prefijo${t.year}${dos(t.month)}${dos(t.day)}-'
        '${dos(t.hour)}${dos(t.minute)}${dos(t.second)}.sqlite';
  }

  Future<List<InfoRespaldo>> listar({bool pedir = false}) async {
    final todos = await _almacen.listar(pedir: pedir);
    return [
      for (final r in todos)
        if (r.nombre.startsWith(prefijo)) r,
    ]..sort((a, b) => b.fecha.compareTo(a.fecha));
  }

  /// Cuáles se borran: los de más de 30 días que no son el más reciente de
  /// su mes.
  static List<InfoRespaldo> sobrantes(
    List<InfoRespaldo> todos,
    DateTime ahora,
  ) {
    final limite = ahora.subtract(const Duration(days: 30));
    final ordenados = [...todos]..sort((a, b) => b.fecha.compareTo(a.fecha));
    final mesesVistos = <String>{};
    final borrar = <InfoRespaldo>[];
    for (final r in ordenados) {
      final mes = '${r.fecha.year}-${r.fecha.month}';
      final primeroDelMes = mesesVistos.add(mes);
      if (r.fecha.isAfter(limite)) continue;
      if (!primeroDelMes) borrar.add(r);
    }
    return borrar;
  }

  Future<void> limpiar() async {
    for (final r in sobrantes(await listar(), _reloj.ahora())) {
      await _almacen.borrar(r.id);
    }
  }

  /// Baja un respaldo y revisa que sea una base de la app.
  Future<Uint8List> bajar(InfoRespaldo r) async {
    final bytes = Uint8List.fromList(await _almacen.bajar(r.id));
    const cabecera = 'SQLite format 3';
    final inicio = String.fromCharCodes(bytes.take(cabecera.length));
    if (inicio != cabecera) {
      throw const ErrorRespaldo('Ese archivo no es un respaldo de la app.');
    }
    return bytes;
  }

  /// «Último: hoy 7:02 p. m. · 1,2 MB · se respalda solo al cerrar caja».
  static String detalle(String ultimo, int tamano, DateTime ahora) {
    final fecha = DateTime.tryParse(ultimo);
    if (fecha == null) {
      return 'Aún no hay respaldos · se respalda solo al cerrar caja';
    }
    final hoy = DateTime(ahora.year, ahora.month, ahora.day);
    final dia = DateTime(fecha.year, fecha.month, fecha.day);
    final cuando = dia == hoy
        ? 'hoy'
        : dia == hoy.subtract(const Duration(days: 1))
        ? 'ayer'
        : diaMes(fecha);
    final mb = (tamano / (1024 * 1024)).toStringAsFixed(1).replaceAll('.', ',');
    return 'Último: $cuando ${horaCorta(fecha)} · $mb MB · se respalda solo al '
        'cerrar caja';
  }
}
