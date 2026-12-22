import 'dart:io';
import 'dart:typed_data';

import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as p;
import 'package:material_ui/material_ui.dart';

import '../core/tema/tema.dart';
import '../datos/base/base_datos.dart';
import 'rutas.dart';
import 'servicios.dart';
import 'sesion.dart';

class AppKeimy extends StatefulWidget {
  const AppKeimy({
    super.key,
    required this.servicios,
    required this.sesion,
    this.inicio,
  });

  final Servicios servicios;
  final Sesion sesion;

  /// Solo para pruebas: ruta con la que arranca.
  final String? inicio;

  /// Cambia la base completa por [respaldo]: guarda antes una copia de la
  /// base actual en el celular, cierra, reemplaza el archivo y vuelve a
  /// abrir la app con la base restaurada.
  static Future<void> restaurar(BuildContext context, Uint8List respaldo) {
    final estado = context.findAncestorStateOfType<_AppKeimyState>()!;
    return estado._restaurar(respaldo);
  }

  @override
  State<AppKeimy> createState() => _AppKeimyState();
}

class _AppKeimyState extends State<AppKeimy> {
  late Servicios _servicios = widget.servicios;
  late Sesion _sesion = widget.sesion;
  late GoRouter _router = crearRouter(_sesion, inicio: widget.inicio);

  Future<void> _restaurar(Uint8List respaldo) async {
    final viejos = _servicios;
    final archivo = await BaseDatos.rutaArchivo();
    final copia = File(
      p.join(
        archivo.parent.path,
        'antes-de-restaurar-${DateTime.now().millisecondsSinceEpoch}.sqlite',
      ),
    );
    await viejos.db.copiarA(copia);
    await viejos.cerrar();
    await archivo.writeAsBytes(respaldo, flush: true);
    final nuevos = viejos.conBase(await BaseDatos.abrir());
    await nuevos.iniciar();
    final sesion = await Sesion.cargar(nuevos);
    final anterior = _router;
    setState(() {
      _servicios = nuevos;
      _sesion = sesion;
      _router = crearRouter(_sesion);
    });
    anterior.dispose();
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlcanceServicios(
      servicios: _servicios,
      child: AlcanceSesion(
        sesion: _sesion,
        child: MaterialApp.router(
          key: ObjectKey(_servicios),
          title: 'Al Barril de Keimy',
          debugShowCheckedModeBanner: false,
          theme: crearTema(),
          routerConfig: _router,
          // Las medidas siguen el Figma al píxel; se permite agrandar un poco
          // la letra del sistema sin que se rompan las tarjetas.
          builder: (context, child) => MediaQuery.withClampedTextScaling(
            maxScaleFactor: 1.1,
            child: child!,
          ),
        ),
      ),
    );
  }
}
