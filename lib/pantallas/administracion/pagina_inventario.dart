import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/marco.dart';
import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/hoja_inferior.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/nav_inferior.dart';
import '../../datos/base/base_datos.dart';
import '../../datos/repos/repo_inventario.dart';

/// Cantidad como en el Figma: `30 und`, `3,5 kg`.
String cantidadExistencia(double valor, String unidad) {
  final numero = valor == valor.roundToDouble()
      ? valor.toStringAsFixed(0)
      : valor.toString().replaceAll('.', ',');
  return '$numero $unidad';
}

Color _colorNivel(Nivel n) => switch (n) {
  Nivel.bien => Colores.pagado,
  Nivel.cerca => Colores.dorado,
  Nivel.bajo => Colores.alerta,
};

enum _Filtro { todo, bebidas, insumos, bajo }

/// 10 · Inventario.
///
/// Se descuenta solo con cada venta (por receta, al enviar a cocina). La
/// barra compara lo que hay con cuatro veces el mínimo: roja en el mínimo
/// o por debajo, amarilla hasta 1,5 veces el mínimo. Tocar un insumo abre
/// el conteo físico y el mínimo. Los insumos sin mínimo ni existencias
/// (aún sin controlar) quedan al final, ocultos.
class PaginaInventario extends StatefulWidget {
  const PaginaInventario({super.key});

  @override
  State<PaginaInventario> createState() => _PaginaInventarioState();
}

class _PaginaInventarioState extends State<PaginaInventario> {
  var _filtro = _Filtro.todo;
  var _buscando = false;
  var _todos = false;
  final _busqueda = TextEditingController();
  late final _existencias = context.servicios.inventario.verExistencias();

  @override
  void initState() {
    super.initState();
    _busqueda.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _busqueda.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Existencia>>(
      stream: _existencias,
      builder: (context, foto) => _pantalla(foto.data ?? const []),
    );
  }

  Widget _pantalla(List<Existencia> todas) {
    final controladas = todas.where((e) => e.controlado).toList();
    final sinControlar = todas.length - controladas.length;
    final bajas = controladas.where((e) => e.nivel == Nivel.bajo).toList();
    final texto = _busqueda.text.trim().toLowerCase();
    final visibles = [
      for (final e in _todos ? todas : controladas)
        if (switch (_filtro) {
              _Filtro.todo => true,
              _Filtro.bebidas => e.insumo.tipo == TipoInsumo.bebida,
              _Filtro.insumos => e.insumo.tipo == TipoInsumo.insumo,
              _Filtro.bajo => e.controlado && e.nivel == Nivel.bajo,
            } &&
            (texto.isEmpty || e.insumo.nombre.toLowerCase().contains(texto)))
          e,
    ];

    Widget chip(_Filtro f, String texto, {bool alerta = false}) => _ChipFiltro(
      texto: texto,
      activo: _filtro == f,
      alerta: alerta,
      alTocar: () => setState(() => _filtro = f),
    );

    return MarcoConNav(
      pestana: Pestana.inventario,
      margenFlotante: 16,
      flotante: _BotonEntrada(
        alTocar: () => context.push(Rutas.entradaMercancia),
      ),
      cuerpo: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 84),
        children: [
          Encabezado(
            contexto: 'Se descuenta solo con cada venta',
            titulo: 'INVENTARIO',
            derecha: [
              BotonIcono(
                icono: _buscando ? Icono.x : Icono.search,
                etiqueta: _buscando ? 'Cerrar búsqueda' : 'Buscar insumo',
                alTocar: () => setState(() {
                  _buscando = !_buscando;
                  if (!_buscando) _busqueda.clear();
                }),
              ),
            ],
          ),
          if (_buscando) ...[
            const SizedBox(height: 8),
            CampoTexto(
              etiqueta: 'Buscar insumo',
              icono: Icono.search,
              controlador: _busqueda,
              fondo: Colores.superficie,
              accion: TextInputAction.search,
            ),
          ],
          const SizedBox(height: 6),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            child: Row(
              children: [
                chip(_Filtro.todo, 'Todo'),
                const SizedBox(width: 8),
                chip(_Filtro.bebidas, 'Bebidas'),
                const SizedBox(width: 8),
                chip(_Filtro.insumos, 'Insumos'),
                const SizedBox(width: 8),
                chip(
                  _Filtro.bajo,
                  'Bajo stock · ${bajas.length}',
                  alerta: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (bajas.isNotEmpty) ...[
            _Alerta(bajas: bajas),
            const SizedBox(height: 7),
          ],
          for (final (i, e) in visibles.indexed) ...[
            if (i > 0) const SizedBox(height: 8),
            _FilaExistencia(
              existencia: e,
              alTocar: () => editarInsumo(context, e.insumo),
            ),
          ],
          const SizedBox(height: 12),
          if (sinControlar > 0)
            Center(
              child: TextButton(
                onPressed: () => setState(() => _todos = !_todos),
                child: Text(
                  _todos
                      ? 'Ocultar los que no se controlan'
                      : 'Ver $sinControlar sin controlar',
                  style: Tipo.poppins(
                    13,
                    peso: Peso.semibold,
                    color: Colores.fuego,
                  ),
                ),
              ),
            ),
          BotonContorno(
            texto: 'Agregar insumo',
            icono: Icono.plus,
            alto: 48,
            radio: 14,
            color: Colores.fuego,
            tamanoTexto: 13,
            peso: Peso.semibold,
            tamanoIcono: 18,
            separacion: 8,
            alTocar: () => crearInsumo(context),
          ),
        ],
      ),
    );
  }
}

/// Hoja de un insumo: lo que hay (conteo físico, queda como ajuste) y el
/// mínimo (sin diseño propio en el Figma).
Future<void> editarInsumo(BuildContext context, Insumo i) {
  return mostrarHoja<void>(context, (_) => _HojaInsumo(insumo: i));
}

class _HojaInsumo extends StatefulWidget {
  const _HojaInsumo({required this.insumo});

