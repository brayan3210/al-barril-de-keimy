import 'package:material_ui/material_ui.dart';

import '../../app/marco.dart';
import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../core/formato/dinero.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/hoja_inferior.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/nav_inferior.dart';
import '../../datos/base/base_datos.dart';
import '../../datos/repos/repo_menu.dart';

/// 11 · Menú y precios.
///
/// Categorías con su cantidad, productos de la categoría elegida con su
/// precio (se edita tocándolo) y el interruptor de disponible: apagado sale
/// «Agotado · oculto en ventas» y no aparece al tomar el pedido. Agregar
/// productos y editar recetas llegan en la fase 5.
class PaginaMenu extends StatefulWidget {
  const PaginaMenu({super.key});

  @override
  State<PaginaMenu> createState() => _PaginaMenuState();
}

class _PaginaMenuState extends State<PaginaMenu> {
  int? _categoriaId;

  /// Producto cuya receta se ve abajo (por defecto, la más completa).
  int? _recetaId;
  late final _categorias = context.servicios.menu.verCategorias();
  late final _productos = context.servicios.menu.verProductos();
  late final _recetas = context.servicios.menu.verRecetas();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Categoria>>(
      stream: _categorias,
      builder: (context, cats) => StreamBuilder<List<Producto>>(
        stream: _productos,
        builder: (context, prods) =>
            StreamBuilder<Map<int, List<IngredienteReceta>>>(
              stream: _recetas,
              builder: (context, recs) => _pantalla(
                cats.data ?? const [],
                prods.data ?? const [],
                recs.data ?? const {},
              ),
            ),
      ),
    );
  }

  Widget _pantalla(
    List<Categoria> categorias,
    List<Producto> catalogo,
    Map<int, List<IngredienteReceta>> recetas,
  ) {
    final elegida = _categoriaId ?? categorias.firstOrNull?.id;
    int cuantos(int c) => catalogo.where((p) => p.categoriaId == c).length;
    final productos = catalogo.where((p) => p.categoriaId == elegida).toList();
    final menu = context.servicios.menu;

    return MarcoConNav(
      pestana: Pestana.ajustes,
      cuerpo: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 34),
        children: [
          EncabezadoConAtras(
            titulo: 'MENÚ Y PRECIOS',
            subtitulo:
                '${catalogo.length} productos · '
                '${categorias.length} categorías',
            siNoHayAnterior: Rutas.ajustes,
            derecha: BotonIcono(
              icono: Icono.plus,
              etiqueta: 'Agregar producto',
              alTocar: () => mostrarHoja<void>(
                context,
                (_) =>
                    _HojaProducto(categorias: categorias, categoriaId: elegida),
              ),
              tamanoIcono: 22,
              color: Colores.fuego,
              colorIcono: Colores.tinta,
            ),
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            child: Row(
              children: [
                for (final (i, c) in categorias.indexed) ...[
                  if (i > 0) const SizedBox(width: 8),
                  _ChipCategoria(
                    nombre: c.nombre,
                    cuantos: cuantos(c.id),
                    activo: c.id == elegida,
                    alTocar: () => setState(() => _categoriaId = c.id),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final (i, p) in productos.indexed) ...[
            if (i > 0) const SizedBox(height: 8),
            _FilaProducto(
              producto: p,
              detalle: detalleReceta(recetas[p.id] ?? const []),
              alCambiar: (v) => menu.ponerDisponible(p.id, v),
              alEditarPrecio: () => _editarPrecio(p),
              alEditarReceta: () => _editarReceta(p),
            ),
          ],
          const SizedBox(height: 12),
          if (_productoReceta(catalogo, recetas) case final p?)
            _Receta(
              producto: p,
              receta: recetas[p.id]!,
              alTocar: () => _editarReceta(p),
            ),
        ],
      ),
    );
  }

  /// El producto de la tarjeta de receta: el último que se editó o, si no,
  /// el de la receta más completa.
  Producto? _productoReceta(
    List<Producto> catalogo,
    Map<int, List<IngredienteReceta>> recetas,
  ) {
    final conReceta = catalogo.where((p) => recetas[p.id] != null).toList();
    if (conReceta.isEmpty) return null;
    return conReceta.where((p) => p.id == _recetaId).firstOrNull ??
        conReceta.reduce(
          (a, b) => recetas[b.id]!.length > recetas[a.id]!.length ? b : a,
        );
  }

  Future<void> _editarReceta(Producto p) async {
    setState(() => _recetaId = p.id);
    await mostrarHoja<void>(context, (_) => _HojaReceta(producto: p));
  }

  Future<void> _editarPrecio(Producto p) async {
    final nuevo = await mostrarHoja<int>(
      context,
      (_) => _HojaPrecio(producto: p),
    );
    if (nuevo == null || !mounted) return;
    await context.servicios.menu.ponerPrecio(p.id, nuevo);
  }
}

/// `Descuenta 1 und del inventario`, `Descuenta 3 insumos del inventario` o
/// `Sin receta · no descuenta inventario`.
String detalleReceta(List<IngredienteReceta> receta) {
  if (receta.isEmpty) return 'Sin receta · no descuenta inventario';
  if (receta.length == 1) {
    final r = receta.single;
    final n = r.cantidad == r.cantidad.roundToDouble()
        ? r.cantidad.toStringAsFixed(0)
        : r.cantidad.toString().replaceAll('.', ',');
    return 'Descuenta $n ${r.insumo.unidad} del inventario';
  }
  return 'Descuenta ${receta.length} insumos del inventario';
}

/// Precio nuevo de un producto: vale para lo que se pida de ahora en
/// adelante (lo ya vendido guarda su precio).
class _HojaPrecio extends StatefulWidget {
  const _HojaPrecio({required this.producto});

  final Producto producto;

  @override
  State<_HojaPrecio> createState() => _HojaPrecioState();
}

class _HojaPrecioState extends State<_HojaPrecio> {
  late final _precio = TextEditingController(text: cop(widget.producto.precio));

  @override
  void dispose() {
    _precio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CuerpoHoja(
      titulo: widget.producto.nombre.toUpperCase(),
      hijos: [
        CampoTexto(
          etiqueta: 'Precio',
          icono: Icono.cash,
          controlador: _precio,
          teclado: TextInputType.number,
          formatos: [FormatoMiles(signo: true)],
          accion: TextInputAction.done,
        ),
        Text(
          'Lo que ya se vendió conserva el precio de ese momento.',
          style: Tipo.poppins(12, color: Colores.texto2),
        ),
        BotonPrimario(
          texto: 'Guardar precio',
          alTocar: () {
            final valor = leerPesos(_precio.text);
            if (valor > 0) Navigator.of(context).pop(valor);
          },
        ),
      ],
    );
  }
}

class _ChipCategoria extends StatelessWidget {
  const _ChipCategoria({
    required this.nombre,
    required this.cuantos,
    required this.activo,
    required this.alTocar,
  });

  final String nombre;
  final int cuantos;
  final bool activo;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: Pulsable(
        alTocar: alTocar,
        color: activo ? Colores.fuego : Colores.superficie,
        radio: 20,
        seleccionado: activo,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                nombre,
                style: Tipo.poppins(
                  13,
                  peso: Peso.semibold,
                  color: activo ? Colores.tinta : Colores.texto2,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                '$cuantos',
                style: Tipo.poppins(
                  11,
                  color: activo ? Colores.tintaFuego : Colores.texto3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilaProducto extends StatelessWidget {
  const _FilaProducto({
    required this.producto,
    required this.detalle,
    required this.alCambiar,
    required this.alEditarPrecio,
    required this.alEditarReceta,
  });

  final Producto producto;

  /// Lo que descuenta del inventario.
  final String detalle;
  final ValueChanged<bool> alCambiar;
  final VoidCallback alEditarPrecio;

  /// Tocar el nombre abre la receta.
  final VoidCallback alEditarReceta;

  @override
  Widget build(BuildContext context) {
    final disponible = producto.disponible;
    return Container(
      height: 60,
      padding: const EdgeInsets.only(left: 14, right: 16),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              button: true,
              label: 'Receta de ${producto.nombre}',
              child: GestureDetector(
                onTap: alEditarReceta,
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      producto.nombre,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Tipo.poppins(
                        14,
                        peso: Peso.semibold,
                        color: disponible ? Colores.texto : Colores.texto3,
                      ),
                    ),
                    Text(
                      disponible ? detalle : 'Agotado · oculto en ventas',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Tipo.poppins(
                        10,
                        color: disponible ? Colores.texto3 : Colores.alerta,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            height: 36,
            child: Pulsable(
              alTocar: alEditarPrecio,
              color: Colores.superficie2,
              radio: 10,
              etiqueta: 'Precio de ${producto.nombre}',
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      cop(producto.precio),
                      style: Tipo.poppins(
                        13,
                        peso: Peso.semibold,
                        color: Colores.dorado,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const IconoSvg(
                      Icono.pencil,
                      tamano: 12,
                      color: Colores.texto2,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Interruptor(
            valor: disponible,
            alCambiar: alCambiar,
            etiqueta: 'Disponible: ${producto.nombre}',
          ),
        ],
      ),
    );
  }
}

/// `1 Pan hamburguesa`, `150 g Carne de res`, `0,5 kg Chorizo`.
String ingrediente(IngredienteReceta r) {
  final i = r.insumo;
  if (i.unidad == 'kg' && r.cantidad < 1) {
    return '${(r.cantidad * 1000).round()} g ${i.nombre}';
  }
  final n = r.cantidad == r.cantidad.roundToDouble()
      ? r.cantidad.toStringAsFixed(0)
      : r.cantidad.toString().replaceAll('.', ',');
  return i.unidad == 'und' ? '$n ${i.nombre}' : '$n ${i.unidad} ${i.nombre}';
}

class _Receta extends StatelessWidget {
  const _Receta({
    required this.producto,
    required this.receta,
    required this.alTocar,
  });

  final Producto producto;
  final List<IngredienteReceta> receta;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return Pulsable(
      alTocar: alTocar,
      radio: 16,
      etiqueta: 'Receta de ${producto.nombre}',
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colores.superficie,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colores.dorado35),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const IconoSvg(Icono.book, tamano: 16, color: Colores.dorado),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Receta · ${producto.nombre}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Tipo.poppins(
                      13,
                      peso: Peso.semibold,
                      color: Colores.dorado,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              receta.map(ingrediente).join(' · '),
              style: Tipo.poppins(12, color: Colores.texto2),
            ),
            const SizedBox(height: 8),
            Text(
              'Al vender 1 ${producto.nombre.toLowerCase()}, el inventario '
              'descuenta estos insumos.',
              style: Tipo.poppins(11, color: Colores.texto3),
            ),
          ],
        ),
      ),
    );
  }
}

/// Producto nuevo (sin diseño propio en el Figma).
class _HojaProducto extends StatefulWidget {
  const _HojaProducto({required this.categorias, required this.categoriaId});

  final List<Categoria> categorias;
  final int? categoriaId;

  @override
  State<_HojaProducto> createState() => _HojaProductoState();
}

class _HojaProductoState extends State<_HojaProducto> {
  final _nombre = TextEditingController();
  final _precio = TextEditingController();
  late int? _categoria = widget.categoriaId;

  @override
  void dispose() {
    _nombre.dispose();
    _precio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CuerpoHoja(
      titulo: 'NUEVO PRODUCTO',
      hijos: [
        CampoTexto(
          etiqueta: 'Nombre',
          icono: Icono.grid,
          controlador: _nombre,
          mayusculas: TextCapitalization.sentences,
        ),
        CampoTexto(
          etiqueta: 'Precio',
          icono: Icono.cash,
          controlador: _precio,
          teclado: TextInputType.number,
          formatos: [FormatoMiles(signo: true)],
          accion: TextInputAction.done,
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final c in widget.categorias)
              SizedBox(
                height: 36,
                child: Pulsable(
                  alTocar: () => setState(() => _categoria = c.id),
                  color: c.id == _categoria
                      ? Colores.fuego
                      : Colores.superficie2,
                  radio: 20,
                  seleccionado: c.id == _categoria,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Center(
                      widthFactor: 1,
                      child: Text(
                        c.nombre,
                        style: Tipo.poppins(
                          13,
                          peso: Peso.semibold,
                          color: c.id == _categoria
                              ? Colores.tinta
                              : Colores.texto2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        BotonPrimario(
          texto: 'Agregar al menú',
          alTocar: () async {
            final precio = leerPesos(_precio.text);
            if (_nombre.text.trim().isEmpty || precio <= 0) return;
            if (_categoria == null) return;
            final nav = Navigator.of(context);
            await context.servicios.menu.crearProducto(
              nombre: _nombre.text,
              precio: precio,
              categoriaId: _categoria!,
            );
            nav.pop();
          },
        ),
      ],
    );
  }
}

/// Receta de un producto: qué insumos descuenta cada unidad vendida.
class _HojaReceta extends StatefulWidget {
  const _HojaReceta({required this.producto});

  final Producto producto;

  @override
  State<_HojaReceta> createState() => _HojaRecetaState();
}

class _HojaRecetaState extends State<_HojaReceta> {
  List<Insumo> _insumos = const [];
  final _cantidades = <int, TextEditingController>{};
  var _listo = false;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final inv = context.servicios.inventario;
    final insumos = await inv.insumos();
    final receta = await inv.receta(widget.producto.id);
    if (!mounted) return;
    setState(() {
      _insumos = insumos;
      for (final r in receta) {
        _cantidades[r.insumoId] = TextEditingController(
          text: r.cantidad
              .toString()
              .replaceAll('.', ',')
              .replaceAll(RegExp(r',0$'), ''),
        );
      }
      _listo = true;
    });
  }

  @override
  void dispose() {
    for (final c in _cantidades.values) {
      c.dispose();
    }
    super.dispose();
  }

  Insumo _insumo(int id) => _insumos.firstWhere((i) => i.id == id);

  Future<void> _guardar() async {
    final nav = Navigator.of(context);
    await context.servicios.inventario.ponerReceta(widget.producto.id, {
      for (final e in _cantidades.entries)
        e.key: double.tryParse(e.value.text.replaceAll(',', '.')) ?? 0,
    });
    nav.pop();
  }

  @override
  Widget build(BuildContext context) {
    final faltan = _insumos.where((i) => !_cantidades.containsKey(i.id));
    return CuerpoHoja(
      titulo: 'RECETA',
      hijos: [
        Text(
          'Cada ${widget.producto.nombre.toLowerCase()} que sale a cocina '
          'descuenta esto del inventario. Lo que se anula lo devuelve.',
          style: Tipo.poppins(13, color: Colores.texto2),
        ),
        if (_listo) ...[
          for (final e in _cantidades.entries)
            Row(
              children: [
                Expanded(
                  child: Text(
                    _insumo(e.key).nombre,
                    style: Tipo.poppins(14, peso: Peso.medium),
                  ),
                ),
                SizedBox(
                  width: 72,
                  child: TextField(
                    controller: e.value,
                    textAlign: TextAlign.end,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    style: Tipo.poppins(14, peso: Peso.semibold),
                    cursorColor: Colores.fuego,
                    decoration: const InputDecoration.collapsed(hintText: '0'),
                  ),
                ),
                const SizedBox(width: 6),
                SizedBox(
                  width: 30,
                  child: Text(
                    _insumo(e.key).unidad,
                    style: Tipo.poppins(12, color: Colores.texto3),
                  ),
                ),
                BotonIcono(
                  icono: Icono.x,
                  etiqueta: 'Quitar ${_insumo(e.key).nombre}',
                  tamano: 36,
                  tamanoIcono: 16,
                  color: Colores.superficie2,
                  alTocar: () => setState(() => _cantidades.remove(e.key)),
                ),
              ],
            ),
          if (faltan.isNotEmpty)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final i in faltan)
                  SizedBox(
                    height: 36,
                    child: Pulsable(
                      alTocar: () => setState(
                        () => _cantidades[i.id] = TextEditingController(
                          text: '1',
                        ),
                      ),
                      color: Colores.superficie2,
                      radio: 20,
                      etiqueta: 'Agregar ${i.nombre} a la receta',
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Center(
                          widthFactor: 1,
                          child: Text(
                            '+ ${i.nombre}',
                            style: Tipo.poppins(12, color: Colores.texto2),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          BotonPrimario(texto: 'Guardar receta', alTocar: _guardar),
        ],
      ],
    );
  }
}
