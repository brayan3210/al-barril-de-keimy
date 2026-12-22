import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../core/widgets/ticket_termico.dart';
import '../../datos/repos/repo_ajustes.dart';
import 'escpos.dart';

/// Una impresora emparejada en el Bluetooth del celular.
class DispositivoBt {
  const DispositivoBt({required this.nombre, required this.direccion});

  final String nombre;
  final String direccion;
}

class ErrorImpresora implements Exception {
  const ErrorImpresora(this.mensaje);
  final String mensaje;

  @override
  String toString() => mensaje;
}

/// El conector con la impresora (Bluetooth real o uno falso en pruebas).
abstract class Impresora {
  Future<List<DispositivoBt>> emparejadas();
  Future<void> enviar(String direccion, Uint8List datos);
}

/// Térmica ESC/POS por Bluetooth clásico (código nativo en
/// `ImpresoraBluetooth.kt`).
class ImpresoraBluetooth implements Impresora {
  static const _canal = MethodChannel('albarril/impresora');

  Future<void> _permiso() async {
    // Android 12 en adelante pide permiso para conectarse por Bluetooth.
    final estado = await Permission.bluetoothConnect.request();
    if (estado.isDenied || estado.isPermanentlyDenied) {
      throw const ErrorImpresora(
        'Falta el permiso de Bluetooth: dalo en Ajustes de Android → Apps.',
      );
    }
  }

  @override
  Future<List<DispositivoBt>> emparejadas() async {
    await _permiso();
    try {
      final lista = await _canal.invokeListMethod<Map>('emparejadas') ?? [];
      return [
        for (final m in lista)
          DispositivoBt(
            nombre: m['nombre'] as String,
            direccion: m['direccion'] as String,
          ),
      ];
    } on PlatformException catch (e) {
      throw ErrorImpresora(e.message ?? 'No se pudo leer el Bluetooth');
    }
  }

  @override
  Future<void> enviar(String direccion, Uint8List datos) async {
    await _permiso();
    try {
      await _canal.invokeMethod<bool>('imprimir', {
        'direccion': direccion,
        'datos': datos,
      });
    } on PlatformException catch (e) {
      throw ErrorImpresora(e.message ?? 'No se pudo imprimir');
    }
  }
}

enum EstadoImpresora { sinElegir, elegida, conectada, falla }

/// La impresora elegida en Ajustes y cómo le fue a la última impresión.
class ServicioImpresion extends ChangeNotifier {
  ServicioImpresion(this._ajustes, this._impresora);

  final RepoAjustes _ajustes;
  final Impresora _impresora;

  var estado = EstadoImpresora.sinElegir;
  var nombre = '';
  String? ultimoError;
  var copias = 1;
  var corte = true;

  /// Lee la impresora elegida (al abrir la app).
  Future<void> cargar() async {
    nombre = await _ajustes.texto(Clave.impresoraNombre);
    final direccion = await _ajustes.texto(Clave.impresoraDireccion);
    copias = (await _ajustes.entero(Clave.copias)).clamp(1, 9);
    corte = await _ajustes.booleano(Clave.corte);
    estado = direccion.isEmpty
        ? EstadoImpresora.sinElegir
        : EstadoImpresora.elegida;
    notifyListeners();
  }

  /// `PT-210` o «Sin impresora».
  String get modelo => nombre.isEmpty ? 'Sin impresora' : nombre;

  /// Segunda línea de la tarjeta de la impresora.
  String get detalle => switch (estado) {
    EstadoImpresora.sinElegir => 'Elige una en Ajustes → Impresora',
    EstadoImpresora.elegida => 'Elegida · aún sin imprimir',
    EstadoImpresora.conectada => 'Conectada',
    EstadoImpresora.falla => 'Sin conexión · ¿está prendida?',
  };

  Future<List<DispositivoBt>> emparejadas() => _impresora.emparejadas();

  Future<void> elegir(DispositivoBt d) async {
    await _ajustes.poner(Clave.impresoraNombre, d.nombre);
    await _ajustes.poner(Clave.impresoraDireccion, d.direccion);
    nombre = d.nombre;
    estado = EstadoImpresora.elegida;
    ultimoError = null;
    notifyListeners();
  }

  /// Guarda copias y corte como los nuevos valores por defecto.
  Future<void> recordar({required int copias, required bool corte}) async {
    this.copias = copias;
    this.corte = corte;
    await _ajustes.poner(Clave.copias, copias);
    await _ajustes.poner(Clave.corte, corte);
  }

  /// Imprime las [lineas]. Lanza [ErrorImpresora] si no se pudo.
  Future<void> imprimir(
    List<LineaTicket> lineas, {
    int? copias,
    bool? corte,
    LogoBits? logo,
  }) async {
    final direccion = await _ajustes.texto(Clave.impresoraDireccion);
    if (direccion.isEmpty) {
      estado = EstadoImpresora.sinElegir;
      notifyListeners();
      throw const ErrorImpresora(
        'No hay impresora elegida: elígela en Ajustes → Impresora térmica.',
      );
    }
    final datos = Escpos.armar(
      lineas,
      copias: copias ?? this.copias,
      corte: corte ?? this.corte,
      logo: logo,
    );
    try {
      await _impresora.enviar(direccion, datos);
      estado = EstadoImpresora.conectada;
      ultimoError = null;
    } on ErrorImpresora catch (e) {
      estado = EstadoImpresora.falla;
      ultimoError = e.mensaje;
      rethrow;
    } finally {
      notifyListeners();
    }
  }
}
