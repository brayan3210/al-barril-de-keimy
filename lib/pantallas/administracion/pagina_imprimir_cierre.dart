import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/ticket_termico.dart';
import '../../core/widgets/vista_impresion.dart';
import '../../datos/muestra.dart';

/// 16b · Vista previa e impresión de cierre.
///
/// «Imprimir y respaldar» y «Solo respaldar» terminan el turno y vuelven a
/// 01 · Ingreso, como en el prototipo. Imprimir llega en la fase 2 y el
/// respaldo a Drive en la fase 5.
class PaginaImprimirCierre extends StatelessWidget {
  const PaginaImprimirCierre({super.key});

  @override
  Widget build(BuildContext context) {
    return VistaImpresion(
      titulo: 'IMPRIMIR CIERRE',
      subtitulo:
          'Turno ${Muestra.diaTurnoCorto} · respaldo a Drive al imprimir',
      siNoHayAnterior: Rutas.cierreCaja,
      impresora: Muestra.impresora,
      ticket: const TicketTermico(lineas: Muestra.ticketCierre),
      textoImprimir: 'Imprimir y respaldar',
      alImprimir: () => context.go(Rutas.ingreso),
      secundaria: (
        texto: 'Solo respaldar (sin imprimir)',
        icono: Icono.eye,
        alTocar: () => context.go(Rutas.ingreso),
      ),
    );
  }
}
