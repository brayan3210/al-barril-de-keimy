import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/tema/tema.dart';
import 'rutas.dart';
import 'sesion.dart';

class AppKeimy extends StatefulWidget {
  const AppKeimy({super.key});

  @override
  State<AppKeimy> createState() => _AppKeimyState();
}

class _AppKeimyState extends State<AppKeimy> {
  final _sesion = Sesion();
  late final GoRouter _router = crearRouter();

  @override
  void dispose() {
    _router.dispose();
    _sesion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlcanceSesion(
      sesion: _sesion,
      child: MaterialApp.router(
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
    );
  }
}
