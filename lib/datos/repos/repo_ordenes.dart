import 'dart:convert';

import 'package:drift/drift.dart';

import '../../app/reloj.dart';
import '../base/base_datos.dart';
import '../modelos.dart';
import 'repo_ajustes.dart';

/// Lo que se ve en 02 · Mesas.
class Plano {
  const Plano({
    required this.mesas,
    required this.paraLlevar,
    required this.domicilios,
    this.apertura,
  });

  final List<Mesa> mesas;
  final List<Orden> paraLlevar;
  final List<Orden> domicilios;

  /// Hora en que abrió el turno (`null` si no hay turno abierto).
  final DateTime? apertura;
}

/// Datos de una orden que aún no existe (se crea con el primer producto).
class BorradorOrden {
  const BorradorOrden({
    required this.tipo,
    this.mesa,
    this.cliente,
    this.telefono,
    this.direccion,
    this.valorDomicilio = 0,
  });

  final TipoOrden tipo;
  final int? mesa;
  final String? cliente;
  final String? telefono;
  final String? direccion;
  final int valorDomicilio;
}

/// Quitar más de lo que hay o anular sin motivo.
class OperacionInvalida implements Exception {
  const OperacionInvalida(this.mensaje);
  final String mensaje;

  @override
  String toString() => mensaje;
}

/// Órdenes, ítems, anulaciones y comandas.
///
/// Reglas (recicladas de FoodTrack, docs/01):
/// - El turno nace con la primera orden.
/// - Lo que no se ha enviado a cocina se puede quitar; lo enviado solo se
///   anula con motivo y queda registrado.
/// - Una orden con todo anulado y sin pagos queda anulada y libera la mesa.
class RepoOrdenes {
  RepoOrdenes(this.db, this.reloj, this.ajustes);

  final BaseDatos db;
  final Reloj reloj;
  final RepoAjustes ajustes;

  // ── Turno ──────────────────────────────────────────────────────────────

  Future<Turno?> turnoAbierto() =>
      (db.select(db.turnos)..where((t) => t.cierre.isNull())).getSingleOrNull();

  Stream<Turno?> verTurnoAbierto() => (db.select(
    db.turnos,
  )..where((t) => t.cierre.isNull())).watchSingleOrNull();

  /// El turno abierto, o uno nuevo con la hora actual.
  Future<Turno> asegurarTurno() async {
    final abierto = await turnoAbierto();
    if (abierto != null) return abierto;
    final ultimo = await (db.selectOnly(
      db.turnos,
    )..addColumns([db.turnos.numero.max()])).getSingle();
    final numero = (ultimo.read(db.turnos.numero.max()) ?? 0) + 1;
    final id = await db
        .into(db.turnos)
        .insert(
          TurnosCompanion.insert(numero: numero, apertura: reloj.ahora()),
        );
    return (db.select(db.turnos)..where((t) => t.id.equals(id))).getSingle();
  }

  // ── Plano de mesas ─────────────────────────────────────────────────────

  Stream<Plano> verPlano() => vigilar([
    db.ordenes,
    db.ordenItems,
    db.anulaciones,
    db.pagos,
    db.ajustes,
    db.turnos,
  ], plano);

  Future<Plano> plano() async {
    final abiertas = await ordenesAbiertas();
    final n = await ajustes.entero(Clave.numeroMesas);
    final porMesa = {
      for (final o in abiertas)
        if (o.tipo == TipoOrden.mesa && o.mesa != null) o.mesa!: o,
    };
    final ultima = [n, ...porMesa.keys].reduce((a, b) => a > b ? a : b);
    final mesas = [
      for (var m = 1; m <= ultima; m++)
        if (porMesa[m] case final o?)
          Mesa(
            numero: m,
            estado: o.porCobrar || o.pagado > 0
                ? EstadoMesa.porCobrar
                : EstadoMesa.ocupada,
            total: o.total,
            tiempo: o.duracion,
            ordenId: o.id,
          )
        else if (m <= n)
          Mesa(numero: m),
    ];
    final turno = await turnoAbierto();
    return Plano(
      mesas: mesas,
      paraLlevar: [
        for (final o in abiertas)
          if (o.tipo == TipoOrden.paraLlevar) o,
      ],
      domicilios: [
        for (final o in abiertas)
          if (o.tipo == TipoOrden.domicilio) o,
      ],
      apertura: turno?.apertura,
    );
  }

