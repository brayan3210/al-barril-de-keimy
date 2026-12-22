import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../core/formato/dinero.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/icono.dart';
import '../../datos/modelos.dart';
import '../../datos/muestra.dart';

/// Billetes que se proponen como «recibido»: el total redondeado a la
/// decena de mil y a los cincuenta mil siguientes ($82.000 → $90.000 y
/// $100.000, como en el Figma).
List<int> sugerenciasEfectivo(int total) {
  int arriba(int paso) => ((total + paso - 1) ~/ paso) * paso;
  return {arriba(10000), arriba(50000)}.where((v) => v > total).toList()
    ..sort();
}

/// 06 · Cobrar mesa — efectivo.
///
/// Nequi y QR abren 07; «Confirmar pago» va a 08. Dividir la cuenta y el
/// pago mixto se calculan en la fase 3 (cobro).
class PaginaCobrar extends StatefulWidget {
  const PaginaCobrar({super.key});

  @override
  State<PaginaCobrar> createState() => _PaginaCobrarState();
}

class _PaginaCobrarState extends State<PaginaCobrar> {
  final _orden = Muestra.ordenMesa3;
  var _personas = 1;
  late final _recibido = TextEditingController(
    text: miles(Muestra.recibidoEfectivo),
  );

  @override
  void initState() {
    super.initState();
    _recibido.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _recibido.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = _orden.total;
    final productos = _orden.lineas.fold(0, (s, l) => s + l.cantidad);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                children: [
                  EncabezadoConAtras(
                    titulo: 'COBRAR MESA ${_orden.mesa}',
                    subtitulo: 'Orden ${_orden.codigo} · $productos productos',
                    siNoHayAnterior: Rutas.revisarOrden,
                  ),
                  const SizedBox(height: 12),
                  _TarjetaTotal(
                    total: total,
                    personas: _personas,
                    alCambiar: (n) => setState(() => _personas = n),
                  ),
                  const SizedBox(height: 15),
                  Text('MÉTODO DE PAGO', style: _estiloRotulo),
                  const SizedBox(height: 7),
                  Row(
                    children: [
                      for (final (i, m) in MedioPago.values.indexed) ...[
                        if (i > 0) const SizedBox(width: 13),
                        Expanded(
                          child: _TarjetaMedio(
                            medio: m,
                            seleccionado: m == MedioPago.efectivo,
                            alTocar: m == MedioPago.efectivo
                                ? null
                                : () => context.push(Rutas.transferencia),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 16),
                  _EfectivoRecibido(total: total, controlador: _recibido),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const IconoSvg(
                        Icono.info,
                        tamano: 16,
                        color: Colores.texto2,
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 320,
                        child: Text(
                          '¿Paga una parte en efectivo y otra por Nequi? '
                          'Usa “Pago mixto”.',
                          style: Tipo.poppins(12, color: Colores.texto2),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
              child: BotonPrimario(
                texto: 'Confirmar pago · ${cop(total)}',
                icono: Icono.check,
                separacion: 10,
                color: Colores.pagado,
                alTocar: () => context.go(Rutas.pagoRegistrado),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final _estiloRotulo = Tipo.poppins(
  11,
  peso: Peso.semibold,
  color: Colores.texto2,
  tracking: 0.08,
);

class _TarjetaTotal extends StatelessWidget {
  const _TarjetaTotal({
    required this.total,
    required this.personas,
    required this.alCambiar,
  });

  final int total;
  final int personas;
  final ValueChanged<int> alCambiar;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colores.dorado35),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('TOTAL A COBRAR', style: _estiloRotulo),
          const SizedBox(height: 4),
          Text(
            cop(total),
            style: Tipo.bebas(56, color: Colores.dorado, alto: 58),
          ),
          const SizedBox(height: 4),
          SizedBox(
            height: 36,
            child: Row(
              children: [
                const IconoSvg(Icono.users, tamano: 16, color: Colores.texto2),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Dividir cuenta',
                    style: Tipo.poppins(13, color: Colores.texto2),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colores.superficie2,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      for (var n = 1; n <= 4; n++) ...[
                        if (n > 1) const SizedBox(width: 4),
                        SizedBox(
                          width: 34,
                          height: 28,
                          child: Pulsable(
                            alTocar: () => alCambiar(n),
                            color: n == personas
                                ? Colores.fuego
                                : Colors.transparent,
                            radio: 8,
                            seleccionado: n == personas,
                            etiqueta: 'Dividir entre $n',
                            child: Center(
                              child: Text(
                                '$n',
                                style: Tipo.poppins(
                                  13,
                                  peso: Peso.semibold,
                                  color: n == personas
                                      ? Colores.tinta
                                      : Colores.texto2,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TarjetaMedio extends StatelessWidget {
  const _TarjetaMedio({
    required this.medio,
    required this.seleccionado,
    required this.alTocar,
  });

  final MedioPago medio;
  final bool seleccionado;
  final VoidCallback? alTocar;

  @override
  Widget build(BuildContext context) {
    final (icono, color, fondoIcono) = switch (medio) {
      MedioPago.efectivo => (Icono.cash, Colores.pagado, Colores.pagado18),
      MedioPago.nequi => (Icono.phone, Colores.nequi, Colores.nequi18),
      MedioPago.qr => (Icono.qr, Colores.fuego, Colores.fuego18),
    };
    final grosor = seleccionado ? 2.0 : 1.0;
    return SizedBox(
      height: 104,
      child: Pulsable(
        alTocar: alTocar,
        color: seleccionado ? Colores.pagado14 : Colores.superficie,
        radio: 18,
        seleccionado: seleccionado,
        borde: BorderSide(
          color: seleccionado ? Colores.pagado : Colores.borde,
          width: grosor,
        ),
        child: Padding(
          // Como en el diseño, el borde ocupa espacio y el texto puede
          // llegar hasta el margen de abajo.
          padding: EdgeInsets.fromLTRB(12 + grosor, 14 + grosor, 12, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: fondoIcono,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconoSvg(icono, tamano: 22, color: color),
              ),
              const SizedBox(height: 8),
              Text(medio.nombre, style: Tipo.poppins(14, peso: Peso.semibold)),
              Text(
                medio.detalle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Tipo.poppins(10, color: Colores.texto2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EfectivoRecibido extends StatelessWidget {
  const _EfectivoRecibido({required this.total, required this.controlador});

  final int total;
  final TextEditingController controlador;

  @override
  Widget build(BuildContext context) {
    final recibido = leerPesos(controlador.text);
    // Qué mostrar si el cliente entrega menos que el total no está en el
    // diseño (docs/01, preguntas abiertas); por ahora el cambio queda en $0.
    final cambio = recibido > total ? recibido - total : 0;
    final opciones = [
      (texto: 'Exacto', valor: total),
      for (final v in sugerenciasEfectivo(total)) (texto: cop(v), valor: v),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Recibido del cliente',
            style: Tipo.poppins(13, color: Colores.texto2),
          ),
          const SizedBox(height: 12),
          Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colores.superficie2,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colores.fuego, width: 1.5),
            ),
            child: Row(
              children: [
                Text(r'$', style: Tipo.bebas(30)),
                Expanded(
                  child: TextField(
                    controller: controlador,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FormatoMiles()],
                    style: Tipo.bebas(30),
                    cursorColor: Colores.fuego,
                    decoration: const InputDecoration.collapsed(hintText: null),
                  ),
                ),
                Text('COP', style: Tipo.poppins(12, color: Colores.texto2)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (final (i, o) in opciones.indexed) ...[
                if (i > 0) const SizedBox(width: 8),
                _ChipBillete(
                  texto: o.texto,
                  activo: recibido == o.valor,
                  alTocar: () => controlador.text = miles(o.valor),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, thickness: 1, color: Colores.borde),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Cambio a devolver',
                  style: Tipo.poppins(15, peso: Peso.medium),
                ),
              ),
              Text(cop(cambio), style: Tipo.bebas(36, color: Colores.pagado)),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChipBillete extends StatelessWidget {
  const _ChipBillete({
    required this.texto,
    required this.activo,
    required this.alTocar,
  });

  final String texto;
  final bool activo;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Pulsable(
        alTocar: alTocar,
        color: activo ? Colores.fuego16 : Colores.superficie2,
        radio: 12,
        seleccionado: activo,
        borde: activo ? const BorderSide(color: Colores.fuego) : null,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: activo ? 15 : 14),
          child: Center(
            widthFactor: 1,
            child: Text(
              texto,
              style: Tipo.poppins(
                13,
                peso: Peso.semibold,
                color: activo ? Colores.fuego : Colores.texto,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
