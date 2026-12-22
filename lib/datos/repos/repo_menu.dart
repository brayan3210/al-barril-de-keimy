import 'package:drift/drift.dart';

import '../base/base_datos.dart';

/// Categorías y productos del menú.
class RepoMenu {
  RepoMenu(this.db);

  final BaseDatos db;

  Stream<List<Categoria>> verCategorias() => (db.select(
    db.categorias,
  )..orderBy([(c) => OrderingTerm(expression: c.orden)])).watch();

  /// Productos en el menú (activos), en su orden. Con [soloDisponibles]
  /// se ocultan los agotados (lo que ve el mesero al tomar el pedido).
  Stream<List<Producto>> verProductos({bool soloDisponibles = false}) {
    final q = db.select(db.productos)
      ..where((p) {
        final activo = p.activo.equals(true);
        return soloDisponibles ? activo & p.disponible.equals(true) : activo;
      })
      ..orderBy([(p) => OrderingTerm(expression: p.orden)]);
    return q.watch();
  }

  /// Recetas de todos los productos: lo que descuenta cada uno.
  Stream<Map<int, List<IngredienteReceta>>> verRecetas() {
    final q = db.select(db.recetas).join([
      innerJoin(db.insumos, db.insumos.id.equalsExp(db.recetas.insumoId)),
    ]);
    return q.watch().map((filas) {
      final r = <int, List<IngredienteReceta>>{};
      for (final f in filas) {
        final linea = f.readTable(db.recetas);
        final insumo = f.readTable(db.insumos);
        r
            .putIfAbsent(linea.productoId, () => [])
            .add(IngredienteReceta(insumo: insumo, cantidad: linea.cantidad));
      }
      return r;
    });
  }

  Future<Producto?> producto(int id) => (db.select(
    db.productos,
  )..where((p) => p.id.equals(id))).getSingleOrNull();

  Future<void> ponerDisponible(int id, bool disponible) =>
      (db.update(db.productos)..where((p) => p.id.equals(id))).write(
        ProductosCompanion(disponible: Value(disponible)),
      );

  /// Producto nuevo al final de su categoría.
  Future<int> crearProducto({
    required String nombre,
    required int precio,
    required int categoriaId,
  }) async {
    final ultimo = await (db.selectOnly(
      db.productos,
    )..addColumns([db.productos.orden.max()])).getSingle();
    return db
        .into(db.productos)
        .insert(
          ProductosCompanion.insert(
            categoriaId: categoriaId,
            nombre: nombre.trim(),
            precio: precio,
            orden: (ultimo.read(db.productos.orden.max()) ?? 0) + 1,
          ),
        );
  }

  /// El precio nuevo solo vale para lo que se pida de ahora en adelante.
  Future<void> ponerPrecio(int id, int precio) =>
      (db.update(db.productos)..where((p) => p.id.equals(id))).write(
        ProductosCompanion(precio: Value(precio)),
      );
}

/// Un insumo de la receta y cuánto gasta (en la unidad del insumo).
class IngredienteReceta {
  const IngredienteReceta({required this.insumo, required this.cantidad});

  final Insumo insumo;
  final double cantidad;
}
