import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../core/formato/dinero.dart';
import '../../core/formato/tiempo.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/decoracion.dart';
import '../../core/widgets/icono.dart';
import '../../datos/modelos.dart';

/// 08 · Pago confirmado.
///
/// La cuenta ya quedó cobrada y la mesa libre. «Imprimir recibo» y «Enviar
/// recibo por WhatsApp» abren 15; «Liberar mesa» vuelve a 02 · Mesas.
class PaginaPagoRegistrado extends StatefulWidget {
  const PaginaPagoRegistrado({super.key, required this.ordenId});

  final int ordenId;

  @override
  State<PaginaPagoRegistrado> createState() => _PaginaPagoRegistradoState();
}

class _PaginaPagoRegistradoState extends State<PaginaPagoRegistrado> {
  late final _orden = context.servicios.ordenes.orden(widget.ordenId);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Orden?>(
      future: _orden,
      builder: (context, foto) {
        final o = foto.data;
        if (o == null) return const Scaffold();
        return _pantalla(o);
      },
    );
  }

  Widget _pantalla(Orden orden) {
    final total = orden.total;
    final metodos = {for (final p in orden.pagos) p.metodo};
    final recibido = orden.pagos.fold(0, (s, p) => s + (p.recibido ?? p.monto));
    final cambio = orden.pagos.fold(0, (s, p) => s + (p.cambio ?? 0));
    final hora = orden.cerrada ?? orden.abierta;
    final liberar = orden.tipo == TipoOrden.mesa
        ? 'Liberar mesa ${orden.mesa} y volver'
        : 'Terminar y volver';

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Positioned(
                    top: 46,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Brillo(
                        color: Colores.pagado16,
                        diametro: 320,
                        desenfoque: 50,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 106, 20, 28),
                    child: Column(
                      children: [
                        Semantics(
                          label: 'Pago registrado',
                          child: Container(
                            width: 112,
                            height: 112,
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                              color: Colores.pagado,
                              shape: BoxShape.circle,
                            ),
                            child: const IconoSvg(
                              Icono.checkGrueso,
                              tamano: 56,
                              color: Colores.tinta,
                            ),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Text(
                          '¡PAGO REGISTRADO!',
                          style: Tipo.bebas(36, tracking: 0.02),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${orden.nombre} · Orden ${orden.codigo} · '
                          '${horaCorta(hora)}',
                          style: Tipo.poppins(13, color: Colores.texto2),
                        ),
                        const SizedBox(height: 25),
                        _Resumen(
                          total: total,
                          metodo: metodos.length == 1
                              ? metodos.single.nombre
                              : 'Mixto',
                          recibido: recibido,
                          cambio: cambio,
                        ),
                        const Spacer(),
                        const SizedBox(height: 24),
                        BotonContorno(
                          texto: 'Imprimir recibo',
                          icono: Icono.printer,
                          fondo: Colores.superficie,
                          grosorBorde: 1,
                          peso: Peso.semibold,
                          alTocar: () => context.push(Rutas.reciboDe(orden.id)),
                        ),
                        const SizedBox(height: 10),
                        BotonContorno(
                          texto: 'Enviar recibo por WhatsApp',
                          icono: Icono.share,
                          fondo: Colores.superficie,
                          grosorBorde: 1,
                          peso: Peso.semibold,
                          alTocar: () => context.push(Rutas.reciboDe(orden.id)),
                        ),
                        const SizedBox(height: 10),
                        BotonPrimario(
                          texto: liberar,
                          alTocar: () => context.go(Rutas.mesas),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Resumen extends StatelessWidget {
  const _Resumen({
    required this.total,
    required this.metodo,
    required this.recibido,
    required this.cambio,
  });

  final int total;
  final String metodo;
  final int recibido;
  final int cambio;

  @override
  Widget build(BuildContext context) {
    final etiqueta = Tipo.poppins(14, color: Colores.texto2);

    Widget fila(String texto, String valor, TextStyle estilo) => Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(texto, style: etiqueta),
        Text(valor, style: estilo),
      ],
    );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          fila('Total', cop(total), Tipo.poppins(14, peso: Peso.semibold)),
          const SizedBox(height: 10),
          fila(
            'Método',
            metodo,
            Tipo.poppins(14, peso: Peso.semibold, color: Colores.pagado),
          ),
          const SizedBox(height: 10),
          fila('Recibido', cop(recibido), Tipo.poppins(14)),
          const SizedBox(height: 10),
          const Divider(height: 1, thickness: 1, color: Colores.borde),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Cambio', style: Tipo.poppins(15, peso: Peso.medium)),
              Text(cop(cambio), style: Tipo.bebas(30, color: Colores.pagado)),
            ],
          ),
        ],
      ),
    );
  }
}

extension NombreMetodo on MetodoPago {
  String get nombre => switch (this) {
    MetodoPago.efectivo => 'Efectivo',
    MetodoPago.nequi => 'Nequi',
    MetodoPago.qr => 'QR',
  };
}
