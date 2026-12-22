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
import '../../core/widgets/hoja_inferior.dart';
import '../../core/widgets/icono.dart';
import '../../datos/base/base_datos.dart';
import '../../datos/repos/repo_inventario.dart';
import '../../datos/repos/repo_ordenes.dart';

/// 17 · Entrada de mercancía.
///
/// Se elige cada insumo recibido con su costo por unidad, se ajustan las
/// cantidades y el total se recalcula. «Guardar entrada» suma al inventario,
/// guarda el último costo y la foto de la factura, y vuelve a 10.
class PaginaEntradaMercancia extends StatefulWidget {
  const PaginaEntradaMercancia({
    super.key,
    this.proveedor = '',
    this.inicial = const [],
  });

  /// Lo que trae al abrir (las pruebas usan la factura del Figma).
  final String proveedor;
  final List<LineaEntrada> inicial;

  @override
  State<PaginaEntradaMercancia> createState() => _PaginaEntradaMercanciaState();
}

class _PaginaEntradaMercanciaState extends State<PaginaEntradaMercancia> {
  late final _proveedor = TextEditingController(text: widget.proveedor);
  late final _lineas = [...widget.inicial];
  String? _foto;
  var _guardando = false;

  @override
  void dispose() {
    _proveedor.dispose();
    super.dispose();
  }

  void _volver() =>
      context.canPop() ? context.pop() : context.go(Rutas.inventario);

  Future<void> _agregar() async {
    final linea = await mostrarHoja<LineaEntrada>(
      context,
      (_) => const _HojaAgregar(),
    );
    if (linea != null) setState(() => _lineas.add(linea));
  }

  Future<void> _cambiarCosto(int i) async {
    final l = _lineas[i];
    final costo = await mostrarHoja<int>(
      context,
      (_) => _HojaCosto(insumo: l.insumo, costo: l.costo),
    );
    if (costo == null) return;
    setState(() {
      _lineas[i] = LineaEntrada(
        insumo: l.insumo,
        cantidad: l.cantidad,
        costo: costo,
      );
    });
  }

  Future<void> _tomarFoto() async {
    final ruta = await context.servicios.fotos.tomar('facturas');
    if (ruta != null && mounted) setState(() => _foto = ruta);
  }

