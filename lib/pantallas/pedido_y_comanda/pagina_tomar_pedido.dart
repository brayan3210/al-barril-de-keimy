import 'dart:math' as math;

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
import '../../core/widgets/icono.dart';
import '../../datos/base/base_datos.dart';
import '../../datos/modelos.dart';
import '../../datos/repos/repo_ordenes.dart';
import 'hoja_anular.dart';
import 'hoja_nota_cocina.dart';

/// 03 · Tomar pedido.
///
/// Tocar un producto abre la hoja 04 (cantidad y nota para cocina). Los
/// productos que ya están en la orden se ven con borde naranja y contador.
/// La barra de abajo va a 05 · Revisar orden.
///
/// La orden se crea con el primer producto (desde [borrador]); si se quita
/// todo lo que no se ha enviado, la orden vacía se borra. Restar algo que ya
/// está en cocina pide motivo.
class PaginaTomarPedido extends StatefulWidget {
  const PaginaTomarPedido({super.key, this.ordenId, this.borrador})
    : assert(ordenId != null || borrador != null);

  final int? ordenId;
  final BorradorOrden? borrador;

  @override
  State<PaginaTomarPedido> createState() => _PaginaTomarPedidoState();
}

class _PaginaTomarPedidoState extends State<PaginaTomarPedido> {
  late int? _ordenId = widget.ordenId;
  int? _categoriaId;
  Stream<Orden?>? _orden;
  late final _categorias = context.servicios.menu.verCategorias();
  late final _productos = context.servicios.menu.verProductos(
    soloDisponibles: true,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_ordenId != null) {
      _orden ??= context.servicios.ordenes.verOrden(_ordenId!);
    }
  }

  /// Crea la orden si aún no existe.
  Future<int> _asegurarOrden() async {
    if (_ordenId != null) return _ordenId!;
    final s = context.servicios;
    final id = await s.ordenes.crearOrden(
      widget.borrador!,
      meseroId: AlcanceSesion.de(context).usuarioId,
    );
    setState(() {
      _ordenId = id;
      _orden = s.ordenes.verOrden(id);
    });
    return id;
  }

  Future<void> _sumar(Producto p) async {
    final id = await _asegurarOrden();
    if (!mounted) return;
    await context.servicios.ordenes.agregar(id, p);
  }

  Future<void> _restar(Orden o, Producto p) async {
    final s = context.servicios;
    final quitado = await s.ordenes.quitarUno(o.id, p.id);
    if (quitado) {
      // Si la orden quedó vacía se borró: se vuelve al borrador.
      if (await s.ordenes.orden(o.id) == null && mounted) {
        setState(() {
          _ordenId = null;
          _orden = null;
        });
      }
      return;
    }
    // Solo queda lo que ya está en cocina: se anula con motivo.
    final enCocina = o.lineas.lastWhere((l) => l.productoId == p.id);
    if (mounted) await abrirAnular(context, enCocina);
  }

  Future<void> _abrirNota(Orden? o, Producto p) async {
    final nueva = o?.lineas
        .where((l) => l.productoId == p.id && l.esNueva)
        .lastOrNull;
    final r = await abrirNotaCocina(
      context,
      nombre: p.nombre,
      precio: p.precio,
      cantidad: nueva?.cantidad ?? 1,
      notas: nueva?.notas ?? const [],
    );
    if (r == null || !mounted) return;
    final s = context.servicios;
    if (nueva != null) {
      await s.ordenes.editarNuevo(
        nueva.itemId,
        cantidad: r.cantidad,
        notas: r.notas,
      );
    } else {
      final id = await _asegurarOrden();
      await s.ordenes.agregar(id, p, cantidad: r.cantidad, notas: r.notas);
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Categoria>>(
      stream: _categorias,
      builder: (context, cats) => StreamBuilder<List<Producto>>(
        stream: _productos,
        builder: (context, prods) => StreamBuilder<Orden?>(
          stream: _orden,
          builder: (context, orden) => _pantalla(
            cats.data ?? const [],
            prods.data ?? const [],
            _ordenId == null ? null : orden.data,
          ),
        ),
      ),
    );
  }

  Widget _pantalla(List<Categoria> categorias, List<Producto> todos, Orden? o) {
    // Orden que aún se está leyendo de la base.
    if (o == null && widget.borrador == null) return const Scaffold();
    final categoriaId = _categoriaId ?? categorias.firstOrNull?.id;
    final productos = todos.where((p) => p.categoriaId == categoriaId).toList();
    final lineas = o?.lineas ?? const <LineaOrden>[];
    int cantidadDe(Producto p) => lineas
        .where((l) => l.productoId == p.id)
        .fold(0, (s, l) => s + l.cantidad);
    final abajo = math.max(24.0, MediaQuery.viewPaddingOf(context).bottom + 8);
    final b = widget.borrador;
    final titulo = o != null
        ? o.nombre.toUpperCase()
        : switch (b!.tipo) {
            TipoOrden.mesa => 'MESA ${b.mesa}',
            TipoOrden.paraLlevar => 'PARA LLEVAR',
            TipoOrden.domicilio => 'DOMICILIO',
          };
    final mesero = o?.mesero ?? AlcanceSesion.de(context).nombre;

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
                      titulo: titulo,
                      subtitulo: o != null
                          ? 'Orden ${o.codigo} · Mesero: $mesero'
                          : 'Orden nueva · Mesero: $mesero',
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
                      itemCount: categorias.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (_, i) {
                        final c = categorias[i];
                        return _ChipCategoria(
                          texto: c.nombre,
                          activo: c.id == categoriaId,
                          alTocar: () => setState(() => _categoriaId = c.id),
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
                        final cantidad = cantidadDe(p);
                        return _FilaProducto(
                          producto: p,
                          cantidad: cantidad,
                          alTocar: () => _abrirNota(o, p),
                          alCambiar: (n) =>
                              n > cantidad ? _sumar(p) : _restar(o!, p),
                          alSumar: () => _sumar(p),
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
          if (o != null && lineas.isNotEmpty)
            Positioned(
              left: 20,
              right: 20,
              bottom: abajo,
              child: _BarraOrden(
                productos: lineas.length,
                nuevos: o.nuevas.length,
                total: o.total,
                alTocar: () => context.push(Rutas.ordenDe(o.id)),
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
    required this.alSumar,
  });

  final Producto producto;
  final int cantidad;
  final VoidCallback alTocar;
  final ValueChanged<int> alCambiar;

  /// El botón + de un producto que aún no está en la orden.
  final VoidCallback alSumar;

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
                SizedBox(
                  width: 44,
                  height: 44,
                  child: Pulsable(
                    alTocar: alSumar,
                    color: Colores.fuego15,
                    radio: 12,
                    etiqueta: 'Agregar ${producto.nombre}',
                    child: const Center(
                      child: IconoSvg(
                        Icono.plusGrueso,
                        tamano: 22,
                        color: Colores.fuego,
                      ),
                    ),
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
