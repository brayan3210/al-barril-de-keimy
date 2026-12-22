import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/tema/tema.dart';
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

  /// Cambia la base completa (al restaurar un respaldo) y vuelve a Ingreso.
  static Future<void> reiniciar(BuildContext context, Servicios nuevos) {
    final estado = context.findAncestorStateOfType<_AppKeimyState>()!;
    return estado._reiniciar(nuevos);
  }

  @override
  State<AppKeimy> createState() => _AppKeimyState();
}

class _AppKeimyState extends State<AppKeimy> {
  late Servicios _servicios = widget.servicios;
  late Sesion _sesion = widget.sesion;
  late GoRouter _router = crearRouter(_sesion, inicio: widget.inicio);

  Future<void> _reiniciar(Servicios nuevos) async {
    final viejos = _servicios;
    final sesion = await Sesion.cargar(nuevos);
    setState(() {
      _servicios = nuevos;
      _sesion = sesion;
      _router = crearRouter(_sesion);
    });
    await viejos.cerrar();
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
