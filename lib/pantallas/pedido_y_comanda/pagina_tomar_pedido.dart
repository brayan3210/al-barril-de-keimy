import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../core/formato/dinero.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/icono.dart';
import '../../datos/modelos.dart';
import '../../datos/muestra.dart';
import 'hoja_nota_cocina.dart';

/// 03 · Tomar pedido.
///
/// Tocar un producto abre la hoja 04 (cantidad y nota para cocina). Los
/// productos que ya están en la orden se ven con borde naranja y contador.
/// La barra de abajo va a 05 · Revisar orden.
///
/// En el tramo de diseño los cambios viven solo en esta pantalla; la orden
/// se guarda de verdad en la fase 2.
class PaginaTomarPedido extends StatefulWidget {
  const PaginaTomarPedido({super.key, this.orden});

  /// Orden que se está tomando; por defecto la de la mesa 3 del Figma.
  final Orden? orden;

  @override
  State<PaginaTomarPedido> createState() => _PaginaTomarPedidoState();
}

class _PaginaTomarPedidoState extends State<PaginaTomarPedido> {
  late final Orden _orden = widget.orden ?? Muestra.ordenMesa3;
  late final List<LineaOrden> _lineas = [..._orden.lineas];
  var _categoria = Categoria.alBarril;

  bool _esDe(LineaOrden l, Producto p) => l.producto.nombre == p.nombre;

  int _cantidadDe(Producto p) =>
      _lineas.where((l) => _esDe(l, p)).fold(0, (s, l) => s + l.cantidad);

  /// Índice de la línea nueva (sin enviar) del producto, o -1.
  int _nuevaDe(Producto p) =>
      _lineas.lastIndexWhere((l) => _esDe(l, p) && l.esNueva);

  void _cambiarCantidad(Producto p, int nueva) {
    final actual = _cantidadDe(p);
    setState(() {
      if (nueva > actual) {
        final i = _nuevaDe(p);
        if (i >= 0) {
          _lineas[i] = _lineas[i].copiar(cantidad: _lineas[i].cantidad + 1);
        } else {
          _lineas.add(LineaOrden(producto: p));
        }
      } else if (nueva < actual) {
        // Primero se quita de lo nuevo; luego de lo que ya está en cocina.
        var i = _nuevaDe(p);
        if (i < 0) i = _lineas.lastIndexWhere((l) => _esDe(l, p));
        final linea = _lineas[i];
        if (linea.cantidad > 1) {
          _lineas[i] = linea.copiar(cantidad: linea.cantidad - 1);
        } else {
          _lineas.removeAt(i);
        }
      }
    });
  }

  Future<void> _abrirNota(Producto p) async {
    final i = _nuevaDe(p);
    final resultado = await abrirNotaCocina(
      context,
      linea: i >= 0 ? _lineas[i] : LineaOrden(producto: p),
    );
    if (resultado == null || !mounted) return;
    setState(() {
      if (i >= 0) {
        _lineas[i] = resultado;
      } else {
        _lineas.add(resultado);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final productos = Muestra.catalogo
        .where((p) => p.categoria == _categoria)
        .toList();
    final abajo = math.max(24.0, MediaQuery.viewPaddingOf(context).bottom + 8);

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                    child: EncabezadoConAtras(
                      titulo: 'MESA ${_orden.mesa}',
                      subtitulo:
                          'Orden ${_orden.codigo} · '
                          'Mesero: ${_orden.mesero.nombre}',
                      siNoHayAnterior: Rutas.mesas,
                      derecha: const BotonIcono(
                        icono: Icono.search,
                        etiqueta: 'Buscar producto',
                        alTocar: null,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 40,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: Categoria.values.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (_, i) {
                        final c = Categoria.values[i];
                        return _ChipCategoria(
                          texto: c.etiqueta,
                          activo: c == _categoria,
                          alTocar: () => setState(() => _categoria = c),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView.separated(
                      padding: EdgeInsets.fromLTRB(20, 0, 20, abajo + 80),
                      itemCount: productos.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (_, i) {
                        final p = productos[i];
                        return _FilaProducto(
                          producto: p,
                          cantidad: _cantidadDe(p),
                          alTocar: () => _abrirNota(p),
                          alCambiar: (n) => _cambiarCantidad(p, n),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Degradado que funde la lista detrás de la barra de la orden.
          const Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 160,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x0014100E), Colores.fondo],
                    stops: [0, 0.55],
                  ),
                ),
              ),
            ),
          ),
          if (_lineas.isNotEmpty)
            Positioned(
              left: 20,
              right: 20,
              bottom: abajo,
              child: _BarraOrden(
                productos: _lineas.length,
                nuevos: _lineas.where((l) => l.esNueva).length,
                total: _lineas.fold(0, (s, l) => s + l.total),
                alTocar: () => context.push(Rutas.revisarOrden),
              ),
            ),
        ],
      ),
    );
  }
}

