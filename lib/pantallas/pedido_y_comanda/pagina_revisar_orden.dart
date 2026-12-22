import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../core/formato/dinero.dart';
import '../../core/formato/tiempo.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/hoja_inferior.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/latido.dart';
import '../../datos/modelos.dart';
import '../../servicios/impresion/impresora.dart';
import 'hoja_anular.dart';
import 'hoja_nota_cocina.dart';

/// 05 · Revisar orden y enviar comanda.
///
/// «Enviar N nuevos a cocina» va a 14 (vista previa de la comanda) y
/// «Cobrar mesa» a 06. Tocar un producto nuevo abre 04 para cambiarlo; uno
/// que ya está en cocina se quita con motivo.
class PaginaRevisarOrden extends StatefulWidget {
  const PaginaRevisarOrden({super.key, required this.ordenId});

  final int ordenId;

  @override
  State<PaginaRevisarOrden> createState() => _PaginaRevisarOrdenState();
}

class _PaginaRevisarOrdenState extends State<PaginaRevisarOrden> {
  late final _orden = context.servicios.ordenes.verOrden(widget.ordenId);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Orden?>(
      stream: _orden,
      builder: (context, foto) {
        final o = foto.data;
        if (o == null) return const Scaffold();
        if (o.estado == EstadoOrden.anulada) return const _OrdenAnulada();
        return Latido(hijo: (_) => _pantalla(o));
      },
    );
  }

  Future<void> _tocarLinea(LineaOrden l) async {
    if (!l.esNueva) return abrirAnular(context, l);
    final s = context.servicios;
    final r = await abrirNotaCocina(
      context,
      nombre: l.nombre,
      precio: l.precio,
      cantidad: l.cantidad,
      notas: l.notas,
    );
    if (r == null) return;
    await s.ordenes.editarNuevo(l.itemId, cantidad: r.cantidad, notas: r.notas);
  }

  /// Propina voluntaria: sin propina, 10 % u otro valor.
  Future<void> _propina(Orden o) async {
    final diez = (o.subtotal * 0.1 / 100).round() * 100;
    final elegida = await mostrarHoja<int>(
      context,
      (hoja) => CuerpoHoja(
        titulo: 'PROPINA',
        hijos: [
          Text(
            'Es voluntaria y se suma al total de la cuenta.',
            style: Tipo.poppins(13, color: Colores.texto2),
          ),
          BotonContorno(
            texto: 'Sin propina',
            alTocar: () => Navigator.of(hoja).pop(0),
          ),
          BotonContorno(
            texto: '10 % · ${cop(diez)}',
            color: Colores.dorado,
            colorBorde: Colores.dorado,
            alTocar: () => Navigator.of(hoja).pop(diez),
          ),
        ],
      ),
    );
    if (elegida == null || !mounted) return;
    await context.servicios.ordenes.ponerPropina(o.id, elegida);
  }

  Widget _pantalla(Orden o) {
    final nuevos = o.nuevas.length;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                children: [
                  EncabezadoConAtras(
                    titulo: 'ORDEN ${o.nombre.toUpperCase()}',
                    subtitulo:
                        '${o.codigo} · abierta ${horaCorta(o.abierta)} · '
                        '${tiempoMesa(o.duracion)}',
                    siNoHayAnterior: Rutas.mesas,
                  ),
                  const SizedBox(height: 12),
                  ListenableBuilder(
                    listenable: context.servicios.impresion,
                    builder: (context, _) =>
                        _EstadoImpresora(servicio: context.servicios.impresion),
                  ),
                  const SizedBox(height: 14),
                  for (final (i, l) in o.lineas.indexed) ...[
                    if (i > 0) const SizedBox(height: 10),
                    _TarjetaLinea(linea: l, alTocar: () => _tocarLinea(l)),
                  ],
                  const SizedBox(height: 14),
                  _Totales(orden: o, alPropina: () => _propina(o)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
              child: Column(
                children: [
                  BotonPrimario(
                    texto: nuevos == 1
                        ? 'Enviar 1 nuevo a cocina'
                        : 'Enviar $nuevos nuevos a cocina',
                    icono: Icono.printer,
                    tamanoIcono: 20,
                    separacion: 10,
                    alTocar: nuevos == 0
                        ? null
                        : () => context.push(Rutas.enviarComanda(o.id)),
                  ),
                  const SizedBox(height: 10),
                  BotonContorno(
                    texto: 'Cobrar mesa',
                    icono: Icono.cash,
                    color: Colores.dorado,
                    colorBorde: Colores.dorado,
                    tamanoTexto: 16,
                    peso: Peso.semibold,
                    alTocar: () => context.push(Rutas.cobrarDe(o.id)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Cómo está la impresora: verde si la última impresión salió, ámbar si
/// aún no se ha probado y roja si falló o no hay impresora.
class _EstadoImpresora extends StatelessWidget {
  const _EstadoImpresora({required this.servicio});

  final ServicioImpresion servicio;

  @override
  Widget build(BuildContext context) {
    final (color, fondo, texto) = switch (servicio.estado) {
      EstadoImpresora.conectada => (
        Colores.pagado,
        Colores.pagado10,
        'Impresora térmica 58 mm · Conectada',
      ),
      EstadoImpresora.elegida => (
        Colores.dorado,
        Colores.dorado10,
        'Impresora ${servicio.nombre} · sin probar',
      ),
      EstadoImpresora.falla => (
        Colores.alerta,
        Colores.alerta10,
        'Impresora sin conexión · revisa que esté prendida',
      ),
      EstadoImpresora.sinElegir => (
        Colores.alerta,
        Colores.alerta10,
        'Sin impresora · elígela en Ajustes',
      ),
    };
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          IconoSvg(Icono.bt, tamano: 18, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              texto,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Tipo.poppins(13, peso: Peso.medium, color: color),
            ),
          ),
        ],
      ),
    );
  }
}

/// Todo se quitó y no había pagos: la orden no fue venta.
class _OrdenAnulada extends StatelessWidget {
  const _OrdenAnulada();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          child: Column(
            children: [
              const EncabezadoConAtras(
                titulo: 'ORDEN ANULADA',
                subtitulo: 'Se quitó todo: la mesa quedó libre',
                siNoHayAnterior: Rutas.mesas,
              ),
              const Spacer(),
              BotonPrimario(
                texto: 'Volver a mesas',
                alTocar: () => context.go(Rutas.mesas),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Producto de la orden: cantidad, nombre, nota, estado y valor. Los nuevos
/// (sin enviar) llevan borde naranja.
class _TarjetaLinea extends StatelessWidget {
  const _TarjetaLinea({required this.linea, required this.alTocar});

  final LineaOrden linea;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    Widget fila(Icono icono, String texto, Color color, double tamano) => Row(
      children: [
        IconoSvg(icono, tamano: 12, color: color),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            texto,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Tipo.poppins(tamano, color: color),
          ),
        ),
      ],
    );

    // El borde lo dibuja el contenedor, como en el Figma; el toque va encima.
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(16),
        border: linea.esNueva
            ? Border.all(color: Colores.fuego60, width: 1.5)
            : null,
      ),
      child: Pulsable(
        alTocar: alTocar,
        radio: 16,
        etiqueta: linea.esNueva
            ? 'Cambiar ${linea.nombre}'
            : 'Quitar ${linea.nombre} de la orden',
        child: Padding(
          padding: EdgeInsets.all(linea.esNueva ? 15.5 : 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colores.superficie2,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${linea.cantidad}×',
                  style: Tipo.bebas(20, color: Colores.dorado),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      linea.nombre,
                      style: Tipo.poppins(14, peso: Peso.semibold),
                    ),
                    if (linea.notas.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      fila(
                        Icono.msg,
                        linea.notas.join(' · '),
                        Colores.fuego,
                        12,
                      ),
                    ],
                    const SizedBox(height: 3),
                    if (linea.esNueva)
                      fila(
                        Icono.flame,
                        'Nuevo · sin enviar',
                        Colores.dorado,
                        11,
                      )
                    else
                      fila(
                        Icono.check,
                        'En cocina · ${horaCorta(linea.enviada!)}',
                        Colores.pagado,
                        11,
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 76,
                child: Text(
                  cop(linea.total),
                  textAlign: TextAlign.right,
                  style: Tipo.poppins(14, peso: Peso.semibold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Totales extends StatelessWidget {
  const _Totales({required this.orden, required this.alPropina});

  final Orden orden;
  final VoidCallback alPropina;

  @override
  Widget build(BuildContext context) {
    Widget fila(String a, String b) => Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(a, style: Tipo.poppins(14, color: Colores.texto2)),
        Text(b, style: Tipo.poppins(14)),
      ],
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          fila('Subtotal', cop(orden.subtotal)),
          const SizedBox(height: 8),
          if (orden.valorDomicilio > 0) ...[
            fila('Domicilio', cop(orden.valorDomicilio)),
            const SizedBox(height: 8),
          ],
          Semantics(
            button: true,
            label: 'Propina sugerida, ${cop(orden.propina)}',
            excludeSemantics: true,
            child: GestureDetector(
              onTap: alPropina,
              behavior: HitTestBehavior.opaque,
              child: fila('Propina sugerida (opcional)', cop(orden.propina)),
            ),
          ),
          const SizedBox(height: 8),
          const Divider(height: 1, thickness: 1, color: Colores.borde),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('TOTAL', style: Tipo.bebas(26, tracking: 0.02)),
              Text(
                cop(orden.total),
                style: Tipo.bebas(34, color: Colores.dorado),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
