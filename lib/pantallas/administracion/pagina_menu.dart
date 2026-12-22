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
            derecha: const BotonIcono(
              icono: Icono.plus,
              etiqueta: 'Agregar producto',
              alTocar: null,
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
            ),
          ],
          const SizedBox(height: 12),
          const _Receta(),
        ],
      ),
    );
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
  });

  final Producto producto;

  /// Lo que descuenta del inventario.
  final String detalle;
  final ValueChanged<bool> alCambiar;
  final VoidCallback alEditarPrecio;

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

class _Receta extends StatelessWidget {
  const _Receta();

  @override
  Widget build(BuildContext context) {
    return Container(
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
              Text(
                'Receta · Hamburguesa al barril',
                style: Tipo.poppins(
                  13,
                  peso: Peso.semibold,
                  color: Colores.dorado,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '1 pan · 150 g carne de res · 1 tajada queso · salsas',
            style: Tipo.poppins(12, color: Colores.texto2),
          ),
          const SizedBox(height: 8),
          Text(
            'Al vender 1 hamburguesa, el inventario descuenta estos insumos.',
            style: Tipo.poppins(11, color: Colores.texto3),
          ),
        ],
      ),
    );
  }
}
