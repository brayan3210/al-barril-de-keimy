import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../app/sesion.dart';
import '../../core/formato/dinero.dart';
import '../../core/formato/tiempo.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/hoja_inferior.dart';
import '../../core/widgets/icono.dart';
import '../../datos/repos/repo_ordenes.dart';
import '../../datos/repos/repo_turnos.dart';

/// 16 · Cierre de caja (conteo).
///
/// Esperado = base + lo cobrado en efectivo. Se cuentan billetes y monedas
/// y la diferencia se recalcula. Las diferencias no se borran: se cierra
/// con una nota o queda «Sin justificar». No deja cerrar con cuentas
/// abiertas ni sin la base del turno (se registra una sola vez).
class PaginaCierreCaja extends StatefulWidget {
  const PaginaCierreCaja({super.key, this.conteo, this.monedas = 0});

  /// Conteo con que arranca (las pruebas usan el del Figma).
  final Map<int, int>? conteo;
  final int monedas;

  @override
  State<PaginaCierreCaja> createState() => _PaginaCierreCajaState();
}

class _PaginaCierreCajaState extends State<PaginaCierreCaja> {
  late final _cantidades = [
    for (final b in RepoTurnos.billetes) widget.conteo?[b] ?? 0,
  ];
  late final _monedas = TextEditingController(text: cop(widget.monedas));
  var _nota = '';
  var _cerrando = false;
  late final _caja = context.servicios.turnos.verCaja();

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

