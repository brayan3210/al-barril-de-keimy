import 'package:al_barril_keimy/datos/base/base_datos.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('una base nueva trae el catálogo del plan', () async {
    final db = BaseDatos.memoria();
    addTearDown(db.close);
    final productos = await db.select(db.productos).get();
    expect(productos, hasLength(25));
    expect((await db.select(db.categorias).get()).map((c) => c.nombre), [
      'Al barril',
      'Cervezas',
      'Gaseosas',
      'Promos',
    ]);
    final recetas = await db.select(db.recetas).get();
    // 14 bebidas 1:1 + hamburguesa (3) + wrap + rellena + mixta.
    expect(recetas, hasLength(20));
  });
}
