package com.albarrilkeimy.al_barril_keimy

import android.annotation.SuppressLint
import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothManager
import android.bluetooth.BluetoothSocket
import android.content.Context
import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.MethodChannel
import java.io.IOException
import java.util.UUID
import java.util.concurrent.Executors

/**
 * Conexión Bluetooth clásica (SPP) con una térmica ESC/POS ya emparejada.
 *
 * Cada impresión abre la conexión, envía los datos por partes y la suelta:
 * así otra app (o la misma tras reiniciarse) puede volver a usarla. Si la
 * conexión segura falla se prueba la insegura y luego el canal 1, porque
 * varias térmicas genéricas responden solo a una de las tres.
 */
class ImpresoraBluetooth(private val contexto: Context) {
    private val hilo = Executors.newSingleThreadExecutor()
    private val principal = Handler(Looper.getMainLooper())

    private val adaptador: BluetoothAdapter?
        get() = (contexto.getSystemService(Context.BLUETOOTH_SERVICE) as? BluetoothManager)?.adapter

    @SuppressLint("MissingPermission")
    fun emparejadas(resultado: MethodChannel.Result) {
        val a = adaptador
        if (a == null) {
            resultado.error("sin_bluetooth", "Este celular no tiene Bluetooth", null)
            return
        }
        if (!a.isEnabled) {
            resultado.error("apagado", "El Bluetooth está apagado", null)
            return
        }
        try {
            val lista = a.bondedDevices.map {
                mapOf("nombre" to (it.name ?: it.address), "direccion" to it.address)
            }
            resultado.success(lista)
        } catch (e: SecurityException) {
            resultado.error("permiso", "Falta el permiso de Bluetooth", null)
        }
    }

    @SuppressLint("MissingPermission")
    fun imprimir(direccion: String, datos: ByteArray, resultado: MethodChannel.Result) {
        hilo.execute {
            var socket: BluetoothSocket? = null
            try {
                val a = adaptador ?: throw IOException("Este celular no tiene Bluetooth")
                if (!a.isEnabled) throw IOException("El Bluetooth está apagado")
                a.cancelDiscovery()
                val equipo = a.getRemoteDevice(direccion)
                socket = conectar(equipo)
                val salida = socket.outputStream
                var i = 0
                while (i < datos.size) {
                    val fin = minOf(i + PARTE, datos.size)
                    salida.write(datos, i, fin - i)
                    salida.flush()
                    i = fin
                    // Las térmicas baratas tienen poco búfer.
                    Thread.sleep(20)
                }
                // Tiempo para que termine de imprimir antes de cortar.
                Thread.sleep(300)
                principal.post { resultado.success(true) }
            } catch (e: SecurityException) {
                principal.post { resultado.error("permiso", "Falta el permiso de Bluetooth", null) }
            } catch (e: Exception) {
                val mensaje = e.message ?: "No se pudo imprimir"
                principal.post { resultado.error("impresion", mensaje, null) }
            } finally {
                try {
                    socket?.close()
                } catch (_: IOException) {
                }
            }
        }
    }

    @SuppressLint("MissingPermission")
    private fun conectar(equipo: BluetoothDevice): BluetoothSocket {
        val intentos = listOf<() -> BluetoothSocket>(
            { equipo.createRfcommSocketToServiceRecord(SPP) },
            { equipo.createInsecureRfcommSocketToServiceRecord(SPP) },
            {
                val m = equipo.javaClass.getMethod("createRfcommSocket", Int::class.javaPrimitiveType)
                m.invoke(equipo, 1) as BluetoothSocket
            },
        )
        var ultimo: Exception? = null
        for (crear in intentos) {
            var s: BluetoothSocket? = null
            try {
                s = crear()
                s.connect()
                return s
            } catch (e: Exception) {
                ultimo = e
                try {
                    s?.close()
                } catch (_: IOException) {
                }
            }
        }
        throw IOException("No se pudo conectar con la impresora (${ultimo?.message})")
    }

    companion object {
        private val SPP: UUID = UUID.fromString("00001101-0000-1000-8000-00805F9B34FB")
        private const val PARTE = 256
    }
}
