import 'package:drift/drift.dart';

import 'base_datos.dart';

/// Carga inicial de una base nueva: el catálogo del plan (25 productos),
/// los insumos que trae el Figma (10 · Inventario) y las recetas que se
/// conocen. Todo se edita después desde Ajustes.
///
/// Los productos marcados con * en el plan y las recetas están por
/// confirmar con Keimy (docs/01).
class Semilla {
  Semilla(this.db);

  final BaseDatos db;

  static const categorias = ['Al barril', 'Cervezas', 'Gaseosas', 'Promos'];

  /// (categoría, nombre, precio) en el orden del plan.
  static const productos = [
    (0, 'Picada personal', 30000),
    (0, 'Picada para 2', 45000),
    (0, 'Picada 3–4 personas', 60000),
    (0, 'Picada pequeña', 20000),
    (0, 'Hamburguesa al barril', 18000),
    (0, 'Sándwich', 20000),
    (0, 'Wrap', 15000),
    (0, 'Mixta (rellena + chinchulina)', 10000),
    (0, 'Chinchulina', 5000),
    (0, 'Rellena', 5000),
    (1, 'Águila', 5000),
    (1, 'Águila Light', 5000),
    (1, 'Andina', 5000),
    (1, 'Andina Light', 5000),
    (1, 'Bacana', 5000),
    (1, 'Heineken', 5000),
    (2, 'Coca-Cola 400 ml', 4000),
    (2, 'Coca-Cola Zero 400 ml', 4000),
    (2, 'Coca-Cola 1,5 L', 9000),
    (2, 'Quatro 1,5 L', 9000),
    (2, 'Colombiana 1,5 L', 9000),
    (2, 'Pepsi 1,5 L', 9000),
    (2, 'Sprite 1,5 L', 9000),
    (2, 'Cola y Pola lata', 3000),
    (3, 'Promo 1×2 al barril', 40000),
  ];

  /// Mínimos que muestra el Figma en 10 · Inventario.
  static const minimos = {
    'Águila (lata)': 12.0,
    'Heineken': 6.0,
    'Coca-Cola 1,5 L': 6.0,
    'Pan hamburguesa': 10.0,
    'Carne de res': 4.0,
    'Chorizo': 15.0,
    'Rellena (morcilla)': 8.0,
    'Tortilla para wrap': 8.0,
  };

  Future<void> cargar() async {
    await db.transaction(() async {
      await db.batch((b) {
        for (final (i, c) in categorias.indexed) {
          b.insert(
            db.categorias,
            CategoriasCompanion.insert(nombre: c, orden: i),
          );
        }
      });
      final idsCategoria = [
        for (final c in await db.select(db.categorias).get()) c.id,
      ];
      final idsProducto = <String, int>{};
      for (final (i, (cat, nombre, precio)) in productos.indexed) {
        idsProducto[nombre] = await db
            .into(db.productos)
            .insert(
              ProductosCompanion.insert(
                categoriaId: idsCategoria[cat],
                nombre: nombre,
                precio: precio,
                orden: i,
              ),
            );
      }

      Future<int> insumo(String nombre, TipoInsumo tipo, String unidad) {
        return db
            .into(db.insumos)
            .insert(
              InsumosCompanion.insert(
                nombre: nombre,
                tipo: tipo,
                unidad: unidad,
                minimo: Value(minimos[nombre] ?? 0),
              ),
            );
      }

      Future<void> receta(String producto, int insumoId, double cantidad) {
        return db
            .into(db.recetas)
            .insert(
              RecetasCompanion.insert(
                productoId: idsProducto[producto]!,
                insumoId: insumoId,
                cantidad: cantidad,
              ),
            );
      }

      // Bebidas: cada una descuenta 1 und de su propio insumo («Descuenta 1
      // und del inventario», 11 · Menú y precios).
      for (final (cat, nombre, _) in productos) {
        if (cat != 1 && cat != 2) continue;
        final nombreInsumo = nombre == 'Águila' ? 'Águila (lata)' : nombre;
        final id = await insumo(nombreInsumo, TipoInsumo.bebida, 'und');
        await receta(nombre, id, 1);
      }

      // Insumos del Figma (10) y la receta de ejemplo de 11.
      final pan = await insumo('Pan hamburguesa', TipoInsumo.insumo, 'und');
      final carne = await insumo('Carne de res', TipoInsumo.insumo, 'kg');
      await insumo('Chorizo', TipoInsumo.insumo, 'und');
      final rellena = await insumo(
        'Rellena (morcilla)',
        TipoInsumo.insumo,
        'und',
      );
      final tortilla = await insumo(
        'Tortilla para wrap',
        TipoInsumo.insumo,
        'und',
      );
      final queso = await insumo('Queso (tajadas)', TipoInsumo.insumo, 'und');

      // «1 pan · 150 g carne de res · 1 tajada queso · salsas» (las salsas
      // no se cuentan).
      await receta('Hamburguesa al barril', pan, 1);
      await receta('Hamburguesa al barril', carne, 0.15);
      await receta('Hamburguesa al barril', queso, 1);
      await receta('Wrap', tortilla, 1);
      await receta('Rellena', rellena, 1);
      await receta('Mixta (rellena + chinchulina)', rellena, 1);
    });
  }
}