  Future<List<Orden>> ordenesAbiertas() async {
    final filas =
        await (db.select(db.ordenes)
              ..where((o) => o.estado.equalsValue(EstadoOrden.abierta))
              ..orderBy([(o) => OrderingTerm(expression: o.numero)]))
            .get();
    return [for (final f in filas) await _armar(f)];
  }

  Future<int?> ordenAbiertaDeMesa(int mesa) async {
    final f =
        await (db.select(db.ordenes)..where(
              (o) =>
                  o.estado.equalsValue(EstadoOrden.abierta) &
                  o.tipo.equalsValue(TipoOrden.mesa) &
                  o.mesa.equals(mesa),
            ))
            .getSingleOrNull();
    return f?.id;
  }

  // ── Orden ──────────────────────────────────────────────────────────────

  Future<int> crearOrden(BorradorOrden b, {required int meseroId}) {
    return db.transaction(() async {
      if (b.tipo == TipoOrden.mesa) {
        final ya = await ordenAbiertaDeMesa(b.mesa!);
        if (ya != null) return ya;
      }
      final turno = await asegurarTurno();
      final ultimo = await (db.selectOnly(
        db.ordenes,
      )..addColumns([db.ordenes.numero.max()])).getSingle();
      final numero = (ultimo.read(db.ordenes.numero.max()) ?? 0) + 1;
      String? limpio(String? t) =>
          (t == null || t.trim().isEmpty) ? null : t.trim();
      return db
          .into(db.ordenes)
          .insert(
            OrdenesCompanion.insert(
              numero: numero,
              turnoId: turno.id,
              tipo: b.tipo,
              mesa: Value(b.mesa),
              cliente: Value(limpio(b.cliente)),
              telefono: Value(limpio(b.telefono)),
              direccion: Value(limpio(b.direccion)),
              valorDomicilio: Value(
                b.tipo == TipoOrden.domicilio ? b.valorDomicilio : 0,
              ),
              meseroId: meseroId,
              creada: reloj.ahora(),
            ),
          );
    });
  }

  Stream<Orden?> verOrden(int id) => vigilar([
    db.ordenes,
    db.ordenItems,
    db.anulaciones,
    db.comandas,
    db.pagos,
  ], () => orden(id));

  Future<Orden?> orden(int id) async {
    final f = await (db.select(
      db.ordenes,
    )..where((o) => o.id.equals(id))).getSingleOrNull();
    return f == null ? null : _armar(f);
  }

  // ── Pagos ──────────────────────────────────────────────────────────────

