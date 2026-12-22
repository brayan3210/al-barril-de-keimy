import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../app/sesion.dart';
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
      detalleImpresora: 'Conectada',
      impresoraLista: true,
      ticket: const TicketTermico(lineas: Muestra.ticketCierre),
      textoImprimir: 'Imprimir y respaldar',
      // El cierre real se imprime en la fase 4.
      alImprimir: (_) => _terminar(context),
      secundaria: (
        texto: 'Solo respaldar (sin imprimir)',
        icono: Icono.eye,
        alTocar: () => _terminar(context),
      ),
    );
  }

  /// Con el turno cerrado se cierra la sesión y se vuelve a 01 · Ingreso.
  Future<void> _terminar(BuildContext context) {
    return AlcanceSesion.de(context).salir(context.servicios);
  }
}
