import 'dart:convert';

import 'package:drift/drift.dart';

import '../../app/reloj.dart';
import '../../servicios/exportar_csv.dart';
import '../base/base_datos.dart';
import 'repo_ordenes.dart';

/// Ventas de un período (un turno, la semana, el mes o un rango).
class ResumenVentas {
  const ResumenVentas({
    required this.ventas,
    required this.cobradas,
    required this.anuladas,
    required this.porMedio,
    required this.porHora,
    required this.masVendidos,
  });

  static const vacio = ResumenVentas(
    ventas: 0,
    cobradas: 0,
    anuladas: 0,
    porMedio: {},
    porHora: [],
    masVendidos: [],
  );

  /// Lo cobrado (suma de los pagos).
  final int ventas;
  final int cobradas;
  final int anuladas;
  final Map<MetodoPago, int> porMedio;

  /// Ventas por hora en el orden del servicio (después de medianoche va al
  /// final): `(hora 0–23, valor)`.
  final List<(int, int)> porHora;

  /// Productos más vendidos: `(nombre, unidades)`.
  final List<(String, int)> masVendidos;

  /// Ticket promedio redondeado a $100.
  int get promedio =>
      cobradas == 0 ? 0 : (ventas / cobradas / 100).round() * 100;

  int medio(MetodoPago m) => porMedio[m] ?? 0;
}

/// Lo que ve el dueño al cerrar la caja (16).
class Caja {
  const Caja({
    required this.turno,
    required this.ventas,
    required this.efectivo,
    required this.abiertas,
  });

  final Turno turno;
  final int ventas;

  /// Lo cobrado en efectivo (también la parte en efectivo de un pago mixto).
  final int efectivo;

  /// Cuentas que siguen abiertas (no deja cerrar).
  final int abiertas;

  int get base => turno.base ?? 0;

  /// Efectivo esperado = base + lo cobrado en efectivo.
  int get esperado => base + efectivo;
}

/// Turnos, ventas y cierre de caja.
///
/// Reglas (recicladas de FoodTrack, docs/01): el turno no se cierra a
/// medianoche; un turno = un cierre con número; cerrado queda solo para
/// leer; no se cierra con cuentas abiertas; la base se registra una sola
/// vez; las diferencias no se borran (se cierra con nota o queda «Sin
/// justificar»).
class RepoTurnos {
  RepoTurnos(this.db, this.reloj, this.ordenes);

  final BaseDatos db;
  final Reloj reloj;
  final RepoOrdenes ordenes;

  /// Billetes que se cuentan en 16.
  static const billetes = [100000, 50000, 20000, 10000];

  Future<Turno?> turno(int id) =>
      (db.select(db.turnos)..where((t) => t.id.equals(id))).getSingleOrNull();

  /// El turno abierto o, si no hay, el último cerrado.
  Future<Turno?> actualOUltimo() async =>
      await ordenes.turnoAbierto() ??
      await (db.select(db.turnos)
            ..orderBy([
              (t) =>
                  OrderingTerm(expression: t.numero, mode: OrderingMode.desc),
            ])
            ..limit(1))
          .getSingleOrNull();

  Stream<Turno?> verActualOUltimo() =>
      vigilarBase(db, [db.turnos], actualOUltimo);

  /// El turno del mismo día de la semana anterior (para comparar).
  Future<Turno?> semanaAnterior(Turno t) async {
    final dia = DateTime(
      t.apertura.year,
      t.apertura.month,
      t.apertura.day,
    ).subtract(const Duration(days: 7));
    return (db.select(db.turnos)
          ..where(
            (x) =>
                x.apertura.isBiggerOrEqualValue(dia) &
                x.apertura.isSmallerThanValue(dia.add(const Duration(days: 1))),
          )
          ..limit(1))
        .getSingleOrNull();
  }

  /// Turnos que abrieron entre [desde] (incluido) y [hasta] (excluido).
  Future<List<int>> turnosEntre(DateTime desde, DateTime hasta) async {
    final filas =
        await (db.select(db.turnos)..where(
              (t) =>
                  t.apertura.isBiggerOrEqualValue(desde) &
                  t.apertura.isSmallerThanValue(hasta),
            ))
            .get();
    return [for (final t in filas) t.id];
  }