  /// Registra un pago. La cuenta se cierra (orden cobrada, mesa libre)
  /// solo cuando los pagos suman el total; antes queda como abono (pago
  /// mixto o cuenta dividida). Devuelve `true` si quedó pagada.
  Future<bool> registrarPago(
    int ordenId, {
    required MetodoPago metodo,
    required int monto,
    required int usuarioId,
    int? recibido,
    String? referencia,
    String? fotoRuta,
  }) {
    return db.transaction(() async {
      final o = (await orden(ordenId))!;
      if (o.estado != EstadoOrden.abierta) {
        throw const OperacionInvalida('Esta cuenta ya está cerrada.');
      }
      if (monto <= 0 || monto > o.restante) {
        throw OperacionInvalida(
          'El pago debe ser de \$1 a lo que falta (${o.restante}).',
        );
      }
      final turno = await asegurarTurno();
      final efectivo = metodo == MetodoPago.efectivo;
      final entregado = recibido ?? monto;
      final cambio = entregado > monto ? entregado - monto : 0;
      await db
          .into(db.pagos)
          .insert(
            PagosCompanion.insert(
              ordenId: ordenId,
              turnoId: turno.id,
              metodo: metodo,
              monto: monto,
              recibido: Value(efectivo ? entregado : null),
              cambio: Value(efectivo ? cambio : null),
              referencia: Value(
                (referencia == null || referencia.trim().isEmpty)
                    ? null
                    : referencia.trim(),
              ),
              fotoRuta: Value(fotoRuta),
              fecha: reloj.ahora(),
              usuarioId: usuarioId,
            ),
          );
      final pagada = monto == o.restante;
      await (db.update(db.ordenes)..where((x) => x.id.equals(ordenId))).write(
        OrdenesCompanion(
          porCobrar: const Value(true),
          estado: pagada
              ? const Value(EstadoOrden.cobrada)
              : const Value.absent(),
          cerrada: pagada ? Value(reloj.ahora()) : const Value.absent(),
        ),
      );
      return pagada;
    });
  }

  Future<List<Pago>> pagosDe(int ordenId) =>
      (db.select(db.pagos)
            ..where((p) => p.ordenId.equals(ordenId))
            ..orderBy([(p) => OrderingTerm(expression: p.id)]))
          .get();

  /// Propina voluntaria que se suma al total.
  Future<void> ponerPropina(int ordenId, int propina) =>
      (db.update(db.ordenes)..where((o) => o.id.equals(ordenId))).write(
        OrdenesCompanion(propina: Value(propina)),
      );

  /// El cliente pidió la cuenta: la mesa pasa a «Por cobrar».
  Future<void> marcarPorCobrar(int ordenId) =>
      (db.update(db.ordenes)..where((o) => o.id.equals(ordenId))).write(
        const OrdenesCompanion(porCobrar: Value(true)),
      );

  // ── Ítems ──────────────────────────────────────────────────────────────

  /// Suma [cantidad] del producto a lo que aún no se ha enviado (mismas
  /// notas) o crea un ítem nuevo con el precio de hoy.
  Future<void> agregar(
    int ordenId,
    Producto p, {
    int cantidad = 1,
    List<String> notas = const [],
  }) {
    return db.transaction(() async {
      final notasJson = jsonEncode(notas);
      final igual =
          await (db.select(db.ordenItems)..where(
                (i) =>
                    i.ordenId.equals(ordenId) &
                    i.productoId.equals(p.id) &
                    i.comandaId.isNull() &
                    i.notas.equals(notasJson),
              ))
              .getSingleOrNull();
      if (igual != null) {
        await (db.update(
          db.ordenItems,
        )..where((i) => i.id.equals(igual.id))).write(
          OrdenItemsCompanion(cantidad: Value(igual.cantidad + cantidad)),
        );
      } else {
        await db
            .into(db.ordenItems)
            .insert(
              OrdenItemsCompanion.insert(
                ordenId: ordenId,
                productoId: p.id,
                nombre: p.nombre,
                precio: p.precio,
                cantidad: cantidad,
                notas: Value(notasJson),
                creado: reloj.ahora(),
              ),
            );
      }
      await _quitarPorCobrar(ordenId);
    });
  }

