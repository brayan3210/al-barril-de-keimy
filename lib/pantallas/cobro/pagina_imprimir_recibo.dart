import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../core/formato/dinero.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/ticket_termico.dart';
import '../../core/widgets/vista_impresion.dart';
import '../../datos/modelos.dart';
import '../../datos/repos/repo_ajustes.dart';
import '../../servicios/impresion/impresora.dart';
import '../../servicios/impresion/tickets.dart';
import '../administracion/hoja_impresora.dart';

/// 15 · Vista previa e impresión de recibo.
///
/// «Imprimir recibo» lo imprime con el logo en 1 bit; «Enviar por
/// WhatsApp» comparte una imagen del recibo (el cajero elige WhatsApp y el
/// chat). Los dos vuelven a 02 · Mesas, como en el prototipo.
class PaginaImprimirRecibo extends StatefulWidget {
  const PaginaImprimirRecibo({super.key, required this.ordenId});

  final int ordenId;

  @override
  State<PaginaImprimirRecibo> createState() => _PaginaImprimirReciboState();
}

class _PaginaImprimirReciboState extends State<PaginaImprimirRecibo> {
  final _llave = GlobalKey();
  late final _datos = _cargar();

  Future<(Orden?, List<LineaTicket>)> _cargar() async {
    final s = context.servicios;
    final o = await s.ordenes.orden(widget.ordenId);
    if (o == null) return (null, const <LineaTicket>[]);
    final a = await s.ajustes.todos();
    final lineas = Tickets.recibo(
      encabezado: Tickets.encabezadoRecibo(
        a[Clave.encabezado]!,
        a[Clave.telefono]!,
      ),
      nit: a[Clave.nit]!,
      pie: a[Clave.pie]!.split('\n').where((r) => r.trim().isNotEmpty).toList(),
      orden: o,
      hora: o.cerrada ?? s.reloj.ahora(),
    );
    return (o, lineas);
  }

  Future<void> _imprimir(List<LineaTicket> lineas, OpcionesImpresion op) async {
    final s = context.servicios;
    final mensajes = ScaffoldMessenger.of(context);
    final ir = GoRouter.of(context);
    try {
      await s.impresion.imprimir(
        lineas,
        copias: op.copias,
        corte: op.corte,
        logo: await s.logoRecibo(),
      );
      ir.go(Rutas.mesas);
    } on ErrorImpresora catch (e) {
      mensajes.showSnackBar(
        SnackBar(content: Text('El recibo no se imprimió: ${e.mensaje}')),
      );
    }
  }

  /// Comparte el recibo como imagen (WhatsApp lo recibe como foto).
  Future<void> _compartir(Orden o) async {
    final mensajes = ScaffoldMessenger.of(context);
    final ir = GoRouter.of(context);
    try {
      final borde =
          _llave.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final imagen = await borde.toImage(pixelRatio: 2);
      final png = await imagen.toByteData(format: ui.ImageByteFormat.png);
      final carpeta = await getTemporaryDirectory();
      final archivo = File(p.join(carpeta.path, 'recibo-${o.numero}.png'));
      await archivo.writeAsBytes(png!.buffer.asUint8List());
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(archivo.path, mimeType: 'image/png')],
          text: 'Recibo ${o.codigo} · ${cop(o.total)}',
        ),
      );
      ir.go(Rutas.mesas);
    } catch (_) {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No se pudo compartir el recibo.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<(Orden?, List<LineaTicket>)>(
      future: _datos,
      builder: (context, foto) {
        final datos = foto.data;
        if (datos == null || datos.$1 == null) return const Scaffold();
        final (o!, lineas) = datos;
        final impresion = context.servicios.impresion;
        return ListenableBuilder(
          listenable: impresion,
          builder: (context, _) => VistaImpresion(
            titulo: 'IMPRIMIR RECIBO',
            subtitulo: '${o.nombre} · orden ${o.codigo} · ${cop(o.total)}',
            siNoHayAnterior: Rutas.pagoDe(o.id),
            impresora: impresion.modelo,
            detalleImpresora: impresion.detalle,
            impresoraLista: impresion.estado == EstadoImpresora.conectada,
            alCambiarImpresora: () => elegirImpresora(context),
            copias: impresion.copias,
            corte: impresion.corte,
            llaveTicket: _llave,
            ticket: TicketTermico(lineas: lineas, logo: true),
            textoImprimir: 'Imprimir recibo',
            alImprimir: (op) => _imprimir(lineas, op),
            secundaria: (
              // El Figma usa el ojo también aquí.
              texto: 'Enviar por WhatsApp',
              icono: Icono.eye,
              alTocar: () => _compartir(o),
            ),
          ),
        );
      },
    );
  }
}
