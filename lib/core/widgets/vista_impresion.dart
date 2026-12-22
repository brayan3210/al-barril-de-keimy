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

/// Pantalla de vista previa e impresión de un ticket (14 comanda, 15 recibo):
/// impresora conectada, ticket a 70 %, copias, corte automático y acciones.
///
/// La impresión por Bluetooth llega en la fase 2; hoy los botones solo
/// siguen la navegación del prototipo.
class VistaImpresion extends StatefulWidget {
  const VistaImpresion({
    super.key,
    required this.titulo,
    required this.subtitulo,
    required this.siNoHayAnterior,
    required this.impresora,
    required this.ticket,
    required this.textoImprimir,
    required this.alImprimir,
    required this.secundaria,
  });

  final String titulo;
  final String subtitulo;
  final String siNoHayAnterior;

  /// Modelo de la impresora («PT-210»).
  final String impresora;
  final TicketTermico ticket;
  final String textoImprimir;
  final VoidCallback alImprimir;
  final AccionSecundaria secundaria;

  @override
  State<VistaImpresion> createState() => _VistaImpresionState();
}

class _VistaImpresionState extends State<VistaImpresion> {
  var _copias = 1;
  var _corte = true;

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
              _Impresora(modelo: widget.impresora),
              const SizedBox(height: 12),
              Expanded(child: _Bandeja(ticket: widget.ticket)),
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
                texto: widget.textoImprimir,
                icono: Icono.printer,
                tamanoIcono: 20,
                separacion: 10,
                alto: 54,
                alTocar: widget.alImprimir,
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
                alTocar: widget.secundaria.alTocar,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Impresora extends StatelessWidget {
  const _Impresora({required this.modelo});

  final String modelo;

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
          const IconoSvg(Icono.bt, tamano: 18, color: Colores.pagado),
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
                  'Conectada · papel OK',
                  style: Tipo.poppins(11, color: Colores.pagado),
                ),
              ],
            ),
          ),
          // Elegir otra impresora llega con la conexión Bluetooth (fase 2).
          Text(
            'Cambiar',
            style: Tipo.poppins(12, peso: Peso.semibold, color: Colores.fuego),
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

  final TicketTermico ticket;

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
