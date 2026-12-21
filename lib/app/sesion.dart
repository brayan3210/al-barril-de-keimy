import 'package:material_ui/material_ui.dart';

/// Quién usa la app: el dueño entra con Google y ve todo; el mesero entra
/// con PIN y solo ve Mesas y Comandas.
enum Rol { duenio, mesero }

/// Sesión activa en el celular.
///
/// Por ahora vive en memoria; en la fase 1 se guarda junto con los usuarios
/// en la base local.
class Sesion extends ChangeNotifier {
  Rol _rol = Rol.duenio;
  String _nombre = 'Keimy';

  Rol get rol => _rol;
  String get nombre => _nombre;
  bool get esDuenio => _rol == Rol.duenio;

  void entrarComoDuenio() {
    _rol = Rol.duenio;
    _nombre = 'Keimy';
    notifyListeners();
  }

  void entrarComoMesero(String nombre) {
    _rol = Rol.mesero;
    _nombre = nombre;
    notifyListeners();
  }
}

/// Pone la [Sesion] al alcance de cualquier pantalla.
class AlcanceSesion extends InheritedNotifier<Sesion> {
  const AlcanceSesion({
    super.key,
    required Sesion sesion,
    required super.child,
  }) : super(notifier: sesion);

  static Sesion de(BuildContext context) {
    final alcance = context
        .dependOnInheritedWidgetOfExactType<AlcanceSesion>();
    assert(alcance != null, 'Falta AlcanceSesion arriba en el árbol');
    return alcance!.notifier!;
  }
}
