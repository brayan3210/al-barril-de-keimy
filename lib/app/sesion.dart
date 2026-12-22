import 'package:material_ui/material_ui.dart';

import '../datos/base/base_datos.dart';
import '../datos/repos/repo_ajustes.dart';
import 'servicios.dart';

/// Quién usa el celular ahora. El dueño entra con Google (o con su PIN si
/// se lo puso) y ve todo; el mesero entra con PIN y solo ve Mesas y
/// Comandas.
///
/// La sesión queda guardada: al volver a abrir la app sigue el mismo
/// usuario hasta que toque «Cerrar sesión».
class Sesion extends ChangeNotifier {
  Sesion([this._usuario]);

  Usuario? _usuario;

  Usuario? get usuario => _usuario;
  bool get activa => _usuario != null;
  bool get esDuenio => _usuario?.rol == RolUsuario.duenio;
  String get nombre => _usuario?.nombre ?? '';
  int get usuarioId => _usuario!.id;

  /// Recupera la sesión guardada en la base.
  static Future<Sesion> cargar(Servicios s) async {
    final id = int.tryParse(await s.ajustes.texto(Clave.sesion));
    if (id == null) return Sesion();
    final u = await s.usuarios.porId(id);
    return Sesion(u != null && u.activo ? u : null);
  }

  Future<void> entrar(Servicios s, Usuario u) async {
    _usuario = u;
    await s.ajustes.poner(Clave.sesion, u.id);
    notifyListeners();
  }

  Future<void> salir(Servicios s) async {
    final eraDuenio = esDuenio;
    _usuario = null;
    await s.ajustes.poner(Clave.sesion, '');
    if (eraDuenio) await s.google.salir();
    notifyListeners();
  }

  /// Refresca nombre y estado tras editar el usuario.
  void actualizar(Usuario u) {
    if (u.id != _usuario?.id) return;
    _usuario = u;
    notifyListeners();
  }
}

/// Pone la [Sesion] al alcance de cualquier pantalla.
class AlcanceSesion extends InheritedNotifier<Sesion> {
  const AlcanceSesion({super.key, required Sesion sesion, required super.child})
    : super(notifier: sesion);

  static Sesion de(BuildContext context) {
    final alcance = context.dependOnInheritedWidgetOfExactType<AlcanceSesion>();
    assert(alcance != null, 'Falta AlcanceSesion arriba en el árbol');
    return alcance!.notifier!;
  }
}
