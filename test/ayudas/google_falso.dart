import 'package:al_barril_keimy/servicios/cuenta_google.dart';

/// Google de mentiras para las pruebas: entra siempre con [perfil].
class GoogleFalso implements CuentaGoogle {
  GoogleFalso({
    this.perfil = const PerfilGoogle(
      correo: 'keimy@ejemplo.com',
      nombre: 'Keimy',
    ),
  });

  PerfilGoogle perfil;
  var dentro = false;

  @override
  bool get configurada => true;

  @override
  Future<PerfilGoogle> entrar() async {
    dentro = true;
    return perfil;
  }

  @override
  Future<PerfilGoogle?> entrarEnSilencio() async => dentro ? perfil : null;

  @override
  Future<void> salir() async => dentro = false;

  @override
  Future<String?> tokenDrive({bool pedir = false}) async => null;
}
