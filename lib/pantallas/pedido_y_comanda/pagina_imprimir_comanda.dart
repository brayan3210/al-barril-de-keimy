import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/ticket_termico.dart';
import '../../core/widgets/vista_impresion.dart';
import '../../datos/modelos.dart';
import '../../datos/repos/repo_ajustes.dart';
import '../../servicios/impresion/impresora.dart';
import '../../servicios/impresion/tickets.dart';
import '../administracion/hoja_impresora.dart';

/// 14 · Vista previa e impresión de comanda.
///
/// Con [ordenId] muestra lo nuevo de la orden: «Imprimir comanda» la envía a
/// cocina y la imprime; «Mostrar en pantalla» solo la envía. Con
/// [comandaId] reimprime una comanda ya enviada. Las dos van a 13.
class PaginaImprimirComanda extends StatefulWidget {
  const PaginaImprimirComanda({super.key, this.ordenId, this.comandaId})
    : assert((ordenId == null) != (comandaId == null));

  final int? ordenId;
  final int? comandaId;

  @override
  State<PaginaImprimirComanda> createState() => _PaginaImprimirComandaState();
}

/// Lo que se va a imprimir.
class _Vista {
  const _Vista({
    required this.orden,
    required this.envio,
    required this.items,
    required this.enviada,
    this.comandaId,
  });

  final Orden orden;
  final int envio;
  final List<LineaOrden> items;
  final DateTime enviada;
  final int? comandaId;
}

class _PaginaImprimirComandaState extends State<PaginaImprimirComanda> {
  late final Future<(_Vista?, String)> _datos = _cargar();

  Future<(_Vista?, String)> _cargar() async {
    final s = context.servicios;
    final negocio = await s.ajustes.texto(Clave.nombreNegocio);
    if (widget.comandaId != null) {
      final c = await s.ordenes.comanda(widget.comandaId!);
      if (c == null) return (null, negocio);
      final o = (await s.ordenes.orden(c.ordenId))!;
      return (
        _Vista(
          orden: o,
          envio: c.envio,
          items: c.lineas,
          enviada: c.creada,
          comandaId: c.id,
        ),
        negocio,
      );
    }
    final o = await s.ordenes.orden(widget.ordenId!);
    if (o == null || o.nuevas.isEmpty) return (null, negocio);
    return (
      _Vista(
        orden: o,
        envio: o.envios + 1,
        items: o.nuevas,
        enviada: s.reloj.ahora(),
      ),
      negocio,
    );
  }

  List<LineaTicket> _lineas(_Vista v, String negocio, DateTime impresa) =>
      Tickets.comanda(
        negocio: negocio,
        orden: v.orden,
        envio: v.envio,
        items: v.items,
        enviada: v.enviada,
        impresa: impresa,
      );

  /// Envía a cocina si hace falta; devuelve la comanda.
  Future<int> _enviar(_Vista v) async {
    if (v.comandaId != null) return v.comandaId!;
    return context.servicios.ordenes.enviarACocina(v.orden.id);
  }

  Future<void> _imprimir(_Vista v, String negocio, OpcionesImpresion op) async {
    final s = context.servicios;
    final mensajes = ScaffoldMessenger.of(context);
    final ir = GoRouter.of(context);
    final id = await _enviar(v);
    try {
      await s.impresion.imprimir(
        _lineas(v, negocio, s.reloj.ahora()),
        copias: op.copias,
        corte: op.corte,
      );
      await s.impresion.recordar(copias: op.copias, corte: op.corte);
      await s.ordenes.marcarImpresa(id);
    } on ErrorImpresora catch (e) {
      await s.ordenes.marcarError(id, e.mensaje);
      mensajes.showSnackBar(
        SnackBar(content: Text('La comanda no se imprimió: ${e.mensaje}')),
      );
    }
    ir.go(Rutas.comandas);
  }

  Future<void> _soloPantalla(_Vista v) async {
    final ir = GoRouter.of(context);
    await _enviar(v);
    ir.go(Rutas.comandas);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<(_Vista?, String)>(
      future: _datos,
      builder: (context, foto) {
        final datos = foto.data;
        if (datos == null) return const Scaffold();
        final (v, negocio) = datos;
        if (v == null) return const _NadaQueEnviar();
        final impresion = context.servicios.impresion;
        final o = v.orden;
        final n = v.items.length;
        return ListenableBuilder(
          listenable: impresion,
          builder: (context, _) => VistaImpresion(
            titulo: v.comandaId == null ? 'IMPRIMIR COMANDA' : 'REIMPRIMIR',
            subtitulo:
                '${o.nombre} · envío #${v.envio} · '
                '$n ${n == 1 ? 'producto' : 'productos'}'
                '${v.comandaId == null ? (n == 1 ? ' nuevo' : ' nuevos') : ''}',
            siNoHayAnterior: Rutas.ordenDe(o.id),
            impresora: impresion.modelo,
            detalleImpresora: impresion.detalle,
            impresoraLista: impresion.estado == EstadoImpresora.conectada,
            alCambiarImpresora: () => elegirImpresora(context),
            copias: impresion.copias,
            corte: impresion.corte,
            ticket: TicketTermico(
              lineas: _lineas(v, negocio, context.servicios.reloj.ahora()),
            ),
            textoImprimir: v.comandaId == null
                ? 'Imprimir comanda'
                : 'Imprimir otra vez',
            alImprimir: (op) => _imprimir(v, negocio, op),
            secundaria: (
              texto: 'Mostrar en pantalla (sin impresora)',
              icono: Icono.eye,
              alTocar: () => _soloPantalla(v),
            ),
          ),
        );
      },
    );
  }
}

/// La orden ya no tiene nada nuevo (se envió desde otra pantalla).
class _NadaQueEnviar extends StatelessWidget {
  const _NadaQueEnviar();

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.mounted) context.go(Rutas.comandas);
    });
    return const Scaffold();
  }
}