  /// Quita una unidad del producto entre lo que aún no se envía (el ítem
  /// más reciente primero). Si la orden queda sin nada, se borra: nunca
  /// tuvo venta.
  Future<bool> quitarUno(int ordenId, int productoId) {
    return db.transaction(() async {
      final item =
          await (db.select(db.ordenItems)
                ..where(
                  (i) =>
                      i.ordenId.equals(ordenId) &
                      i.productoId.equals(productoId) &
                      i.comandaId.isNull(),
                )
                ..orderBy([
                  (i) =>
                      OrderingTerm(expression: i.id, mode: OrderingMode.desc),
                ])
                ..limit(1))
              .getSingleOrNull();
      if (item == null) return false;
      if (item.cantidad > 1) {
        await (db.update(db.ordenItems)..where((i) => i.id.equals(item.id)))
            .write(OrdenItemsCompanion(cantidad: Value(item.cantidad - 1)));
      } else {
        await (db.delete(
          db.ordenItems,
        )..where((i) => i.id.equals(item.id))).go();
      }
      await _borrarSiVacia(ordenId);
      return true;
    });
  }

  /// Cambia cantidad y notas de un ítem que aún no se envía (04).
  Future<void> editarNuevo(
    int itemId, {
    required int cantidad,
    required List<String> notas,
  }) =>
      (db.update(
        db.ordenItems,
      )..where((i) => i.id.equals(itemId) & i.comandaId.isNull())).write(
        OrdenItemsCompanion(
          cantidad: Value(cantidad),
          notas: Value(jsonEncode(notas)),
        ),
      );

  /// Cambia las notas de un ítem que aún no se envía.
  Future<void> ponerNotas(int itemId, List<String> notas) =>
      (db.update(db.ordenItems)
            ..where((i) => i.id.equals(itemId) & i.comandaId.isNull()))
          .write(OrdenItemsCompanion(notas: Value(jsonEncode(notas))));

  /// Anula [cantidad] de un ítem ya enviado a cocina. El motivo es
  /// obligatorio y el ítem no se borra.
  Future<void> anular(
    int itemId,
    int cantidad,
    String motivo, {
    required int usuarioId,
  }) {
    return db.transaction(() async {
      if (motivo.trim().isEmpty) {
        throw const OperacionInvalida('Escribe por qué se quita.');
      }
      final item = await (db.select(
        db.ordenItems,
      )..where((i) => i.id.equals(itemId))).getSingle();
      final vigentes = item.cantidad - await _anuladas(itemId);
      if (cantidad < 1 || cantidad > vigentes) {
        throw const OperacionInvalida('No hay tantas unidades para quitar.');
      }
      final o = (await orden(item.ordenId))!;
      if (o.total - item.precio * cantidad < o.pagado) {
        throw const OperacionInvalida(
          'La cuenta ya tiene pagos por más de lo que quedaría.',
        );
      }
      await db
          .into(db.anulaciones)
          .insert(
            AnulacionesCompanion.insert(
              itemId: itemId,
              cantidad: cantidad,
              motivo: motivo.trim(),
              fecha: reloj.ahora(),
              usuarioId: usuarioId,
            ),
          );
      await alAnular(item, cantidad);
      // Todo anulado y sin pagos: la orden no fue venta y la mesa queda libre.
      final despues = (await orden(item.ordenId))!;
      if (despues.lineas.isEmpty && despues.pagado == 0) {
        await (db.update(
          db.ordenes,
        )..where((x) => x.id.equals(item.ordenId))).write(
          OrdenesCompanion(
            estado: const Value(EstadoOrden.anulada),
            cerrada: Value(reloj.ahora()),
          ),
        );
      }
    });
  }

  /// Gancho para devolver insumos al inventario (fase 5).
  Future<void> Function(ItemFila item, int cantidad) alAnular = (_, _) async {};

  /// Gancho para descontar insumos al enviar a cocina (fase 5).
  Future<void> Function(List<ItemFila> items) alEnviar = (_) async {};

  // ── Comandas ───────────────────────────────────────────────────────────

