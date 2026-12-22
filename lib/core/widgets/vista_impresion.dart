import 'package:material_ui/material_ui.dart';

import '../tema/colores.dart';
import '../tema/tipografia.dart';
import 'botones.dart';
import 'encabezado.dart';
import 'formulario.dart';
import 'icono.dart';
import 'ticket_termico.dart';

/// Botón de abajo de [VistaImpresion] (con borde).
typedef AccionSecundaria = ({String texto, Icono icono, VoidCallback alTocar});

/// Copias y corte elegidos en la vista previa.
typedef OpcionesImpresion = ({int copias, bool corte});

/// Pantalla de vista previa e impresión de un ticket (14 comanda, 15 recibo,
/// 16b cierre): impresora, ticket a 70 %, copias, corte automático y
/// acciones.
class VistaImpresion extends StatefulWidget {
  const VistaImpresion({
    super.key,
    required this.titulo,
    required this.subtitulo,
    required this.siNoHayAnterior,
    required this.impresora,
    required this.detalleImpresora,
    required this.impresoraLista,
    required this.ticket,
    required this.textoImprimir,
    required this.alImprimir,
    required this.secundaria,
    this.alCambiarImpresora,
    this.copias = 1,
    this.corte = true,
    this.llaveTicket,
  });

  final String titulo;
  final String subtitulo;
  final String siNoHayAnterior;

  /// Modelo de la impresora («PT-210») y su estado («Conectada»).
  final String impresora;
  final String detalleImpresora;

  /// Verde si la última impresión salió bien; si no, en rojo.
  final bool impresoraLista;
  final TicketTermico ticket;
  final String textoImprimir;

  /// Mientras imprime, el botón se ve ocupado.
  final Future<void> Function(OpcionesImpresion) alImprimir;
  final AccionSecundaria secundaria;
  final VoidCallback? alCambiarImpresora;
  final int copias;
  final bool corte;

  /// Para sacar una imagen del ticket (recibo por WhatsApp).
  final GlobalKey? llaveTicket;

  @override
  State<VistaImpresion> createState() => _VistaImpresionState();
}

class _VistaImpresionState extends State<VistaImpresion> {
  late var _copias = widget.copias;
  late var _corte = widget.corte;
  var _imprimiendo = false;

  Future<void> _imprimir() async {
    setState(() => _imprimiendo = true);
    try {
      await widget.alImprimir((copias: _copias, corte: _corte));
    } finally {
      if (mounted) setState(() => _imprimiendo = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            children: [
              EncabezadoConAtras(
                titulo: widget.titulo,
                subtitulo: widget.subtitulo,
                siNoHayAnterior: widget.siNoHayAnterior,
              ),
              const SizedBox(height: 10),
              _Impresora(
                modelo: widget.impresora,
                detalle: widget.detalleImpresora,
                lista: widget.impresoraLista,
                alCambiar: widget.alCambiarImpresora,
              ),
              const SizedBox(height: 12),
              Expanded(
                child: _Bandeja(
                  ticket: RepaintBoundary(
                    key: widget.llaveTicket,
                    child: widget.ticket,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text(
                    'Copias',
                    style: Tipo.poppins(13, color: Colores.texto2),
                  ),
                  const SizedBox(width: 10),
                  Contador.discreto(
                    valor: _copias,
                    alCambiar: (n) => setState(() => _copias = n),
                  ),
                  const Spacer(),
                  const IconoSvg(
                    Icono.scissors,
                    tamano: 16,
                    color: Colores.texto2,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Corte automático',
                    style: Tipo.poppins(12, color: Colores.texto2),
                  ),
                  const SizedBox(width: 8),
                  Interruptor.pequeno(
                    valor: _corte,
                    etiqueta: 'Corte automático',
                    alCambiar: (v) => setState(() => _corte = v),
                  ),
                ],
              ),
              const SizedBox(height: 36),
              BotonPrimario(
                texto: _imprimiendo ? 'Imprimiendo…' : widget.textoImprimir,
                icono: Icono.printer,
                tamanoIcono: 20,
                separacion: 10,
                alto: 54,
                alTocar: _imprimiendo ? null : _imprimir,
              ),
              const SizedBox(height: 8),
              BotonContorno(
                texto: widget.secundaria.texto,
                icono: widget.secundaria.icono,
                alto: 46,
                grosorBorde: 1,
                tamanoTexto: 13,
                tamanoIcono: 18,
                separacion: 8,
                alTocar: _imprimiendo ? null : widget.secundaria.alTocar,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Impresora extends StatelessWidget {
  const _Impresora({
    required this.modelo,
    required this.detalle,
    required this.lista,
    this.alCambiar,
  });

  final String modelo;
  final String detalle;
  final bool lista;
  final VoidCallback? alCambiar;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          IconoSvg(
            Icono.bt,
            tamano: 18,
            color: lista ? Colores.pagado : Colores.alerta,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$modelo · 58 mm',
                  style: Tipo.poppins(13, peso: Peso.semibold),
                ),
                Text(
                  detalle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Tipo.poppins(
                    11,
                    color: lista ? Colores.pagado : Colores.alerta,
                  ),
                ),
              ],
            ),
          ),
          Semantics(
            button: true,
            label: 'Cambiar impresora',
            excludeSemantics: true,
            child: GestureDetector(
              onTap: alCambiar,
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Cambiar',
                  style: Tipo.poppins(
                    12,
                    peso: Peso.semibold,
                    color: Colores.fuego,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// «Bandeja vista previa»: el ticket a 70 % de su tamaño, con desplazamiento
/// para verlo completo.
class _Bandeja extends StatelessWidget {
  const _Bandeja({required this.ticket});

  final Widget ticket;

  static const _escala = 0.7;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: ColoredBox(
        color: Colores.superficie2,
        child: Stack(
          children: [
            Positioned.fill(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(0, 16, 0, 24),
                child: Center(
                  child: SizedBox(
                    width: TicketTermico.ancho * _escala,
                    child: FittedBox(
                      fit: BoxFit.fitWidth,
                      alignment: Alignment.topCenter,
                      child: ticket,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colores.veloEtiqueta,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const IconoSvg(
                      Icono.eye,
                      tamano: 12,
                      color: Colores.blanco,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Tamaño real 58 mm',
                      style: Tipo.poppins(
                        10,
                        peso: Peso.medium,
                        color: Colores.blanco,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
