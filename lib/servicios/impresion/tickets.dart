import '../../core/widgets/ticket_termico.dart';
import '../../datos/modelos.dart';
import 'texto_ticket.dart';

typedef T = TextoTicket;

/// Arma los tickets de 58 mm (comanda, recibo y cierre) igual que en el
/// Figma. Las mismas líneas se ven en la vista previa y se imprimen.
abstract final class Tickets {
  static const _igual = '================================';
  static const _guion = '--------------------------------';

  /// Comanda de cocina del envío [envio] de [orden], con [items] (lo nuevo).
  /// Lleva la mesa en grande, las notas en negrilla y, abajo, lo que ya
  /// estaba en cocina. Sin precios.
  static List<LineaTicket> comanda({
    required String negocio,
    required Orden orden,
    required int envio,
    required List<LineaOrden> items,
    required DateTime enviada,
    required DateTime impresa,
  }) {
    final l = <LineaTicket>[
      LineaTicket(
        T.centrar(T.sinTildes(negocio.toUpperCase())),
        EstiloTicket.negrita,
      ),
      LineaTicket(T.centrar('COMANDA DE COCINA')),
      const LineaTicket(_igual),
      LineaTicket(switch (orden.tipo) {
        TipoOrden.mesa => T.fila(
          'MESA ${orden.mesa}',
          'ENVIO $envio',
          T.anchoGrande,
        ),
        TipoOrden.paraLlevar => T.fila('LLEVAR', 'ENVIO $envio', T.anchoGrande),
        TipoOrden.domicilio => T.fila('DOMICILIO', '#$envio', T.anchoGrande),
      }, EstiloTicket.grande),
      LineaTicket(
        T.fila(
          'Orden ${orden.codigo}',
          '${T.diaMes(enviada)} ${T.hora(enviada)}',
        ),
      ),
      LineaTicket(
        T.fila(
          'Mesero: ${T.sinTildes(orden.mesero)}',
          orden.personas != null ? '${orden.personas} personas' : '',
        ),
      ),
      if (orden.tipo != TipoOrden.mesa && orden.cliente != null)
        LineaTicket('Cliente: ${T.sinTildes(orden.cliente!)}'),
      if (orden.tipo == TipoOrden.domicilio && orden.direccion != null)
        for (final r in T.partir(
          'Dir: ${T.sinTildes(orden.direccion!)}',
          T.ancho,
          sangria: '     ',
        ))
          LineaTicket(r),
      const LineaTicket(_guion),
      LineaTicket(
        'NUEVO  ·  ${items.length} '
        '${items.length == 1 ? 'PRODUCTO' : 'PRODUCTOS'}',
        EstiloTicket.invertido,
      ),
    ];
    for (final i in items) {
      l.add(const LineaTicket.vacia());
      final texto = T.compactar(
        '${i.cantidad} ${T.sinTildes(i.nombre).toUpperCase()}',
        T.anchoGrande,
      );
      for (final r in T.partir(texto, T.anchoGrande, sangria: '  ')) {
        l.add(LineaTicket(r, EstiloTicket.grande));
      }
      for (final n in i.notas) {
        l.add(
          LineaTicket(
            '    > ${T.sinTildes(n).toUpperCase()}',
            EstiloTicket.negrita,
          ),
        );
      }
    }
    // Lo que ya estaba en cocina, por envío.
    final previos = <int, List<LineaOrden>>{};
    final horas = <int, DateTime>{};
    for (final x in orden.lineas) {
      if (x.envio == null || x.envio! >= envio) continue;
      previos.putIfAbsent(x.envio!, () => []).add(x);
      horas[x.envio!] = x.enviada!;
    }
    for (final e in previos.keys.toList()..sort()) {
      l.add(const LineaTicket(_guion));
      l.add(LineaTicket('Ya en cocina (envio $e - ${T.horaCorta(horas[e]!)})'));
      for (final x in previos[e]!) {
        final t = '  ${x.cantidad} ${T.sinTildes(x.nombre)}';
        l.add(LineaTicket(t.length > T.ancho ? t.substring(0, T.ancho) : t));
      }
    }
    l.add(const LineaTicket(_guion));
    l.add(LineaTicket(' Impreso ${T.horaSegundos(impresa)} - Caja 1'));
    return l;
  }

  /// Ticket de prueba de la impresora.
  static List<LineaTicket> prueba({
    required String negocio,
    required String impresora,
    required DateTime hora,
  }) => [
    LineaTicket(
      T.centrar(T.sinTildes(negocio.toUpperCase())),
      EstiloTicket.negrita,
    ),
    LineaTicket(T.centrar('PRUEBA DE IMPRESORA')),
    const LineaTicket(_igual),
    LineaTicket(T.fila('Impresora', T.sinTildes(impresora))),
    LineaTicket(T.fila('Fecha', '${T.fecha(hora)} ${T.hora(hora)}')),
    const LineaTicket('12345678901234567890123456789012'),
    const LineaTicket('NORMAL'),
    const LineaTicket('NEGRILLA', EstiloTicket.negrita),
    const LineaTicket('GRANDE', EstiloTicket.grande),
    const LineaTicket('INVERTIDO', EstiloTicket.invertido),
    const LineaTicket(_igual),
    LineaTicket(T.centrar('Si lees esto, quedo lista.')),
  ];
}
