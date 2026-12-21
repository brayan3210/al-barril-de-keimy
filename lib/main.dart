import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'core/tema/colores.dart';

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
  runApp(const AppKeimy());
}
