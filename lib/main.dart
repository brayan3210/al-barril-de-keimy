import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'app/servicios.dart';
import 'app/sesion.dart';
import 'core/tema/colores.dart';
import 'datos/base/base_datos.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // El diseño es solo vertical.
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Color(0x00000000),
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colores.superficie,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  final servicios = Servicios(db: await BaseDatos.abrir());
  await servicios.iniciar();
  final sesion = await Sesion.cargar(servicios);
  runApp(AppKeimy(servicios: servicios, sesion: sesion));
}
