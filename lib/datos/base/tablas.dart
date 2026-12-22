/// Tablas de la base local (SQLite con drift).
///
/// El celular es la única fuente de verdad; Drive solo guarda copias del
/// archivo. Ventas, pagos, anulaciones y movimientos de inventario solo se
/// agregan: nunca se editan ni se borran (el estado se deriva de ellos).
library;

import 'package:drift/drift.dart';

enum RolUsuario { duenio, mesero }

enum TipoOrden { mesa, paraLlevar, domicilio }

enum EstadoOrden { abierta, cobrada, anulada }

enum MetodoPago { efectivo, nequi, qr }

enum TipoInsumo { bebida, insumo }

enum TipoMovimiento { entrada, venta, anulacion, ajuste }

/// Dueño (entra con Google) y meseros (entran con PIN).
@DataClassName('Usuario')
class Usuarios extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text().withLength(min: 1, max: 40)();
  TextColumn get rol => textEnum<RolUsuario>()();

  /// Cuenta de Google del dueño.
  TextColumn get correo => text().nullable()();

  /// PIN de 4 dígitos, solo como hash con sal (nunca el número).
  TextColumn get pinHash => text().nullable()();
  TextColumn get pinSal => text().nullable()();
  IntColumn get intentosFallidos => integer().withDefault(const Constant(0))();
  DateTimeColumn get bloqueadoHasta => dateTime().nullable()();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();
  DateTimeColumn get creado => dateTime()();
}

/// Ajustes del negocio como pares clave → valor.
@DataClassName('Ajuste')
class Ajustes extends Table {
  TextColumn get clave => text()();
  TextColumn get valor => text()();

  @override
  Set<Column> get primaryKey => {clave};
}

@DataClassName('Categoria')
class Categorias extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text()();
  IntColumn get orden => integer()();
}

@DataClassName('Producto')
class Productos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get categoriaId => integer().references(Categorias, #id)();
  TextColumn get nombre => text().withLength(min: 1, max: 60)();

  /// Precio en pesos.
  IntColumn get precio => integer()();

  /// Apagado = «Agotado · oculto en ventas».
  BoolColumn get disponible => boolean().withDefault(const Constant(true))();
  IntColumn get orden => integer()();

  /// Un producto con ventas no se borra: se retira del menú.
  BoolColumn get activo => boolean().withDefault(const Constant(true))();
}

@DataClassName('Insumo')
class Insumos extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text().withLength(min: 1, max: 60)();
  TextColumn get tipo => textEnum<TipoInsumo>()();

  /// `und` o `kg`.
  TextColumn get unidad => text()();
  RealColumn get stock => real().withDefault(const Constant(0))();
  RealColumn get minimo => real().withDefault(const Constant(0))();

  /// Último costo por unidad, en pesos.
  IntColumn get costo => integer().withDefault(const Constant(0))();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();
}

