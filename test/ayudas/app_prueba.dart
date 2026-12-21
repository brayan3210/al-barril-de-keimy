import 'package:al_barril_keimy/app/rutas.dart';
import 'package:al_barril_keimy/app/sesion.dart';
import 'package:al_barril_keimy/core/tema/tema.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// La app completa arrancando en [ruta], con la [sesion] dada.
Widget appEn(String ruta, {Sesion? sesion}) {
  final router = crearRouter(inicio: ruta);
  return AlcanceSesion(
    sesion: sesion ?? Sesion(),
    child: MaterialApp.router(
      theme: crearTema(),
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    ),
  );
}

/// Una sola pantalla con el tema y la sesión, sin router.
Widget pantallaSola(Widget pagina, {Sesion? sesion}) {
  return AlcanceSesion(
    sesion: sesion ?? Sesion(),
    child: MaterialApp.router(
      theme: crearTema(),
      debugShowCheckedModeBanner: false,
      routerConfig: GoRouter(
        routes: [GoRoute(path: '/', builder: (_, _) => pagina)],
      ),
    ),
  );
}