  Stream<ResumenVentas> verResumen(List<int> turnos) => vigilarBase(db, [
    db.pagos,
    db.ordenes,
    db.ordenItems,
    db.anulaciones,
  ], () => resumen(turnos));

  /// Ventas, órdenes, medios, horas y más vendidos de [turnos].
  Future<ResumenVentas> resumen(List<int> turnos) async {
    if (turnos.isEmpty) return ResumenVentas.vacio;
    final pagos = await (db.select(
      db.pagos,
    )..where((p) => p.turnoId.isIn(turnos))).get();
    final ordenesTurno = await (db.select(
      db.ordenes,
    )..where((o) => o.turnoId.isIn(turnos))).get();
    final cobradas = [
      for (final o in ordenesTurno)
        if (o.estado == EstadoOrden.cobrada) o,
    ];
    final anuladas = ordenesTurno
        .where((o) => o.estado == EstadoOrden.anulada)
        .length;

    final porMedio = <MetodoPago, int>{};
    final porHora = <int, int>{};
    var ventas = 0;
    for (final p in pagos) {
      ventas += p.monto;
      porMedio[p.metodo] = (porMedio[p.metodo] ?? 0) + p.monto;
      porHora[p.fecha.hour] = (porHora[p.fecha.hour] ?? 0) + p.monto;
    }
    // Orden del servicio: desde la hora de apertura más temprana; lo de
    // después de medianoche va al final.
    final aperturas = await (db.select(
      db.turnos,
    )..where((t) => t.id.isIn(turnos))).get();
    final inicio = aperturas
        .map((t) => t.apertura.hour)
        .reduce((a, b) => a < b ? a : b);
    final horas = porHora.keys.toList()
      ..sort((a, b) => ((a - inicio) % 24).compareTo((b - inicio) % 24));

    // Más vendidos: unidades vigentes de las órdenes cobradas.
    final unidades = <String, int>{};
    for (final o in cobradas) {
      final orden = await ordenes.orden(o.id);
      for (final l in orden!.lineas) {
        unidades[l.nombre] = (unidades[l.nombre] ?? 0) + l.cantidad;
      }
    }
    final top = unidades.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return ResumenVentas(
      ventas: ventas,
      cobradas: cobradas.length,
      anuladas: anuladas,
      porMedio: porMedio,
      porHora: [for (final h in horas) (h, porHora[h]!)],
      masVendidos: [for (final e in top.take(3)) (e.key, e.value)],
    );
  }

  Stream<Caja?> verCaja() =>
      vigilarBase(db, [db.turnos, db.pagos, db.ordenes], caja);

  /// La caja del turno abierto (`null` si no hay turno abierto).
  Future<Caja?> caja() async {
    final t = await ordenes.turnoAbierto();
    if (t == null) return null;
    final pagos = await (db.select(
      db.pagos,
    )..where((p) => p.turnoId.equals(t.id))).get();
    final abiertas =
        await (db.select(db.ordenes)..where(
              (o) =>
                  o.turnoId.equals(t.id) &
                  o.estado.equalsValue(EstadoOrden.abierta),
            ))
            .get();
    return Caja(
      turno: t,
      ventas: pagos.fold(0, (s, p) => s + p.monto),
      efectivo: pagos
          .where((p) => p.metodo == MetodoPago.efectivo)
          .fold(0, (s, p) => s + p.monto),
      abiertas: abiertas.length,
    );
  }

  /// La base de caja se registra una sola vez por turno.
  Future<void> registrarBase(int turnoId, int base) async {
    final t = (await turno(turnoId))!;
    if (t.base != null) {
      throw const OperacionInvalida('La base de este turno ya se registró.');
    }
    if (base < 0) {
      throw const OperacionInvalida('La base no puede ser negativa.');
    }
    await (db.update(db.turnos)..where((x) => x.id.equals(turnoId))).write(
      TurnosCompanion(base: Value(base)),
    );
  }

