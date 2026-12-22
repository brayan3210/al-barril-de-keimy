import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../core/formato/dinero.dart';
import '../../core/formato/tiempo.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/icono.dart';
import '../../datos/modelos.dart';
import '../../datos/muestra.dart';

/// 16 · Cierre de caja (conteo).
///
/// El conteo de billetes y monedas se puede cambiar y la diferencia se
/// recalcula. «Cerrar turno e imprimir cierre» abre 16b; cerrar el turno de
/// verdad llega en la fase 4.
class PaginaCierreCaja extends StatefulWidget {
  const PaginaCierreCaja({super.key});

  @override
  State<PaginaCierreCaja> createState() => _PaginaCierreCajaState();
}

class _PaginaCierreCajaState extends State<PaginaCierreCaja> {
  final _cantidades = [for (final b in Muestra.billetesContados) b.cantidad];
  late final _monedas = TextEditingController(
    text: cop(Muestra.monedasContadas),
  );

  @override
  void initState() {
    super.initState();
    _monedas.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _monedas.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const billetes = Muestra.billetesContados;
    final efectivo = Muestra.ventasPorMedio[MedioPago.efectivo]!;
    final esperado = Muestra.baseInicial + efectivo;
    final monedas = leerPesos(_monedas.text);
    var contado = monedas;
    for (final (i, b) in billetes.indexed) {
      contado += b.valor * _cantidades[i];
    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                children: [
                  EncabezadoConAtras(
                    titulo: 'CERRAR CAJA',
                    subtitulo:
                        'Turno ${Muestra.diaTurnoCorto} · '
                        '${horaCorta(Muestra.turnoAbierto)} – '
                        '${horaCorta(Muestra.cierreTurno)}',
                    siNoHayAnterior: Rutas.ventas,
                  ),
                  const SizedBox(height: 12),
                  _Resumen(efectivo: efectivo, esperado: esperado),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colores.superficie,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CONTEO DE EFECTIVO',
                          style: Tipo.poppins(
                            11,
                            peso: Peso.semibold,
                            color: Colores.texto2,
                            tracking: 0.08,
                          ),
                        ),
                        for (final (i, b) in billetes.indexed) ...[
                          const SizedBox(height: 8),
                          _FilaConteo(
                            nombre: cop(b.valor),
                            control: Contador.billetes(
                              valor: _cantidades[i],
                              alCambiar: (n) =>
                                  setState(() => _cantidades[i] = n),
                            ),
                            subtotal: b.valor * _cantidades[i],
                          ),
                        ],
                        const SizedBox(height: 8),
                        _FilaConteo(
                          nombre: 'Monedas y \$5.000',
                          control: _CampoMonedas(controlador: _monedas),
                          subtotal: monedas,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  _Diferencia(contado: contado, esperado: esperado),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
              child: BotonPrimario(
                texto: 'Cerrar turno e imprimir cierre',
                icono: Icono.lock,
                tamanoIcono: 20,
                tamanoTexto: 15,
                separacion: 10,
                color: Colores.dorado,
                alTocar: () => context.push(Rutas.imprimirCierre),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Resumen extends StatelessWidget {
  const _Resumen({required this.efectivo, required this.esperado});

  final int efectivo;
  final int esperado;

  @override
  Widget build(BuildContext context) {
    Widget fila(String texto, int valor) => Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(texto, style: Tipo.poppins(13, color: Colores.texto2)),
        Text(cop(valor), style: Tipo.poppins(13, peso: Peso.semibold)),
      ],
    );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          fila('Ventas del turno', Muestra.ventasTurno),
          const SizedBox(height: 8),
          fila('Base inicial', Muestra.baseInicial),
          const SizedBox(height: 8),
          fila('Ventas en efectivo', efectivo),
          const SizedBox(height: 8),
          const Divider(height: 1, thickness: 1, color: Colores.borde),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Efectivo esperado en caja',
                style: Tipo.poppins(13, peso: Peso.semibold),
              ),
              Text(
                cop(esperado),
                style: Tipo.poppins(
                  16,
                  peso: Peso.semibold,
                  color: Colores.dorado,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Una fila del conteo: el control queda centrado en el espacio libre, como
/// el `justify-between` del Figma.
class _FilaConteo extends StatelessWidget {
  const _FilaConteo({
    required this.nombre,
    required this.control,
    required this.subtotal,
  });

  final String nombre;
  final Widget control;
  final int subtotal;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: Row(
        children: [
          Text(nombre, style: Tipo.poppins(13, peso: Peso.medium)),
          const Spacer(),
          control,
          const Spacer(),
          SizedBox(
            width: 76,
            child: Text(
              cop(subtotal),
              textAlign: TextAlign.right,
              style: Tipo.poppins(13, peso: Peso.semibold),
            ),
          ),
        ],
      ),
    );
  }
}

class _CampoMonedas extends StatelessWidget {
  const _CampoMonedas({required this.controlador});

  final TextEditingController controlador;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colores.superficie2,
        borderRadius: BorderRadius.circular(10),
      ),
      child: IntrinsicWidth(
        child: Semantics(
          label: 'Monedas y billetes de \$5.000',
          child: TextField(
            controller: controlador,
            keyboardType: TextInputType.number,
            inputFormatters: [FormatoMiles(signo: true)],
            style: Tipo.poppins(13),
            cursorColor: Colores.fuego,
            decoration: const InputDecoration.collapsed(hintText: null),
          ),
        ),
      ),
    );
  }
}

class _Diferencia extends StatelessWidget {
  const _Diferencia({required this.contado, required this.esperado});

  final int contado;
  final int esperado;

  @override
  Widget build(BuildContext context) {
    final diferencia = contado - esperado;
    // El Figma solo dibuja el faltante; «Sobran» y el caso exacto están en
    // las preguntas abiertas (docs/01).
    final aviso = switch (diferencia) {
      < 0 => 'Faltan ${cop(-diferencia)} · agrega una nota',
      > 0 => 'Sobran ${cop(diferencia)} · agrega una nota',
      _ => null,
    };
    final signo = diferencia < 0 ? '−' : (diferencia > 0 ? '+' : '');

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colores.dorado12,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colores.dorado50),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Contado ${cop(contado)}',
                  style: Tipo.poppins(13, peso: Peso.semibold),
                ),
                if (aviso != null)
                  Row(
                    children: [
                      const IconoSvg(
                        Icono.alert,
                        tamano: 13,
                        color: Colores.dorado,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        aviso,
                        style: Tipo.poppins(11, color: Colores.dorado),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          Text(
            '$signo${cop(diferencia.abs())}',
            style: Tipo.bebas(30, color: Colores.dorado),
          ),
        ],
      ),
    );
  }
}