  /// Manda a cocina todo lo nuevo de la orden: crea la comanda con el
  /// siguiente número de envío.
  Future<int> enviarACocina(int ordenId) {
    return db.transaction(() async {
      final nuevos = await (db.select(
        db.ordenItems,
      )..where((i) => i.ordenId.equals(ordenId) & i.comandaId.isNull())).get();
      if (nuevos.isEmpty) {
        throw const OperacionInvalida('No hay productos nuevos.');
      }
      final previas = await (db.select(
        db.comandas,
      )..where((c) => c.ordenId.equals(ordenId))).get();
      final id = await db
          .into(db.comandas)
          .insert(
            ComandasCompanion.insert(
              ordenId: ordenId,
              envio: previas.length + 1,
              creada: reloj.ahora(),
            ),
          );
      await (db.update(db.ordenItems)
            ..where((i) => i.ordenId.equals(ordenId) & i.comandaId.isNull()))
          .write(OrdenItemsCompanion(comandaId: Value(id)));
      await alEnviar(nuevos);
      return id;
    });
  }

  /// Comandas del turno abierto, las más viejas primero.
  Stream<List<Comanda>> verComandas() => vigilar([
    db.comandas,
    db.ordenItems,
    db.anulaciones,
    db.ordenes,
    db.turnos,
  ], comandasDelTurno);

  Future<List<Comanda>> comandasDelTurno() async {
    final turno = await turnoAbierto();
    if (turno == null) return const [];
    final q =
        db.select(db.comandas).join([
            innerJoin(db.ordenes, db.ordenes.id.equalsExp(db.comandas.ordenId)),
          ])
          ..where(db.ordenes.turnoId.equals(turno.id))
          ..orderBy([OrderingTerm(expression: db.comandas.creada)]);
    final filas = await q.get();
    return [
      for (final f in filas)
        await _armarComanda(f.readTable(db.comandas), f.readTable(db.ordenes)),
    ];
  }

  Future<Comanda?> comanda(int id) async {
    final c = await (db.select(
      db.comandas,
    )..where((x) => x.id.equals(id))).getSingleOrNull();
    if (c == null) return null;
    final o = await (db.select(
      db.ordenes,
    )..where((x) => x.id.equals(c.ordenId))).getSingle();
    return _armarComanda(c, o);
  }

  Future<void> marcarImpresa(int comandaId) =>
      (db.update(db.comandas)..where((c) => c.id.equals(comandaId))).write(
        ComandasCompanion(
          impresa: Value(reloj.ahora()),
          error: const Value(null),
        ),
      );

  Future<void> marcarError(int comandaId, String error) =>
      (db.update(db.comandas)..where((c) => c.id.equals(comandaId))).write(
        ComandasCompanion(error: Value(error)),
      );

  Future<void> marcarLista(int comandaId, {bool lista = true}) =>
      (db.update(db.comandas)..where((c) => c.id.equals(comandaId))).write(
        ComandasCompanion(lista: Value(lista ? reloj.ahora() : null)),
      );

  // ── Armado de modelos ──────────────────────────────────────────────────

  Future<int> _anuladas(int itemId) async {
    final suma = db.anulaciones.cantidad.sum();
    final fila =
        await (db.selectOnly(db.anulaciones)
              ..addColumns([suma])
              ..where(db.anulaciones.itemId.equals(itemId)))
            .getSingle();
    return fila.read(suma) ?? 0;
  }

  Future<List<LineaOrden>> _lineas(
    List<ItemFila> items,
    Map<int, ComandaFila> comandas,
  ) async {
    final lineas = <LineaOrden>[];
    for (final i in items) {
      final cantidad = i.cantidad - await _anuladas(i.id);
      if (cantidad <= 0) continue;
      final c = comandas[i.comandaId];
      lineas.add(
        LineaOrden(
          itemId: i.id,
          productoId: i.productoId,
          nombre: i.nombre,
          precio: i.precio,
          cantidad: cantidad,
          notas: [for (final n in jsonDecode(i.notas) as List) n as String],
          enviada: c?.creada,
          envio: c?.envio,
        ),
      );
    }
    return lineas;
  }