  /// Cierra el turno con lo contado. No deja cerrar con cuentas abiertas ni
  /// sin base. Devuelve el turno cerrado.
  Future<Turno> cerrar({
    required Map<int, int> conteo,
    required int monedas,
    required String nota,
    required int usuarioId,
  }) {
    return db.transaction(() async {
      final c = await caja();
      if (c == null) throw const OperacionInvalida('No hay turno abierto.');
      if (c.abiertas > 0) {
        throw OperacionInvalida(
          c.abiertas == 1
              ? 'Queda 1 cuenta abierta: cóbrala antes de cerrar.'
              : 'Quedan ${c.abiertas} cuentas abiertas: cóbralas antes de '
                    'cerrar.',
        );
      }
      if (c.turno.base == null) {
        throw const OperacionInvalida('Registra la base de caja del turno.');
      }
      final contado =
          monedas + conteo.entries.fold<int>(0, (s, e) => s + e.key * e.value);
      await (db.update(db.turnos)..where((t) => t.id.equals(c.turno.id))).write(
        TurnosCompanion(
          cierre: Value(reloj.ahora()),
          contado: Value(contado),
          conteo: Value(
            jsonEncode({for (final e in conteo.entries) '${e.key}': e.value}),
          ),
          monedas: Value(monedas),
          nota: Value(nota.trim().isEmpty ? null : nota.trim()),
          cerradoPor: Value(usuarioId),
        ),
      );
      return (await turno(c.turno.id))!;
    });
  }

  /// Órdenes cobradas de [turnos], una fila por orden (para el CSV).
  Future<List<FilaVenta>> ventasDetalladas(List<int> turnos) async {
    if (turnos.isEmpty) return const [];
    final filas =
        await (db.select(db.ordenes)
              ..where(
                (o) =>
                    o.turnoId.isIn(turnos) &
                    o.estado.equalsValue(EstadoOrden.cobrada),
              )
              ..orderBy([(o) => OrderingTerm(expression: o.cerrada)]))
            .get();
    final numeros = {
      for (final t in await (db.select(
        db.turnos,
      )..where((t) => t.id.isIn(turnos))).get())
        t.id: t.numero,
    };
    return [
      for (final f in filas)
        if (await ordenes.orden(f.id) case final o?)
          FilaVenta(
            fecha: o.cerrada ?? o.abierta,
            turno: numeros[f.turnoId] ?? 0,
            orden: o.numero,
            tipo: switch (o.tipo) {
              TipoOrden.mesa => 'Mesa ${o.mesa}',
              TipoOrden.paraLlevar => 'Para llevar',
              TipoOrden.domicilio => 'Domicilio',
            },
            mesero: o.mesero,
            productos: [for (final l in o.lineas) '${l.cantidad} ${l.nombre}']
                .join(', '),
            subtotal: o.subtotal,
            domicilio: o.valorDomicilio,
            propina: o.propina,
            efectivo: _suma(o.pagos, MetodoPago.efectivo),
            nequi: _suma(o.pagos, MetodoPago.nequi),
            qr: _suma(o.pagos, MetodoPago.qr),
            referencias: [
              for (final p in o.pagos)
                if (p.referencia != null) p.referencia!,
            ].join(', '),
          ),
    ];
  }

  static int _suma(List<Pago> pagos, MetodoPago m) =>
      pagos.where((p) => p.metodo == m).fold(0, (s, p) => s + p.monto);

  /// Anota cómo terminó el respaldo del cierre (sale en el ticket).
  Future<void> anotarRespaldo(int turnoId, String estado) =>
      (db.update(db.turnos)..where((t) => t.id.equals(turnoId))).write(
        TurnosCompanion(respaldo: Value(estado)),
      );

  /// Insumos en el mínimo o por debajo (para el ticket de cierre).
  Future<int> stockBajo() async {
    final insumos =
        await (db.select(db.insumos)..where(
              (i) => i.activo.equals(true) & i.minimo.isBiggerThanValue(0),
            ))
            .get();
    return insumos.where((i) => i.stock <= i.minimo).length;
  }
}