class _ChipCategoria extends StatelessWidget {
  const _ChipCategoria({
    required this.texto,
    required this.activo,
    required this.alTocar,
  });

  final String texto;
  final bool activo;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return Pulsable(
      alTocar: alTocar,
      color: activo ? Colores.fuego : Colores.superficie,
      radio: 20,
      seleccionado: activo,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Center(
          widthFactor: 1,
          child: Text(
            texto,
            style: Tipo.poppins(
              14,
              peso: Peso.semibold,
              color: activo ? Colores.tinta : Colores.texto2,
            ),
          ),
        ),
      ),
    );
  }
}

/// «Fila producto» del Figma. Con [cantidad] > 0 es la variante «en orden»:
/// borde naranja y contador en vez del botón +.
class _FilaProducto extends StatelessWidget {
  const _FilaProducto({
    required this.producto,
    required this.cantidad,
    required this.alTocar,
    required this.alCambiar,
  });

  final Producto producto;
  final int cantidad;
  final VoidCallback alTocar;
  final ValueChanged<int> alCambiar;

  @override
  Widget build(BuildContext context) {
    final enOrden = cantidad > 0;
    // Como en el diseño, el borde ocupa espacio y corre el contenido.
    final borde = enOrden ? 1.5 : 0.0;
    return SizedBox(
      height: 68,
      child: Pulsable(
        alTocar: alTocar,
        color: Colores.superficie,
        radio: 16,
        borde: enOrden
            ? const BorderSide(color: Colores.fuego60, width: 1.5)
            : null,
        child: Padding(
          padding: EdgeInsets.only(left: 14 + borde, right: 10 + borde),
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
                      style: Tipo.poppins(15, peso: Peso.semibold),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      cop(producto.precio),
                      style: Tipo.poppins(
                        13,
                        peso: Peso.medium,
                        color: Colores.dorado,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              if (enOrden)
                Contador.naranja(valor: cantidad, alCambiar: alCambiar)
              else
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colores.fuego15,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const IconoSvg(
                    Icono.plusGrueso,
                    tamano: 22,
                    color: Colores.fuego,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// «Barra carrito»: productos en la orden, nuevos sin enviar y total.
class _BarraOrden extends StatelessWidget {
  const _BarraOrden({
    required this.productos,
    required this.nuevos,
    required this.total,
    required this.alTocar,
  });

  final int productos;
  final int nuevos;
  final int total;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final detalle = switch (nuevos) {
      0 => 'Todo enviado a cocina',
      1 => '1 nuevo sin enviar',
      _ => '$nuevos nuevos sin enviar',
    };
    return SizedBox(
      height: 64,
      child: Pulsable(
        alTocar: alTocar,
        color: Colores.fuego,
        radio: 20,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colores.tinta,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$productos',
                  style: Tipo.bebas(22, color: Colores.fuego),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ver orden',
                      style: Tipo.poppins(
                        15,
                        peso: Peso.bold,
                        color: Colores.tinta,
                      ),
                    ),
                    Text(
                      detalle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Tipo.poppins(11, color: Colores.tintaFuego),
                    ),
                  ],
                ),
              ),
              Text(cop(total), style: Tipo.bebas(28, color: Colores.tinta)),
              const SizedBox(width: 8),
              const IconoSvg(Icono.right, tamano: 22, color: Colores.tinta),
            ],
          ),
        ),
      ),
    );
  }
}