  final Insumo insumo;

  @override
  State<_HojaInsumo> createState() => _HojaInsumoState();
}

class _HojaInsumoState extends State<_HojaInsumo> {
  late final _hay = TextEditingController(text: _num(widget.insumo.stock));
  late final _minimo = TextEditingController(text: _num(widget.insumo.minimo));

  static String _num(double v) => cantidadExistencia(v, '').trim();

  @override
  void dispose() {
    _hay.dispose();
    _minimo.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    final inv = context.servicios.inventario;
    final nav = Navigator.of(context);
    final hay = leerCantidad(_hay.text);
    final minimo = leerCantidad(_minimo.text);
    if (hay != null) await inv.ajustarA(widget.insumo.id, hay);
    if (minimo != null) await inv.ponerMinimo(widget.insumo.id, minimo);
    nav.pop();
  }

  @override
  Widget build(BuildContext context) {
    final u = widget.insumo.unidad;
    final formato = [FilteringTextInputFormatter.allow(RegExp(r'[0-9,.\-]'))];
    return CuerpoHoja(
      titulo: widget.insumo.nombre.toUpperCase(),
      hijos: [
        CampoTexto(
          etiqueta: 'Hay ahora ($u) · conteo físico',
          icono: Icono.package,
          controlador: _hay,
          teclado: const TextInputType.numberWithOptions(decimal: true),
          formatos: formato,
        ),
        CampoTexto(
          etiqueta: 'Mínimo ($u) · avisa al llegar aquí',
          icono: Icono.alert,
          controlador: _minimo,
          teclado: const TextInputType.numberWithOptions(decimal: true),
          formatos: formato,
          accion: TextInputAction.done,
        ),
        Text(
          'Si lo contado no coincide, el stock queda en lo contado y el '
          'cambio se guarda como ajuste.',
          style: Tipo.poppins(12, color: Colores.texto2),
        ),
        BotonPrimario(texto: 'Guardar', alTocar: _guardar),
      ],
    );
  }
}

/// `3,5` → 3.5; vacío o inválido → `null`.
double? leerCantidad(String texto) =>
    double.tryParse(texto.trim().replaceAll(',', '.'));

/// Hoja para crear un insumo nuevo.
Future<void> crearInsumo(BuildContext context) {
  return mostrarHoja<void>(context, (_) => const _HojaNuevoInsumo());
}

class _HojaNuevoInsumo extends StatefulWidget {
  const _HojaNuevoInsumo();

  @override
  State<_HojaNuevoInsumo> createState() => _HojaNuevoInsumoState();
}

class _HojaNuevoInsumoState extends State<_HojaNuevoInsumo> {
  final _nombre = TextEditingController();
  final _minimo = TextEditingController();
  var _tipo = TipoInsumo.insumo;
  var _unidad = 'und';

