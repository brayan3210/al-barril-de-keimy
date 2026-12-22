import 'dart:typed_data';

import 'package:al_barril_keimy/servicios/impresion/impresora.dart';

/// Impresora de mentiras: guarda lo que se le manda o falla a pedido.
class ImpresoraFalsa implements Impresora {
  final enviados = <Uint8List>[];
  String? fallar;

  @override
  Future<List<DispositivoBt>> emparejadas() async => const [
    DispositivoBt(nombre: 'PT-210', direccion: '66:22:B1:00:00:01'),
    DispositivoBt(nombre: 'MTP-II', direccion: '66:22:B1:00:00:02'),
  ];

  @override
  Future<void> enviar(String direccion, Uint8List datos) async {
    if (fallar != null) throw ErrorImpresora(fallar!);
    enviados.add(datos);
  }
}
