import 'package:material_ui/material_ui.dart';

import '../../app/marco.dart';
import '../../app/rutas.dart';
import '../../core/formato/dinero.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/nav_inferior.dart';
import '../../datos/modelos.dart';
import '../../datos/muestra.dart';

/// 11 · Menú y precios.
///
/// Muestra la categoría Cervezas como el Figma y deja prender o apagar cada
/// producto. Cambiar de categoría, editar el precio y agregar productos no
/// tienen pantalla en el Figma y llegan en la fase 5.
class PaginaMenu extends StatefulWidget {
  const PaginaMenu({super.key});

  @override
  State<PaginaMenu> createState() => _PaginaMenuState();
}

class _PaginaMenuState extends State<PaginaMenu> {
  static const _categoria = Categoria.cervezas;

  final _productos = [
    for (final p in Muestra.catalogo)
      if (p.categoria == _categoria) p,
  ];

  /// En el Figma la Heineken está agotada.
  late final _disponible = [for (final p in _productos) p.nombre != 'Heineken'];

  @override
  Widget build(BuildContext context) {
    const catalogo = Muestra.catalogo;
    int cuantos(Categoria c) => catalogo.where((p) => p.categoria == c).length;

    return MarcoConNav(
      pestana: Pestana.ajustes,
      cuerpo: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 34),
        children: [
          EncabezadoConAtras(
            titulo: 'MENÚ Y PRECIOS',
            subtitulo:
                '${catalogo.length} productos · '
                '${Categoria.values.length} categorías',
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
                for (final (i, c) in Categoria.values.indexed) ...[
                  if (i > 0) const SizedBox(width: 8),
                  _ChipCategoria(
                    nombre: c.etiqueta,
                    cuantos: cuantos(c),
                    activo: c == _categoria,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final (i, p) in _productos.indexed) ...[
            if (i > 0) const SizedBox(height: 8),
            _FilaProducto(
              producto: p,
              disponible: _disponible[i],
              alCambiar: (v) => setState(() => _disponible[i] = v),
            ),
          ],
          const SizedBox(height: 12),
          const _Receta(),
        ],
      ),
    );
  }
}

class _ChipCategoria extends StatelessWidget {
  const _ChipCategoria({
    required this.nombre,
    required this.cuantos,
    required this.activo,
  });

  final String nombre;
  final int cuantos;
  final bool activo;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: Pulsable(
        // Cambiar de categoría llega en la fase 5.
        alTocar: () {},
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
    required this.disponible,
    required this.alCambiar,
  });

  final Producto producto;
  final bool disponible;
  final ValueChanged<bool> alCambiar;

  @override
  Widget build(BuildContext context) {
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
                  disponible
                      ? 'Descuenta 1 und del inventario'
                      : 'Agotado · oculto en ventas',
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
              // Editar el precio llega en la fase 5.
              alTocar: null,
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
