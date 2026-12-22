import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../core/formato/dinero.dart';
import '../../core/formato/tiempo.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/icono.dart';
import '../../datos/modelos.dart';
import '../../datos/muestra.dart';

/// 05 · Revisar orden y enviar comanda.
///
/// «Enviar N nuevos a cocina» va a 14 (vista previa de la comanda) y
/// «Cobrar mesa» a 06.
class PaginaRevisarOrden extends StatelessWidget {
  const PaginaRevisarOrden({super.key, this.orden});

  /// Por defecto la orden de la mesa 3 del Figma.
  final Orden? orden;

  @override
  Widget build(BuildContext context) {
    final o = orden ?? Muestra.ordenMesa3;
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
                    titulo: 'ORDEN MESA ${o.mesa}',
                    subtitulo:
                        '${o.codigo} · abierta ${horaCorta(o.abierta)} · '
                        '${tiempoMesa(o.duracion)}',
                    siNoHayAnterior: Rutas.mesas,
                  ),
                  const SizedBox(height: 12),
                  const _EstadoImpresora(),
                  const SizedBox(height: 14),
                  for (final (i, l) in o.lineas.indexed) ...[
                    if (i > 0) const SizedBox(height: 10),
                    _TarjetaLinea(linea: l),
                  ],
                  const SizedBox(height: 14),
                  _Totales(orden: o),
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
                        : () => context.push(Rutas.imprimirComanda),
                  ),
                  const SizedBox(height: 10),
                  BotonContorno(
                    texto: 'Cobrar mesa',
                    icono: Icono.cash,
                    color: Colores.dorado,
                    colorBorde: Colores.dorado,
                    tamanoTexto: 16,
                    peso: Peso.semibold,
                    alTocar: () => context.push(Rutas.cobrar),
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

class _EstadoImpresora extends StatelessWidget {
  const _EstadoImpresora();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colores.pagado10,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const IconoSvg(Icono.bt, tamano: 18, color: Colores.pagado),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Impresora térmica 58 mm · Conectada',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Tipo.poppins(13, peso: Peso.medium, color: Colores.pagado),
            ),
          ),
        ],
      ),
    );
  }
}

/// Producto de la orden: cantidad, nombre, nota, estado y valor. Los nuevos
/// (sin enviar) llevan borde naranja.
class _TarjetaLinea extends StatelessWidget {
  const _TarjetaLinea({required this.linea});

  final LineaOrden linea;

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

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(16),
        border: linea.esNueva
            ? Border.all(color: Colores.fuego60, width: 1.5)
            : null,
      ),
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
                  linea.producto.nombre,
                  style: Tipo.poppins(14, peso: Peso.semibold),
                ),
                if (linea.notas.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  fila(Icono.msg, linea.notas.join(' · '), Colores.fuego, 12),
                ],
                const SizedBox(height: 3),
                if (linea.esNueva)
                  fila(Icono.flame, 'Nuevo · sin enviar', Colores.dorado, 11)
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
    );
  }
}

class _Totales extends StatelessWidget {
  const _Totales({required this.orden});

  final Orden orden;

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
          fila('Propina sugerida (opcional)', cop(orden.propina)),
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
