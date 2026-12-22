import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../app/sesion.dart';
import '../../core/formato/tiempo.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/ticket_termico.dart';
import '../../core/widgets/vista_impresion.dart';
import '../../datos/base/base_datos.dart';
import '../../datos/repos/repo_ajustes.dart';
import '../../servicios/impresion/impresora.dart';
import '../../servicios/impresion/tickets.dart';
import 'hoja_impresora.dart';

/// 16b · Vista previa e impresión de cierre.
///
/// El turno ya quedó cerrado en 16. «Imprimir y respaldar» y «Solo
/// respaldar» cierran la sesión y vuelven a 01 · Ingreso, como en el
/// prototipo.
class PaginaImprimirCierre extends StatefulWidget {
  const PaginaImprimirCierre({super.key, required this.turnoId});

  final int turnoId;

  @override
  State<PaginaImprimirCierre> createState() => _PaginaImprimirCierreState();
}

class _PaginaImprimirCierreState extends State<PaginaImprimirCierre> {
  late final Future<(Turno?, List<LineaTicket>)> _datos = _cargar();

  Future<(Turno?, List<LineaTicket>)> _cargar() async {
    final s = context.servicios;
    final t = await s.turnos.turno(widget.turnoId);
    if (t == null || t.cierre == null) return (t, const <LineaTicket>[]);
    final r = await s.turnos.resumen([t.id]);
    final cerro = t.cerradoPor == null
        ? null
        : await s.usuarios.porId(t.cerradoPor!);
    final lineas = Tickets.cierre(
      negocio: await s.ajustes.texto(Clave.nombreNegocio),
      cerro: cerro?.nombre ?? '',
      apertura: t.apertura,
      cierre: t.cierre!,
      cobradas: r.cobradas,
      anuladas: r.anuladas,
      promedio: r.promedio,
      efectivo: r.medio(MetodoPago.efectivo),
      nequi: r.medio(MetodoPago.nequi),
      qr: r.medio(MetodoPago.qr),
      base: t.base ?? 0,
      contado: t.contado ?? 0,
      nota: t.nota,
      masVendidos: r.masVendidos,
      stockBajo: await s.turnos.stockBajo(),
      respaldo: t.respaldo ?? 'pendiente',
    );
    return (t, lineas);
  }

  /// Con el turno cerrado se cierra la sesión y se vuelve a 01 · Ingreso.
  Future<void> _terminar() {
    return AlcanceSesion.de(context).salir(context.servicios);
  }

  Future<void> _imprimir(List<LineaTicket> lineas, OpcionesImpresion op) async {
    final s = context.servicios;
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await s.impresion.imprimir(lineas, copias: op.copias, corte: op.corte);
    } on ErrorImpresora catch (e) {
      mensajes.showSnackBar(
        SnackBar(content: Text('El cierre no se imprimió: ${e.mensaje}')),
      );
      return;
    }
    await _terminar();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<(Turno?, List<LineaTicket>)>(
      future: _datos,
      builder: (context, foto) {
        final datos = foto.data;
        if (datos == null || datos.$1 == null) return const Scaffold();
        final (t!, lineas) = datos;
        final impresion = context.servicios.impresion;
        return ListenableBuilder(
          listenable: impresion,
          builder: (context, _) => VistaImpresion(
            titulo: 'IMPRIMIR CIERRE',
            subtitulo:
                'Turno ${diaCorto(t.apertura)} · respaldo a Drive al imprimir',
            siNoHayAnterior: Rutas.ventas,
            impresora: impresion.modelo,
            detalleImpresora: impresion.detalle,
            impresoraLista: impresion.estado == EstadoImpresora.conectada,
            alCambiarImpresora: () => elegirImpresora(context),
            copias: impresion.copias,
            corte: impresion.corte,
            ticket: TicketTermico(lineas: lineas),
            textoImprimir: 'Imprimir y respaldar',
            alImprimir: (op) => _imprimir(lineas, op),
            secundaria: (
              texto: 'Solo respaldar (sin imprimir)',
              icono: Icono.eye,
              alTocar: _terminar,
            ),
          ),
        );
      },
    );
  }
}
