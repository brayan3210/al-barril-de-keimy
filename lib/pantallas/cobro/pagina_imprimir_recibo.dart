import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../core/formato/dinero.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/ticket_termico.dart';
import '../../core/widgets/vista_impresion.dart';
import '../../datos/muestra.dart';

/// 15 · Vista previa e impresión de recibo.
///
/// «Imprimir recibo» y «Enviar por WhatsApp» vuelven a 02 · Mesas, como en
/// el prototipo. Imprimir por Bluetooth llega en la fase 2 y enviar por
/// WhatsApp en la fase 3.
class PaginaImprimirRecibo extends StatelessWidget {
  const PaginaImprimirRecibo({super.key});

  @override
  Widget build(BuildContext context) {
    final orden = Muestra.ordenMesa3;
    return VistaImpresion(
      titulo: 'IMPRIMIR RECIBO',
      subtitulo:
          'Mesa ${orden.mesa} · orden ${orden.codigo} · ${cop(orden.total)}',
      siNoHayAnterior: Rutas.pagoRegistrado,
      impresora: Muestra.impresora,
      detalleImpresora: 'Conectada',
      impresoraLista: true,
      ticket: const TicketTermico(lineas: Muestra.ticketRecibo, logo: true),
      textoImprimir: 'Imprimir recibo',
      // El recibo real se imprime en la fase 3.
      alImprimir: (_) async => context.go(Rutas.mesas),
      secundaria: (
        // El Figma usa el ojo también aquí.
        texto: 'Enviar por WhatsApp',
        icono: Icono.eye,
        alTocar: () => context.go(Rutas.mesas),
      ),
    );
  }
}