  Future<void> _guardar() async {
    final s = context.servicios;
    final sesion = AlcanceSesion.de(context);
    final mensajes = ScaffoldMessenger.of(context);
    setState(() => _guardando = true);
    try {
      await s.inventario.registrarEntrada(
        proveedor: _proveedor.text,
        lineas: [
          for (final l in _lineas)
            if (l.cantidad > 0) l,
        ],
        fotoRuta: _foto,
        usuarioId: sesion.usuarioId,
      );
      if (mounted) _volver();
    } on OperacionInvalida catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.mensaje)));
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = _lineas.fold(0, (s, l) => s + l.total);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                children: [
                  const EncabezadoConAtras(
                    titulo: 'ENTRADA DE MERCANCÍA',
                    subtitulo: 'Suma al inventario y guarda el costo',
                    siNoHayAnterior: Rutas.inventario,
                  ),
                  const SizedBox(height: 12),
                  CampoTexto(
                    etiqueta: 'Proveedor',
                    icono: Icono.truck,
                    controlador: _proveedor,
                    mayusculas: TextCapitalization.words,
                    accion: TextInputAction.done,
                    fondo: Colores.superficie,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'PRODUCTOS RECIBIDOS',
                    style: Tipo.poppins(
                      11,
                      peso: Peso.semibold,
                      color: Colores.texto2,
                      tracking: 0.08,
                    ),
                  ),
                  for (final (i, l) in _lineas.indexed) ...[
                    const SizedBox(height: 8),
                    _FilaProducto(
                      nombre: l.insumo.nombre,
                      detalle: 'Costo ${cop(l.costo)} · ${l.insumo.unidad}',
                      cantidad: l.cantidad.round(),
                      alCambiar: (n) => setState(() {
                        _lineas[i] = LineaEntrada(
                          insumo: l.insumo,
                          cantidad: n.toDouble(),
                          costo: l.costo,
                        );
                      }),
                      alTocar: () => _cambiarCosto(i),
                    ),
                  ],
                  const SizedBox(height: 8),
                  BotonContorno(
                    texto: 'Agregar producto',
                    icono: Icono.plus,
                    alTocar: _agregar,
                    alto: 48,
                    radio: 14,
                    color: Colores.fuego,
                    tamanoTexto: 13,
                    peso: Peso.semibold,
                    tamanoIcono: 18,
                    separacion: 8,
                  ),
                  const SizedBox(height: 12),
                  _Total(total: total),
                  const SizedBox(height: 10),
                  BotonContorno(
                    texto: _foto == null
                        ? 'Foto de la factura'
                        : 'Factura adjunta · tomar otra',
                    icono: _foto == null ? Icono.camera : Icono.check,
                    color: _foto == null ? Colores.texto : Colores.pagado,
                    alTocar: _tomarFoto,
                    alto: 48,
                    radio: 14,
                    tamanoTexto: 13,
                    tamanoIcono: 18,
                    separacion: 8,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
              child: BotonPrimario(
                texto: 'Guardar entrada',
                alTocar: _lineas.isEmpty || _guardando ? null : _guardar,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Elegir el insumo recibido y su costo por unidad.
class _HojaAgregar extends StatefulWidget {
  const _HojaAgregar();

  @override
  State<_HojaAgregar> createState() => _HojaAgregarState();
}

class _HojaAgregarState extends State<_HojaAgregar> {
  late final _insumos = context.servicios.inventario.insumos();
  Insumo? _elegido;
  final _costo = TextEditingController();

  @override
  void dispose() {
    _costo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final e = _elegido;
    return CuerpoHoja(
      titulo: e == null ? 'AGREGAR PRODUCTO' : e.nombre.toUpperCase(),
      hijos: [
        if (e == null)
          FutureBuilder<List<Insumo>>(
            future: _insumos,
            builder: (context, foto) => Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final i in foto.data ?? const <Insumo>[])
                  SizedBox(
                    height: 40,
                    child: Pulsable(
                      alTocar: () => setState(() {
                        _elegido = i;
                        _costo.text = i.costo > 0 ? cop(i.costo) : '';
                      }),
                      color: Colores.superficie2,
                      radio: 20,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Center(
                          widthFactor: 1,
                          child: Text(
                            i.nombre,
                            style: Tipo.poppins(13, peso: Peso.medium),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          )
        else ...[
          CampoTexto(
            etiqueta: 'Costo por ${e.unidad}',
            icono: Icono.cash,
            controlador: _costo,
            teclado: TextInputType.number,
            formatos: [FormatoMiles(signo: true)],
            accion: TextInputAction.done,
          ),
          BotonPrimario(
            texto: 'Agregar',
            alTocar: () => Navigator.of(context).pop(
              LineaEntrada(
                insumo: e,
                cantidad: 1,
                costo: leerPesos(_costo.text),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Cambiar el costo por unidad de un producto ya agregado.
class _HojaCosto extends StatefulWidget {
  const _HojaCosto({required this.insumo, required this.costo});

  final Insumo insumo;
  final int costo;

  @override
  State<_HojaCosto> createState() => _HojaCostoState();
}

class _HojaCostoState extends State<_HojaCosto> {
  late final _costo = TextEditingController(text: cop(widget.costo));

  @override
  void dispose() {
    _costo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CuerpoHoja(
      titulo: widget.insumo.nombre.toUpperCase(),
      hijos: [
        CampoTexto(
          etiqueta: 'Costo por ${widget.insumo.unidad}',
          icono: Icono.cash,
          controlador: _costo,
          teclado: TextInputType.number,
          formatos: [FormatoMiles(signo: true)],
          accion: TextInputAction.done,
        ),
        BotonPrimario(
          texto: 'Guardar costo',
          alTocar: () => Navigator.of(context).pop(leerPesos(_costo.text)),
        ),
      ],
    );
  }
}

class _FilaProducto extends StatelessWidget {
  const _FilaProducto({
    required this.nombre,
    required this.detalle,
    required this.cantidad,
    required this.alCambiar,
    required this.alTocar,
  });

  /// Tocar el producto cambia su costo.
  final VoidCallback alTocar;

  final String nombre;
  final String detalle;
  final int cantidad;
  final ValueChanged<int> alCambiar;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              button: true,
              label: '$nombre, $detalle. Cambiar costo',
              excludeSemantics: true,
              child: GestureDetector(
                onTap: alTocar,
                behavior: HitTestBehavior.opaque,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nombre,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Tipo.poppins(14, peso: Peso.semibold),
                    ),
                    Text(
                      detalle,
                      style: Tipo.poppins(11, color: Colores.texto2),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Semantics(
            label: nombre,
            child: Contador.billetes(
              valor: cantidad,
              alCambiar: alCambiar,
              signo: true,
            ),
          ),
        ],
      ),
    );
  }
}

class _Total extends StatelessWidget {
  const _Total({required this.total});

  final int total;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Total de la factura',
              style: Tipo.poppins(13, color: Colores.texto2),
            ),
          ),
          Text(cop(total), style: Tipo.bebas(28, color: Colores.dorado)),
        ],
      ),
    );
  }
}
