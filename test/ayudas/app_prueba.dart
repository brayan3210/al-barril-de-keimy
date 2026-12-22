import 'package:al_barril_keimy/app/app.dart';
import 'package:al_barril_keimy/app/servicios.dart';
import 'package:al_barril_keimy/app/sesion.dart';
import 'package:al_barril_keimy/core/tema/tema.dart';
import 'package:al_barril_keimy/datos/base/base_datos.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'demo.dart';

/// La app completa arrancando en [ruta], sobre la base de demostración.
///
/// [como] es el nombre del usuario con sesión abierta (`null` = nadie ha
/// entrado). Por defecto entra el dueño.
Future<Widget> appEn(
  String ruta, {
  String? como = 'Keimy',
  Servicios? servicios,
}) async {
  final s = servicios ?? await serviciosDemo();
  final sesion = Sesion(await usuarioDemo(s, como));
  // Llave nueva: al volver a montar la app en la misma prueba arranca de
  // cero (otro router y otra sesión).
  return AppKeimy(
    key: UniqueKey(),
    servicios: s,
    sesion: sesion,
    inicio: ruta,
  );
}

/// Una sola pantalla con el tema y la sesión, sin router.
Future<Widget> pantallaSola(
  Widget pagina, {
  String? como = 'Keimy',
  Servicios? servicios,
}) async {
  final s = servicios ?? await serviciosDemo();
  final sesion = Sesion(await usuarioDemo(s, como));
  return AlcanceServicios(
    servicios: s,
    child: AlcanceSesion(
      sesion: sesion,
      child: MaterialApp.router(
        theme: crearTema(),
        debugShowCheckedModeBanner: false,
        routerConfig: GoRouter(
          routes: [GoRoute(path: '/', builder: (_, _) => pagina)],
        ),
      ),
    ),
  );
}

Future<Usuario?> usuarioDemo(Servicios s, String? nombre) async {
  if (nombre == null) return null;
  final todos = await s.db.select(s.db.usuarios).get();
  return todos.firstWhere((u) => u.nombre == nombre);
}
