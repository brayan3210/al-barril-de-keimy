import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../app/sesion.dart';
import '../../core/formato/dinero.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/icono.dart';
import '../../datos/modelos.dart';
import '../../datos/repos/repo_ordenes.dart';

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
/// Nequi y QR abren 07. Al abrir, la mesa pasa a «Por cobrar». La cuenta se
/// cierra solo cuando los pagos suman el total: si el cliente entrega menos
/// en efectivo, queda como abono y el resto se cobra con otro medio (pago
/// mixto). «Dividir cuenta» parte lo que falta en 2, 3 o 4 pagos.
class PaginaCobrar extends StatefulWidget {
  const PaginaCobrar({super.key, required this.ordenId});

  final int ordenId;

  @override
  State<PaginaCobrar> createState() => _PaginaCobrarState();
}

class _PaginaCobrarState extends State<PaginaCobrar> {
  late final _orden = context.servicios.ordenes.verOrden(widget.ordenId);
  var _partes = 1;
  var _partesPendientes = 1;
  final _recibido = TextEditingController();
  int? _montoAnterior;
  var _guardando = false;

  /// Mientras la pantalla misma pone el valor (al dibujarse) no hace falta
  /// volver a dibujar.
  var _ajustando = false;

  @override
  void initState() {
    super.initState();
    _recibido.addListener(() {
      if (!_ajustando) setState(() {});
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // El cliente pidió la cuenta.
    context.servicios.ordenes.marcarPorCobrar(widget.ordenId);
  }

  @override
  void dispose() {
    _recibido.dispose();
    super.dispose();
  }

  /// Lo que se cobra en este pago: lo que falta, o una parte si se divide.
  int _monto(Orden o) {
    if (_partesPendientes <= 1) return o.restante;
    final parte = (o.restante / _partesPendientes / 100).ceil() * 100;
    return parte > o.restante ? o.restante : parte;
  }

  Future<void> _confirmar(Orden o, int monto) async {
    final s = context.servicios;
    final sesion = AlcanceSesion.de(context);
    final mensajes = ScaffoldMessenger.of(context);
    final ir = GoRouter.of(context);
    final recibido = leerPesos(_recibido.text);
    final abono = recibido < monto ? recibido : monto;
    setState(() => _guardando = true);
    try {
      final pagada = await s.ordenes.registrarPago(
        o.id,
        metodo: MetodoPago.efectivo,
        monto: abono,
        recibido: recibido,
        usuarioId: sesion.usuarioId,
      );
      if (pagada) {
        ir.go(Rutas.pagoDe(o.id));
        return;
      }
      if (recibido >= monto && _partesPendientes > 1) _partesPendientes--;
      _montoAnterior = null;
      mensajes.showSnackBar(
        SnackBar(
          content: Text(
            'Abono de ${cop(abono)} registrado · falta '
            '${cop(o.restante - abono)}',
          ),
        ),
      );
    } on OperacionInvalida catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.mensaje)));
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Orden?>(
      stream: _orden,
      builder: (context, foto) {
        final o = foto.data;
        if (o == null) return const Scaffold();
        if (o.estado != EstadoOrden.abierta) {
          // Ya se cobró (o se anuló): no hay nada que cobrar aquí.
          return const Scaffold();
        }
        return _pantalla(o);
      },
    );
  }

  Widget _pantalla(Orden o) {
    final monto = _monto(o);
    // Lo recibido arranca en «Exacto» y vuelve a arrancar si cambia lo que
    // se cobra (otra parte, un abono).
    if (_montoAnterior != monto) {
      _montoAnterior = monto;
      _ajustando = true;
      _recibido.text = cop(monto);
      _ajustando = false;
    }
    final productos = o.lineas.fold(0, (s, l) => s + l.cantidad);
    final recibido = leerPesos(_recibido.text);
    final String? detalle;
    if (_partes > 1) {
      final parte = _partes - _partesPendientes + 1;
      detalle = 'Parte $parte de $_partes · total ${cop(o.total)}';
    } else if (o.pagado > 0) {
      detalle = 'Ya pagado ${cop(o.pagado)} · total ${cop(o.total)}';
    } else {
      detalle = null;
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
                    titulo: 'COBRAR ${o.nombre.toUpperCase()}',
                    subtitulo: 'Orden ${o.codigo} · $productos productos',
                    siNoHayAnterior: Rutas.ordenDe(o.id),
                  ),
                  const SizedBox(height: 12),
                  _TarjetaTotal(
                    total: monto,
                    detalle: detalle,
                    personas: _partes,
                    alCambiar: (n) => setState(() {
                      _partes = n;
                      _partesPendientes = n;
                    }),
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
                                : () => context.push(
                                    Rutas.transferenciaDe(
                                      o.id,
                                      m == MedioPago.nequi
                                          ? MetodoPago.nequi
                                          : MetodoPago.qr,
                                      monto,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 16),
                  _EfectivoRecibido(total: monto, controlador: _recibido),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const IconoSvg(
                        Icono.info,
                        tamano: 16,
                        color: Colores.texto2,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '¿Paga una parte en efectivo y otra por Nequi? '
                          'Escribe lo que recibe y cobra el resto con Nequi o '
                          'QR.',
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
                texto: recibido >= monto
                    ? 'Confirmar pago · ${cop(monto)}'
                    : 'Registrar abono · ${cop(recibido)}',
                icono: Icono.check,
                separacion: 10,
                color: Colores.pagado,
                alTocar: recibido <= 0 || _guardando
                    ? null
                    : () => _confirmar(o, monto),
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
    this.detalle,
  });

  final int total;

  /// «Parte 1 de 2 · total $82.000» o «Ya pagado …» (no está en el Figma).
  final String? detalle;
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
          if (detalle != null)
            Text(detalle!, style: Tipo.poppins(12, color: Colores.texto2)),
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
                Expanded(
                  child: TextField(
                    controller: controlador,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FormatoMiles(signo: true)],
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
                  alTocar: () => controlador.text = cop(o.valor),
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