  @override
  void dispose() {
    _nombre.dispose();
    _minimo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CuerpoHoja(
      titulo: 'NUEVO INSUMO',
      hijos: [
        CampoTexto(
          etiqueta: 'Nombre',
          icono: Icono.package,
          controlador: _nombre,
          mayusculas: TextCapitalization.sentences,
        ),
        Segmentado<TipoInsumo>(
          opciones: TipoInsumo.values,
          valor: _tipo,
          etiqueta: (t) => t == TipoInsumo.bebida ? 'Bebida' : 'Insumo',
          alCambiar: (t) => setState(() => _tipo = t),
        ),
        Segmentado<String>(
          opciones: const ['und', 'kg'],
          valor: _unidad,
          etiqueta: (u) => u == 'und' ? 'Unidades' : 'Kilos',
          alCambiar: (u) => setState(() => _unidad = u),
        ),
        CampoTexto(
          etiqueta: 'Mínimo (opcional)',
          icono: Icono.alert,
          controlador: _minimo,
          teclado: const TextInputType.numberWithOptions(decimal: true),
          accion: TextInputAction.done,
        ),
        BotonPrimario(
          texto: 'Agregar insumo',
          alTocar: () async {
            if (_nombre.text.trim().isEmpty) return;
            final nav = Navigator.of(context);
            await context.servicios.inventario.crearInsumo(
              nombre: _nombre.text,
              tipo: _tipo,
              unidad: _unidad,
              minimo: leerCantidad(_minimo.text) ?? 0,
            );
            nav.pop();
          },
        ),
      ],
    );
  }
}

class _ChipFiltro extends StatelessWidget {
  const _ChipFiltro({
    required this.texto,
    required this.alTocar,
    this.activo = false,
    this.alerta = false,
  });

  final String texto;
  final VoidCallback alTocar;
  final bool activo;
  final bool alerta;

  @override
  Widget build(BuildContext context) {
    final (fondo, tinta) = activo
        ? (Colores.fuego, Colores.tinta)
        : alerta
        ? (Colores.alerta14, Colores.alerta)
        : (Colores.superficie, Colores.texto2);
    return SizedBox(
      height: 36,
      child: Pulsable(
        alTocar: alTocar,
        color: fondo,
        radio: 20,
        seleccionado: activo,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Center(
            widthFactor: 1,
            child: Text(
              texto,
              style: Tipo.poppins(13, peso: Peso.semibold, color: tinta),
            ),
          ),
        ),
      ),
    );
  }
}

class _Alerta extends StatelessWidget {
  const _Alerta({required this.bajas});

  final List<Existencia> bajas;

  @override
  Widget build(BuildContext context) {
    // Los insumos van en minúscula y las marcas como se escriben.
    final nombres = [
      for (final e in bajas)
        e.insumo.tipo == TipoInsumo.insumo
            ? e.insumo.nombre.toLowerCase()
            : e.insumo.nombre,
    ].join(', ');
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colores.alerta10,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colores.alerta40),
      ),
      child: Row(
        children: [
          const IconoSvg(Icono.alert, tamano: 20, color: Colores.alerta),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  bajas.length == 1
                      ? '1 producto por agotarse'
                      : '${bajas.length} productos por agotarse',
                  style: Tipo.poppins(
                    14,
                    peso: Peso.semibold,
                    color: Colores.alerta,
                  ),
                ),
                Text(
                  nombres,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Tipo.poppins(12, color: Colores.texto2),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilaExistencia extends StatelessWidget {
  const _FilaExistencia({required this.existencia, required this.alTocar});

  final Existencia existencia;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final e = existencia;
    final i = e.insumo;
    final color = e.controlado ? _colorNivel(e.nivel) : Colores.texto3;
    return Pulsable(
      alTocar: alTocar,
      color: Colores.superficie,
      radio: 14,
      etiqueta:
          '${i.nombre}, ${cantidadExistencia(i.stock, i.unidad)}, mínimo '
          '${cantidadExistencia(i.minimo, i.unidad)}',
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          i.nombre,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Tipo.poppins(14, peso: Peso.semibold),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        i.tipo == TipoInsumo.bebida ? 'Bebida' : 'Insumo',
                        style: Tipo.poppins(10, color: Colores.texto3),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ExcludeSemantics(
                    child: Container(
                      height: 6,
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color: Colores.superficie2,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: FractionallySizedBox(
                        widthFactor: e.llenado,
                        heightFactor: 1,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: color,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 96,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    cantidadExistencia(i.stock, i.unidad),
                    style: Tipo.bebas(24, color: color),
                  ),
                  Text(
                    'mín. ${cantidadExistencia(i.minimo, i.unidad)}',
                    style: Tipo.poppins(10, color: Colores.texto3),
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

class _BotonEntrada extends StatelessWidget {
  const _BotonEntrada({required this.alTocar});

  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Colores.sombraFuego35,
            offset: Offset(0, 6),
            // Desenfoque 20 del Figma (CSS) = sigma 10 en Flutter.
            blurRadius: 16.5,
          ),
        ],
      ),
      child: SizedBox(
        height: 52,
        child: Pulsable(
          alTocar: alTocar,
          color: Colores.fuego,
          radio: 18,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const IconoSvg(Icono.plus, tamano: 20, color: Colores.tinta),
                const SizedBox(width: 8),
                Text(
                  'Entrada de mercancía',
                  style: Tipo.poppins(
                    15,
                    peso: Peso.bold,
                    color: Colores.tinta,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
