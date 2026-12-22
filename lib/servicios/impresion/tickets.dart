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

  /// Recibo del cliente: encabezado del negocio, productos con valor,
  /// total, cómo pagó y el cambio. Lleva la leyenda de comprobante interno
  /// (no es factura electrónica).
  static List<LineaTicket> recibo({
    required List<String> encabezado,
    required String nit,
    required List<String> pie,
    required Orden orden,
    required DateTime hora,
  }) {
    final o = orden;
    final quien = switch (o.tipo) {
      TipoOrden.mesa => 'Mesa ${o.mesa}',
      TipoOrden.paraLlevar => 'Para llevar',
      TipoOrden.domicilio => 'Domicilio',
    };
    final l = <LineaTicket>[
      for (final r in encabezado) LineaTicket(T.centrar(T.sinTildes(r))),
      if (nit.trim().isNotEmpty)
        LineaTicket(T.centrar('NIT ${T.sinTildes(nit.trim())}')),
      const LineaTicket(_igual),
      LineaTicket(
        T.fila('RECIBO ${o.codigo}', T.fecha(hora)),
        EstiloTicket.negrita,
      ),
      LineaTicket(T.fila('$quien - ${T.sinTildes(o.mesero)}', T.hora(hora))),
      if (o.tipo != TipoOrden.mesa && o.cliente != null)
        LineaTicket('Cliente: ${T.sinTildes(o.cliente!)}'),
      const LineaTicket(_guion),
      LineaTicket(T.fila('CANT  DESCRIPCION', 'VALOR'), EstiloTicket.negrita),
    ];
    for (final x in o.lineas) {
      final valor = T.valor(x.total);
      final cant = '${x.cantidad}'.padRight(6);
      final libre = T.ancho - cant.length - 1 - valor.length;
      l.add(
        LineaTicket(
          T.fila('$cant${T.acortar(T.sinTildes(x.nombre), libre)}', valor),
        ),
      );
    }
    l
      ..add(const LineaTicket(_guion))
      ..add(LineaTicket(T.fila('Subtotal', T.valor(o.subtotal))));
    if (o.valorDomicilio > 0) {
      l.add(LineaTicket(T.fila('Domicilio', T.valor(o.valorDomicilio))));
    }
    if (o.propina > 0) {
      l.add(LineaTicket(T.fila('Propina', T.valor(o.propina))));
    }
    l
      ..add(
        LineaTicket(
          T.fila('TOTAL', '\$${T.valor(o.total)}', T.anchoGrande),
          EstiloTicket.grande,
        ),
      )
      ..add(const LineaTicket(_guion));
    for (final p in o.pagos) {
      switch (p.metodo) {
        case MetodoPago.efectivo:
          l.add(
            LineaTicket(T.fila('Efectivo', T.valor(p.recibido ?? p.monto))),
          );
          l.add(
            LineaTicket(
              T.fila('Cambio', T.valor(p.cambio ?? 0)),
              EstiloTicket.negrita,
            ),
          );
        case MetodoPago.nequi || MetodoPago.qr:
          final medio = p.metodo == MetodoPago.nequi ? 'Nequi' : 'QR';
          l.add(LineaTicket(T.fila(medio, T.valor(p.monto))));
          if (p.referencia != null) {
            l.add(LineaTicket(T.fila('  Ref.', T.sinTildes(p.referencia!))));
          }
      }
    }
    if (o.restante > 0) {
      l.add(
        LineaTicket(
          T.fila('POR PAGAR', T.valor(o.restante)),
          EstiloTicket.negrita,
        ),
      );
    }
    l.add(const LineaTicket(_igual));
    for (final (i, r) in pie.indexed) {
      l.add(
        LineaTicket(
          T.centrar(T.sinTildes(r)),
          i == 0 ? EstiloTicket.negrita : EstiloTicket.normal,
        ),
      );
    }
    l
      ..add(const LineaTicket.vacia())
      ..add(LineaTicket(T.centrar('Comprobante interno de venta.')))
      ..add(LineaTicket(T.centrar('No es factura electronica.')));
    return l;
  }

  /// Renglones del encabezado del recibo con el teléfono puesto (los que
  /// lo piden no salen si no hay teléfono).
  static List<String> encabezadoRecibo(String plantilla, String telefono) => [
    for (final r in plantilla.split('\n'))
      if (r.trim().isNotEmpty &&
          (!r.contains('{telefono}') || telefono.trim().isNotEmpty))
        r.trim().replaceAll('{telefono}', telefono.trim()),
  ];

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
