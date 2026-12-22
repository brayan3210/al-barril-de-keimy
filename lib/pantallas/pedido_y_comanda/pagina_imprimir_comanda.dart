import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/ticket_termico.dart';
import '../../datos/muestra.dart';

/// 14 · Vista previa e impresión de comanda.
///
/// «Imprimir comanda» y «Mostrar en pantalla» van a 13 · Comandas. La
/// impresión por Bluetooth llega en la fase 2.
class PaginaImprimirComanda extends StatefulWidget {
  const PaginaImprimirComanda({super.key});

  @override
  State<PaginaImprimirComanda> createState() => _PaginaImprimirComandaState();
}

class _PaginaImprimirComandaState extends State<PaginaImprimirComanda> {
  var _copias = 1;
  var _corte = true;

  @override
  Widget build(BuildContext context) {
    final orden = Muestra.ordenMesa3;
    final nuevos = orden.nuevas.length;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            children: [
              EncabezadoConAtras(
                titulo: 'IMPRIMIR COMANDA',
                subtitulo:
                    'Mesa ${orden.mesa} · envío #${orden.envios + 1} · '
                    '$nuevos productos nuevos',
                siNoHayAnterior: Rutas.revisarOrden,
              ),
              const SizedBox(height: 10),
              const _Impresora(),
              const SizedBox(height: 12),
              const Expanded(child: _Bandeja(lineas: Muestra.ticketComanda)),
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
                texto: 'Imprimir comanda',
                icono: Icono.printer,
                tamanoIcono: 20,
                separacion: 10,
                alto: 54,
                alTocar: () => context.go(Rutas.comandas),
              ),
              const SizedBox(height: 8),
              BotonContorno(
                texto: 'Mostrar en pantalla (sin impresora)',
                icono: Icono.eye,
                alto: 46,
                grosorBorde: 1,
                tamanoTexto: 13,
                tamanoIcono: 18,
                separacion: 8,
                alTocar: () => context.go(Rutas.comandas),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Impresora extends StatelessWidget {
  const _Impresora();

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
                  '${Muestra.impresora} · 58 mm',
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
  const _Bandeja({required this.lineas});

  final List<LineaTicket> lineas;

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
                      child: TicketTermico(lineas: lineas),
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
