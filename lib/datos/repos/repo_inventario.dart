import 'package:drift/drift.dart';

import '../../app/reloj.dart';
import '../base/base_datos.dart';
import 'repo_ordenes.dart';

/// Cómo va la existencia frente a su mínimo (color de la barra en 10).
enum Nivel { bien, cerca, bajo }

/// Un insumo con su estado.
class Existencia {
  const Existencia(this.insumo);

  final Insumo insumo;

  /// Sin mínimo ni existencias: el negocio aún no lo controla.
  bool get controlado => insumo.minimo > 0 || insumo.stock != 0;

  /// Bajo: en el mínimo o por debajo. Cerca: hasta 1,5 veces el mínimo.
  Nivel get nivel {
    final i = insumo;
    if (i.minimo <= 0) return i.stock <= 0 ? Nivel.bajo : Nivel.bien;
    if (i.stock <= i.minimo) return Nivel.bajo;
    if (i.stock <= i.minimo * 1.5) return Nivel.cerca;
    return Nivel.bien;
  }

  /// Parte llena de la barra: lo que hay frente a cuatro veces el mínimo.
  double get llenado {
    final i = insumo;
    if (i.stock <= 0) return 0;
    final tope = i.minimo > 0 ? i.minimo * 4 : i.stock;
    return (i.stock / tope).clamp(0.0, 1.0);
  }
}

/// Lo recibido en una entrada de mercancía (17).
class LineaEntrada {
  const LineaEntrada({
    required this.insumo,
    required this.cantidad,
    required this.costo,
  });

  final Insumo insumo;
  final double cantidad;

  /// Costo por unidad del insumo.
  final int costo;

  int get total => (cantidad * costo).round();
}

/// Inventario: insumos, recetas, entradas y movimientos.
///
/// Reglas (recicladas de FoodTrack, docs/01): se descuenta por receta al
/// enviar a cocina; lo anulado devuelve sus insumos; comandar nunca se
/// bloquea por inventario (si algo se acaba, queda en negativo y se avisa);
/// cada cambio de stock deja un movimiento que no se borra.
class RepoInventario {
  RepoInventario(this.db, this.reloj);

  final BaseDatos db;
  final Reloj reloj;

  /// Conecta el descuento y la devolución con las órdenes.
  void conectar(RepoOrdenes ordenes) {
    ordenes.alEnviar = descontarVenta;
    ordenes.alAnular = devolverAnulacion;
  }

  Stream<List<Existencia>> verExistencias() =>
      (db.select(db.insumos)
            ..where((i) => i.activo.equals(true))
            ..orderBy([(i) => OrderingTerm(expression: i.id)]))
          .watch()
          .map((l) => [for (final i in l) Existencia(i)]);

  Future<List<Insumo>> insumos() =>
      (db.select(db.insumos)
            ..where((i) => i.activo.equals(true))
            ..orderBy([(i) => OrderingTerm(expression: i.nombre)]))
          .get();

  Future<List<LineaReceta>> receta(int productoId) => (db.select(
    db.recetas,
  )..where((r) => r.productoId.equals(productoId))).get();

  Future<void> _mover(
    int insumoId,
    double cantidad,
    TipoMovimiento tipo, {
    int? itemId,
    int? entradaId,
    int? costo,
    String? nota,
  }) async {
    await db
        .into(db.movimientos)
        .insert(
          MovimientosCompanion.insert(
            insumoId: insumoId,
            tipo: tipo,
            cantidad: cantidad,
            itemId: Value(itemId),
            entradaId: Value(entradaId),
            costoUnitario: Value(costo),
            nota: Value(nota),
            fecha: reloj.ahora(),
          ),
        );
    await db.customUpdate(
      'UPDATE insumos SET stock = stock + ? WHERE id = ?',
      variables: [Variable.withReal(cantidad), Variable.withInt(insumoId)],
      updates: {db.insumos},
    );
  }

  /// Al enviar a cocina: cada ítem descuenta su receta × cantidad.
  Future<void> descontarVenta(List<ItemFila> items) async {
    for (final item in items) {
      for (final r in await receta(item.productoId)) {
        await _mover(
          r.insumoId,
          -r.cantidad * item.cantidad,
          TipoMovimiento.venta,
          itemId: item.id,
        );
      }
    }
  }

  /// Lo anulado devuelve sus insumos.
  Future<void> devolverAnulacion(ItemFila item, int cantidad) async {
    if (item.comandaId == null) return;
    for (final r in await receta(item.productoId)) {
      await _mover(
        r.insumoId,
        r.cantidad * cantidad,
        TipoMovimiento.anulacion,
        itemId: item.id,
      );
    }
  }

  /// Entrada de mercancía: suma al stock, guarda el costo y la factura.
  Future<int> registrarEntrada({
    required String proveedor,
    required List<LineaEntrada> lineas,
    required int usuarioId,
    String? fotoRuta,
  }) {
    return db.transaction(() async {
      if (lineas.isEmpty) {
        throw const OperacionInvalida('Agrega al menos un producto.');
      }
      final id = await db
          .into(db.entradas)
          .insert(
            EntradasCompanion.insert(
              proveedor: proveedor.trim(),
              total: lineas.fold(0, (s, l) => s + l.total),
              fotoRuta: Value(fotoRuta),
              fecha: reloj.ahora(),
              usuarioId: usuarioId,
            ),
          );
      for (final l in lineas) {
        await _mover(
          l.insumo.id,
          l.cantidad,
          TipoMovimiento.entrada,
          entradaId: id,
          costo: l.costo,
        );
        await (db.update(db.insumos)..where((i) => i.id.equals(l.insumo.id)))
            .write(InsumosCompanion(costo: Value(l.costo)));
      }
      return id;
    });
  }

  /// Conteo físico: deja el stock en lo contado con un ajuste registrado.
  Future<void> ajustarA(int insumoId, double contado, {String? nota}) async {
    final i = await (db.select(
      db.insumos,
    )..where((x) => x.id.equals(insumoId))).getSingle();
    final diferencia = contado - i.stock;
    if (diferencia == 0) return;
    await _mover(
      insumoId,
      diferencia,
      TipoMovimiento.ajuste,
      nota: nota ?? 'Conteo físico',
    );
  }

  Future<void> ponerMinimo(int insumoId, double minimo) =>
      (db.update(db.insumos)..where((i) => i.id.equals(insumoId))).write(
        InsumosCompanion(minimo: Value(minimo)),
      );

  Future<int> crearInsumo({
    required String nombre,
    required TipoInsumo tipo,
    required String unidad,
    double minimo = 0,
  }) => db
      .into(db.insumos)
      .insert(
        InsumosCompanion.insert(
          nombre: nombre.trim(),
          tipo: tipo,
          unidad: unidad,
          minimo: Value(minimo),
        ),
      );

  /// Cambia la receta completa de un producto.
  Future<void> ponerReceta(int productoId, Map<int, double> cantidades) =>
      db.transaction(() async {
        await (db.delete(
          db.recetas,
        )..where((r) => r.productoId.equals(productoId))).go();
        for (final e in cantidades.entries) {
          if (e.value <= 0) continue;
          await db
              .into(db.recetas)
              .insert(
                RecetasCompanion.insert(
                  productoId: productoId,
                  insumoId: e.key,
                  cantidad: e.value,
                ),
              );
        }
      });
}