  Future<void> _registrarBase(Caja c) async {
    final valor = await mostrarHoja<int>(context, (_) => const _HojaBase());
    if (valor == null || !mounted) return;
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await context.servicios.turnos.registrarBase(c.turno.id, valor);
    } on OperacionInvalida catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.mensaje)));
    }
  }

  Future<void> _escribirNota() async {
    final nota = await mostrarHoja<String>(
      context,
      (_) => _HojaNota(inicial: _nota),
    );
    if (nota != null) setState(() => _nota = nota);
  }

  Future<void> _cerrar() async {
    final s = context.servicios;
    final sesion = AlcanceSesion.de(context);
    final mensajes = ScaffoldMessenger.of(context);
    final ir = GoRouter.of(context);
    setState(() => _cerrando = true);
    try {
      final t = await s.turnos.cerrar(
        conteo: {
          for (final (i, b) in RepoTurnos.billetes.indexed) b: _cantidades[i],
        },
        monedas: leerPesos(_monedas.text),
        nota: _nota,
        usuarioId: sesion.usuarioId,
      );
      ir.go(Rutas.cierreDe(t.id));
    } on OperacionInvalida catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.mensaje)));
    } finally {
      if (mounted) setState(() => _cerrando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Caja?>(
      stream: _caja,
      builder: (context, foto) {
        if (!foto.hasData && foto.connectionState != ConnectionState.done) {
          return const Scaffold();
        }
        final c = foto.data;
        if (c == null) return const _SinTurno();
        return _pantalla(c);
      },
    );
  }

  Widget _pantalla(Caja c) {
    const billetes = RepoTurnos.billetes;
    final monedas = leerPesos(_monedas.text);
    var contado = monedas;
    for (final (i, b) in billetes.indexed) {
      contado += b * _cantidades[i];
    }
    final ahora = context.servicios.reloj.ahora();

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
                        'Turno ${diaCorto(c.turno.apertura)} · '
                        '${horaCorta(c.turno.apertura)} – ${horaCorta(ahora)}',
                    siNoHayAnterior: Rutas.ventas,
                  ),
                  const SizedBox(height: 12),
                  _Resumen(
                    ventas: c.ventas,
                    base: c.turno.base,
                    efectivo: c.efectivo,
                    esperado: c.esperado,
                    alRegistrarBase: () => _registrarBase(c),
                  ),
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
                            nombre: cop(b),
                            control: Contador.billetes(
                              valor: _cantidades[i],
                              alCambiar: (n) =>
                                  setState(() => _cantidades[i] = n),
                            ),
                            subtotal: b * _cantidades[i],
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
                  _Diferencia(
                    contado: contado,
                    esperado: c.esperado,
                    nota: _nota,
                    alNota: _escribirNota,
                  ),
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
                alTocar: _cerrando ? null : _cerrar,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// No hay turno abierto (el turno nace con la primera orden).
class _SinTurno extends StatelessWidget {
  const _SinTurno();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const EncabezadoConAtras(
                titulo: 'CERRAR CAJA',
                subtitulo: 'No hay turno abierto',
                siNoHayAnterior: Rutas.ventas,
              ),
              const SizedBox(height: 16),
              Text(
                'El turno se abre solo con la primera orden.',
                style: Tipo.poppins(13, color: Colores.texto2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Base de caja del turno (se registra una sola vez).
class _HojaBase extends StatefulWidget {
  const _HojaBase();

  @override
  State<_HojaBase> createState() => _HojaBaseState();
}

class _HojaBaseState extends State<_HojaBase> {
  final _valor = TextEditingController();

  @override
  void dispose() {
    _valor.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CuerpoHoja(
      titulo: 'BASE DE CAJA',
      hijos: [
        Text(
          'El efectivo con que arrancó la caja del turno. Se registra una '
          'sola vez.',
          style: Tipo.poppins(13, color: Colores.texto2),
        ),
        CampoTexto(
          etiqueta: 'Base inicial',
          icono: Icono.cash,
          controlador: _valor,
          teclado: TextInputType.number,
          formatos: [FormatoMiles(signo: true)],
          accion: TextInputAction.done,
        ),
        BotonPrimario(
          texto: 'Registrar base',
          alTocar: () => Navigator.of(context).pop(leerPesos(_valor.text)),
        ),
      ],
    );
  }
}

/// Nota que justifica la diferencia (sale en el ticket de cierre).
class _HojaNota extends StatefulWidget {
  const _HojaNota({required this.inicial});

  final String inicial;

  @override
  State<_HojaNota> createState() => _HojaNotaState();
}

class _HojaNotaState extends State<_HojaNota> {
  late final _nota = TextEditingController(text: widget.inicial);

  @override
  void dispose() {
    _nota.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CuerpoHoja(
      titulo: 'NOTA DEL CIERRE',
      hijos: [
        CampoTexto(
          etiqueta: '¿Por qué no cuadra?',
          icono: Icono.msg,
          controlador: _nota,
          lineas: 3,
          teclado: TextInputType.multiline,
          accion: TextInputAction.newline,
          ayuda: 'Ej.: se pagó un domicilio de la caja',
        ),
        BotonPrimario(
          texto: 'Guardar nota',
          alTocar: () => Navigator.of(context).pop(_nota.text.trim()),
        ),
      ],
    );
  }
}

class _Resumen extends StatelessWidget {
  const _Resumen({
    required this.ventas,
    required this.base,
    required this.efectivo,
    required this.esperado,
    required this.alRegistrarBase,
  });

  final int ventas;
  final int? base;
  final int efectivo;
  final int esperado;
  final VoidCallback alRegistrarBase;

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
          fila('Ventas del turno', ventas),
          const SizedBox(height: 8),
          if (base != null)
            fila('Base inicial', base!)
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Base inicial',
                  style: Tipo.poppins(13, color: Colores.texto2),
                ),
                SizedBox(
                  height: 32,
                  child: Pulsable(
                    alTocar: alRegistrarBase,
                    color: Colores.dorado14,
                    radio: 10,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Center(
                        widthFactor: 1,
                        child: Text(
                          'Registrar',
                          style: Tipo.poppins(
                            12,
                            peso: Peso.semibold,
                            color: Colores.dorado,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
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
  const _Diferencia({
    required this.contado,
    required this.esperado,
    required this.nota,
    required this.alNota,
  });

  final int contado;
  final int esperado;
  final String nota;
  final VoidCallback alNota;

  @override
  Widget build(BuildContext context) {
    final diferencia = contado - esperado;
    // El Figma solo dibuja el faltante; «Sobran» sigue la misma forma. Con
    // la nota escrita se muestra la nota.
    final aviso = nota.isNotEmpty
        ? 'Nota: $nota'
        : switch (diferencia) {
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
                  Semantics(
                    button: true,
                    label: '$aviso. Escribir nota',
                    excludeSemantics: true,
                    child: GestureDetector(
                      onTap: alNota,
                      behavior: HitTestBehavior.opaque,
                      child: Row(
                        children: [
                          IconoSvg(
                            nota.isNotEmpty ? Icono.msg : Icono.alert,
                            tamano: 13,
                            color: Colores.dorado,
                          ),
                          const SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              aviso,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Tipo.poppins(11, color: Colores.dorado),
                            ),
                          ),
                        ],
                      ),
                    ),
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
