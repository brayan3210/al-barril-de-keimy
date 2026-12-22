import 'package:material_ui/material_ui.dart';

import '../tema/colores.dart';
import '../tema/tipografia.dart';
import 'logo.dart';

/// Cómo se imprime una línea del ticket de 58 mm.
enum EstiloTicket {
  /// Letra normal: 32 caracteres por línea.
  normal,

  /// Normal en negrilla.
  negrita,

  /// Doble tamaño en negrilla: 16 caracteres por línea.
  grande,

  /// Negrilla en blanco sobre negro (bloque invertido).
  invertido,
}

/// Una línea del ticket, ya armada a su ancho en caracteres.
class LineaTicket {
  const LineaTicket(this.texto, [this.estilo = EstiloTicket.normal]);

  /// Línea vacía.
  const LineaTicket.vacia() : texto = ' ', estilo = EstiloTicket.normal;

  final String texto;
  final EstiloTicket estilo;
}

/// Ticket térmico de 58 mm como en el Figma («Ticket / …»).
///
/// Se dibuja a 424 px de ancho, la medida del componente: 384 de papel útil
/// (los 384 puntos de la impresora) y 20 de margen a cada lado. Para la vista
/// previa se escala con [FittedBox].
class TicketTermico extends StatelessWidget {
  const TicketTermico({super.key, required this.lineas, this.logo = false});

  final List<LineaTicket> lineas;

  /// Logo en blanco y negro centrado arriba (recibo).
  final bool logo;

  static const ancho = 424.0;

  @override
  Widget build(BuildContext context) {
    final normal = Tipo.mono(20, color: Colores.tintaTicket, alto: 27);
    final negrita = Tipo.mono(
      20,
      peso: Peso.bold,
      color: Colores.tintaTicket,
      alto: 27,
    );
    final grande = Tipo.mono(
      40,
      peso: Peso.bold,
      color: Colores.tintaTicket,
      alto: 46,
    );

    Widget texto(String t, TextStyle estilo) =>
        Text(t, softWrap: false, overflow: TextOverflow.visible, style: estilo);

    return Container(
      width: ancho,
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 40),
      decoration: const BoxDecoration(
        color: Colores.papel,
        boxShadow: [
          BoxShadow(
            color: Colores.sombraTicket,
            offset: Offset(0, 12),
            blurRadius: 25,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (logo)
            const SizedBox(
              width: double.infinity,
              child: Padding(
                padding: EdgeInsets.only(bottom: 10),
                child: Center(child: LogoMono(ancho: 260)),
              ),
            ),
          for (final l in lineas)
            switch (l.estilo) {
              EstiloTicket.normal => texto(l.texto, normal),
              EstiloTicket.negrita => texto(l.texto, negrita),
              EstiloTicket.grande => texto(l.texto, grande),
              EstiloTicket.invertido => Container(
                color: Colores.tintaTicket,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                child: texto(l.texto, negrita.copyWith(color: Colores.blanco)),
              ),
            },
        ],
      ),
    );
  }
}
