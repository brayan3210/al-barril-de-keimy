import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/ticket_termico.dart';
import '../../core/widgets/vista_impresion.dart';
import '../../datos/muestra.dart';

/// 14 · Vista previa e impresión de comanda.
///
/// «Imprimir comanda» y «Mostrar en pantalla» van a 13 · Comandas.
class PaginaImprimirComanda extends StatelessWidget {
  const PaginaImprimirComanda({super.key});

  @override
  Widget build(BuildContext context) {
    final orden = Muestra.ordenMesa3;
    return VistaImpresion(
      titulo: 'IMPRIMIR COMANDA',
      subtitulo:
          'Mesa ${orden.mesa} · envío #${orden.envios + 1} · '
          '${orden.nuevas.length} productos nuevos',
      siNoHayAnterior: Rutas.revisarOrden,
      impresora: Muestra.impresora,
      ticket: const TicketTermico(lineas: Muestra.ticketComanda),
      textoImprimir: 'Imprimir comanda',
      alImprimir: () => context.go(Rutas.comandas),
      secundaria: (
        texto: 'Mostrar en pantalla (sin impresora)',
        icono: Icono.eye,
        alTocar: () => context.go(Rutas.comandas),
      ),
    );
  }
}
