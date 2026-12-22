import 'dart:async';

import 'package:google_sign_in/google_sign_in.dart';

/// Lo que la app necesita saber de la cuenta de Google.
class PerfilGoogle {
  const PerfilGoogle({required this.correo, required this.nombre});

  final String correo;
  final String nombre;
}

/// Ingreso del dueño con Google y permiso para su Drive.
abstract class CuentaGoogle {
  /// `false` si la app se compiló sin el ID de cliente (ver docs/05).
  bool get configurada;

  /// Abre el selector de cuentas de Google.
  Future<PerfilGoogle> entrar();

  /// Cuenta con la que ya se entró, sin mostrar nada (o `null`).
  Future<PerfilGoogle?> entrarEnSilencio();

  Future<void> salir();

  /// Token de acceso para la carpeta oculta de la app en Drive. Si
  /// [pedir] es `true` y aún no hay permiso, se lo pide al dueño.
  Future<String?> tokenDrive({bool pedir = false});
}

/// Falla clara para mostrar en pantalla.
class ErrorGoogle implements Exception {
  const ErrorGoogle(this.mensaje, {this.cancelado = false});

  final String mensaje;

  /// El dueño cerró el selector: no es un error que haya que mostrar.
  final bool cancelado;

  @override
  String toString() => mensaje;
}

/// Implementación con `google_sign_in` (Credential Manager en Android).
class CuentaGoogleReal implements CuentaGoogle {
  CuentaGoogleReal({String? serverClientId})
    : _serverClientId =
          serverClientId ??
          const String.fromEnvironment('GOOGLE_SERVER_CLIENT_ID');

  final String _serverClientId;

  /// Solo la carpeta oculta de la app: no ve ni toca los archivos del dueño.
  static const scopeDrive = 'https://www.googleapis.com/auth/drive.appdata';

  final _gsi = GoogleSignIn.instance;
  Future<void>? _inicio;
  GoogleSignInAccount? _cuenta;

  @override
  bool get configurada => _serverClientId.isNotEmpty;

  Future<void> _iniciar() {
    return _inicio ??= _gsi.initialize(serverClientId: _serverClientId);
  }

  @override
  Future<PerfilGoogle> entrar() async {
    if (!configurada) {
      throw const ErrorGoogle(
        'Falta configurar Google en esta compilación (docs/05).',
      );
    }
    try {
      await _iniciar();
      final cuenta = await _gsi.authenticate(scopeHint: const [scopeDrive]);
      _cuenta = cuenta;
      return _perfil(cuenta);
    } on GoogleSignInException catch (e) {
      throw switch (e.code) {
        GoogleSignInExceptionCode.canceled => const ErrorGoogle(
          'Se canceló el ingreso.',
          cancelado: true,
        ),
        GoogleSignInExceptionCode.clientConfigurationError => const ErrorGoogle(
          'Google no reconoce esta app. Revisa el ID de cliente y la huella '
          'SHA-1 (docs/05).',
        ),
        GoogleSignInExceptionCode.uiUnavailable => const ErrorGoogle(
          'No se pudo abrir el selector de cuentas.',
        ),
        _ => ErrorGoogle(
          'No se pudo entrar con Google. ¿Hay internet? (${e.code.name})',
        ),
      };
    }
  }

  @override
  Future<PerfilGoogle?> entrarEnSilencio() async {
    if (!configurada) return null;
    try {
      await _iniciar();
      final cuenta = await _gsi.attemptLightweightAuthentication();
      if (cuenta == null) return null;
      _cuenta = cuenta;
      return _perfil(cuenta);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> salir() async {
    if (!configurada) return;
    await _iniciar();
    _cuenta = null;
    await _gsi.signOut();
  }

  @override
  Future<String?> tokenDrive({bool pedir = false}) async {
    if (!configurada) return null;
    await _iniciar();
    var cuenta = _cuenta;
    if (cuenta == null) {
      final silencio = await _gsi.attemptLightweightAuthentication();
      cuenta = _cuenta = silencio;
    }
    if (cuenta == null) {
      if (!pedir) return null;
      await entrar();
      cuenta = _cuenta;
    }
    final cliente = cuenta!.authorizationClient;
    final permiso =
        await cliente.authorizationForScopes(const [scopeDrive]) ??
        (pedir ? await cliente.authorizeScopes(const [scopeDrive]) : null);
    return permiso?.accessToken;
  }

  static PerfilGoogle _perfil(GoogleSignInAccount c) =>
      PerfilGoogle(correo: c.email, nombre: c.displayName ?? '');
}
