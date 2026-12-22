import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'semilla.dart';
import 'tablas.dart';

export 'tablas.dart';

part 'base_datos.g.dart';

@DriftDatabase(
  tables: [
    Usuarios,
    Ajustes,
    Categorias,
    Productos,
    Insumos,
    Recetas,
    Entradas,
    Movimientos,
    Turnos,
    Ordenes,
    OrdenItems,
    Anulaciones,
    Comandas,
    Pagos,
  ],
)
class BaseDatos extends _$BaseDatos {
  BaseDatos(super.e, {this.sembrar = true});

  /// Base en memoria para las pruebas. Las consultas en vivo se cierran al
  /// momento (si no, drift deja un temporizador que las pruebas de Flutter
  /// marcan como pendiente).
  BaseDatos.memoria({this.sembrar = true})
    : super(
        DatabaseConnection(
          NativeDatabase.memory(),
          closeStreamsSynchronously: true,
        ),
      );

  /// Si es `false`, la base nace vacía (pruebas que cargan sus propios
  /// datos).
  final bool sembrar;

  /// Nombre del archivo dentro de la carpeta de datos de la app.
  static const archivo = 'al_barril_keimy.sqlite';

  static Future<File> rutaArchivo() async {
    final carpeta = await getApplicationSupportDirectory();
    return File(p.join(carpeta.path, archivo));
  }

  /// Abre (o crea) la base del celular.
  static Future<BaseDatos> abrir() async {
    final f = await rutaArchivo();
    return BaseDatos(NativeDatabase.createInBackground(f));
  }

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      if (sembrar) await Semilla(this).cargar();
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  /// Copia consistente del archivo, también con la base abierta (para el
  /// respaldo).
  Future<void> copiarA(File destino) async {
    if (destino.existsSync()) destino.deleteSync();
    await customStatement('VACUUM INTO ?', [destino.path]);
  }
}