/// Lo que gasta un producto al venderse (en la unidad del insumo).
@DataClassName('LineaReceta')
class Recetas extends Table {
  IntColumn get productoId => integer().references(Productos, #id)();
  IntColumn get insumoId => integer().references(Insumos, #id)();
  RealColumn get cantidad => real()();

  @override
  Set<Column> get primaryKey => {productoId, insumoId};
}

/// Entrada de mercancía (17).
@DataClassName('Entrada')
class Entradas extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get proveedor => text()();
  IntColumn get total => integer()();
  TextColumn get fotoRuta => text().nullable()();
  DateTimeColumn get fecha => dateTime()();
  IntColumn get usuarioId => integer().references(Usuarios, #id)();
}

/// Historial del inventario: cada cambio de stock deja un movimiento.
@DataClassName('Movimiento')
class Movimientos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get insumoId => integer().references(Insumos, #id)();
  TextColumn get tipo => textEnum<TipoMovimiento>()();

  /// Positivo suma al stock, negativo descuenta.
  RealColumn get cantidad => real()();
  IntColumn get costoUnitario => integer().nullable()();
  IntColumn get entradaId => integer().nullable().references(Entradas, #id)();
  IntColumn get itemId => integer().nullable().references(OrdenItems, #id)();
  TextColumn get nota => text().nullable()();
  DateTimeColumn get fecha => dateTime()();
}

/// Un turno de caja: se abre con la primera orden y se cierra en 16.
@DataClassName('Turno')
class Turnos extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// N.º de cierre, correlativo.
  IntColumn get numero => integer()();
  DateTimeColumn get apertura => dateTime()();
  DateTimeColumn get cierre => dateTime().nullable()();

  /// Base de caja: se registra una sola vez por turno.
  IntColumn get base => integer().nullable()();
  IntColumn get contado => integer().nullable()();

  /// Conteo de billetes como JSON `{"100000": 5, ...}` y lo de monedas.
  TextColumn get conteo => text().nullable()();
  IntColumn get monedas => integer().nullable()();
  TextColumn get nota => text().nullable()();

  /// `ok 12:04 a.m.` o el motivo del fallo del respaldo del cierre.
  TextColumn get respaldo => text().nullable()();
  IntColumn get cerradoPor => integer().nullable().references(Usuarios, #id)();
}

@DataClassName('OrdenFila')
class Ordenes extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Consecutivo visible: `#0142`.
  IntColumn get numero => integer().unique()();
  IntColumn get turnoId => integer().references(Turnos, #id)();
  TextColumn get tipo => textEnum<TipoOrden>()();
  IntColumn get mesa => integer().nullable()();
  TextColumn get cliente => text().nullable()();
  TextColumn get telefono => text().nullable()();
  TextColumn get direccion => text().nullable()();
  IntColumn get valorDomicilio => integer().withDefault(const Constant(0))();
  IntColumn get propina => integer().withDefault(const Constant(0))();
  IntColumn get personas => integer().nullable()();
  IntColumn get meseroId => integer().references(Usuarios, #id)();
  TextColumn get estado =>
      textEnum<EstadoOrden>().withDefault(const Constant('abierta'))();

  /// El cliente pidió la cuenta: la mesa sale «Por cobrar».
  BoolColumn get porCobrar => boolean().withDefault(const Constant(false))();
  DateTimeColumn get creada => dateTime()();
  DateTimeColumn get cerrada => dateTime().nullable()();
}

@DataClassName('ItemFila')
class OrdenItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get ordenId => integer().references(Ordenes, #id)();
  IntColumn get productoId => integer().references(Productos, #id)();

  /// Nombre y precio del momento de la venta (un cambio de precio no
  /// altera ventas pasadas).
  TextColumn get nombre => text()();
  IntColumn get precio => integer()();
  IntColumn get cantidad => integer()();

  /// Notas para cocina como JSON `["Sin cebolla", ...]`.
  TextColumn get notas => text().withDefault(const Constant('[]'))();

  /// `null` mientras no se envía a cocina.
  IntColumn get comandaId => integer().nullable().references(Comandas, #id)();
  DateTimeColumn get creado => dateTime()();
}

/// Quitar algo ya enviado a cocina exige motivo; no se borra el ítem.
@DataClassName('Anulacion')
class Anulaciones extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get itemId => integer().references(OrdenItems, #id)();
  IntColumn get cantidad => integer()();
  TextColumn get motivo => text()();
  DateTimeColumn get fecha => dateTime()();
  IntColumn get usuarioId => integer().references(Usuarios, #id)();
}

/// Cada envío a cocina.
@DataClassName('ComandaFila')
class Comandas extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get ordenId => integer().references(Ordenes, #id)();

  /// Envío 1, 2, … dentro de la orden.
  IntColumn get envio => integer()();
  DateTimeColumn get creada => dateTime()();
  DateTimeColumn get impresa => dateTime().nullable()();
  TextColumn get error => text().nullable()();
  DateTimeColumn get lista => dateTime().nullable()();
}

@DataClassName('Pago')
class Pagos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get ordenId => integer().references(Ordenes, #id)();
  IntColumn get turnoId => integer().references(Turnos, #id)();
  TextColumn get metodo => textEnum<MetodoPago>()();

  /// Lo que se abona a la cuenta.
  IntColumn get monto => integer()();

  /// Efectivo: lo que entregó el cliente y el cambio.
  IntColumn get recibido => integer().nullable()();
  IntColumn get cambio => integer().nullable()();
  TextColumn get referencia => text().nullable()();
  TextColumn get fotoRuta => text().nullable()();
  DateTimeColumn get fecha => dateTime()();
  IntColumn get usuarioId => integer().references(Usuarios, #id)();
}
