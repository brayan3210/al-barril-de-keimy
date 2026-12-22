import 'package:material_ui/material_ui.dart';

import '../datos/base/base_datos.dart';
import '../datos/repos/repo_ajustes.dart';
import '../datos/repos/repo_usuarios.dart';
import '../servicios/cuenta_google.dart';
import 'reloj.dart';

/// Todo lo que las pantallas usan para leer y guardar: la base local, la
/// hora y los servicios del celular (Google, impresora, Drive).
class Servicios {
  Servicios({
    required this.db,
    this.reloj = const Reloj(),
    CuentaGoogle? google,
  }) : google = google ?? CuentaGoogleReal();

  final BaseDatos db;
  final Reloj reloj;
  final CuentaGoogle google;

  late final ajustes = RepoAjustes(db);
  late final usuarios = RepoUsuarios(db, reloj);

  Future<void> cerrar() => db.close();
}

/// Pone los [Servicios] al alcance de cualquier pantalla.
class AlcanceServicios extends InheritedWidget {
  const AlcanceServicios({
    super.key,
    required this.servicios,
    required super.child,
  });

  final Servicios servicios;

  static Servicios de(BuildContext context) {
    final alcance = context.getInheritedWidgetOfExactType<AlcanceServicios>();
    assert(alcance != null, 'Falta AlcanceServicios arriba en el árbol');
    return alcance!.servicios;
  }

  @override
  bool updateShouldNotify(AlcanceServicios oldWidget) =>
      servicios != oldWidget.servicios;
}

extension ServiciosDelContexto on BuildContext {
  Servicios get servicios => AlcanceServicios.de(this);
}