  Future<Orden> _armar(OrdenFila f) async {
    final items =
        await (db.select(db.ordenItems)
              ..where((i) => i.ordenId.equals(f.id))
              ..orderBy([(i) => OrderingTerm(expression: i.id)]))
            .get();
    final comandas = {
      for (final c in await (db.select(
        db.comandas,
      )..where((c) => c.ordenId.equals(f.id))).get())
        c.id: c,
    };
    final pagos = await pagosDe(f.id);
    final mesero = await (db.select(
      db.usuarios,
    )..where((u) => u.id.equals(f.meseroId))).getSingle();
    final fin = f.cerrada ?? reloj.ahora();
    return Orden(
      id: f.id,
      numero: f.numero,
      tipo: f.tipo,
      mesa: f.mesa,
      cliente: f.cliente,
      telefono: f.telefono,
      direccion: f.direccion,
      valorDomicilio: f.valorDomicilio,
      propina: f.propina,
      personas: f.personas,
      mesero: mesero.nombre,
      abierta: f.creada,
      duracion: fin.difference(f.creada),
      envios: comandas.length,
      lineas: await _lineas(items, comandas),
      pagado: pagos.fold(0, (s, p) => s + p.monto),
      pagos: pagos,
      cerrada: f.cerrada,
      porCobrar: f.porCobrar,
      estado: f.estado,
    );
  }

  Future<Comanda> _armarComanda(ComandaFila c, OrdenFila o) async {
    final items =
        await (db.select(db.ordenItems)
              ..where((i) => i.comandaId.equals(c.id))
              ..orderBy([(i) => OrderingTerm(expression: i.id)]))
            .get();
    final mesero = await (db.select(
      db.usuarios,
    )..where((u) => u.id.equals(o.meseroId))).getSingle();
    final codigo = '#${o.numero.toString().padLeft(4, '0')}';
    final envio = c.envio > 1 ? ' · ENVÍO #${c.envio}' : '';
    final titulo = switch (o.tipo) {
      TipoOrden.mesa => 'MESA ${o.mesa} · ENVÍO #${c.envio}',
      TipoOrden.paraLlevar => 'PARA LLEVAR $codigo$envio',
      TipoOrden.domicilio => 'DOMICILIO $codigo$envio',
    };
    final responsable = o.tipo != TipoOrden.mesa && o.cliente != null
        ? 'Cliente: ${o.cliente!.split(' ').first}'
        : 'Mesero: ${mesero.nombre}';
    return Comanda(
      id: c.id,
      ordenId: o.id,
      envio: c.envio,
      titulo: titulo,
      responsable: responsable,
      espera: (c.lista ?? reloj.ahora()).difference(c.creada),
      creada: c.creada,
      lineas: await _lineas(items, {c.id: c}),
      impresa: c.impresa,
      lista: c.lista,
    );
  }

  Future<void> _quitarPorCobrar(int ordenId) =>
      (db.update(db.ordenes)..where((o) => o.id.equals(ordenId))).write(
        const OrdenesCompanion(porCobrar: Value(false)),
      );

  Future<void> _borrarSiVacia(int ordenId) async {
    final quedan = await (db.select(
      db.ordenItems,
    )..where((i) => i.ordenId.equals(ordenId))).get();
    if (quedan.isNotEmpty) return;
    await (db.delete(db.ordenes)..where((o) => o.id.equals(ordenId))).go();
  }

  /// Recalcula con cada cambio en [tablas].
  Stream<T> vigilar<T>(List<TableInfo> tablas, Future<T> Function() cargar) =>
      vigilarBase(db, tablas, cargar);
}

/// Un stream que entrega [cargar] al empezar y cada vez que cambia alguna
/// de [tablas].
Stream<T> vigilarBase<T>(
  BaseDatos db,
  List<TableInfo> tablas,
  Future<T> Function() cargar,
) async* {
  yield await cargar();
  await for (final _ in db.tableUpdates(TableUpdateQuery.onAllTables(tablas))) {
    yield await cargar();
  }
}
