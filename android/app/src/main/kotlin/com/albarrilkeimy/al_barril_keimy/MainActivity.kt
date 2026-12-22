package com.albarrilkeimy.al_barril_keimy

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val impresora = ImpresoraBluetooth(this)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "albarril/impresora")
            .setMethodCallHandler { llamada, resultado ->
                when (llamada.method) {
                    "emparejadas" -> impresora.emparejadas(resultado)
                    "imprimir" -> {
                        val direccion = llamada.argument<String>("direccion")
                        val datos = llamada.argument<ByteArray>("datos")
                        if (direccion == null || datos == null) {
                            resultado.error("argumentos", "Falta la impresora o los datos", null)
                        } else {
                            impresora.imprimir(direccion, datos, resultado)
                        }
                    }
                    else -> resultado.notImplemented()
                }
            }
    }
}
