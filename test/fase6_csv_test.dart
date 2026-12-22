import 'package:al_barril_keimy/servicios/exportar_csv.dart';
import 'package:flutter_test/flutter_test.dart';

import 'ayudas/demo.dart';

void main() {
  test('el CSV del turno trae una fila por orden cobrada', () async {
    final s = await serviciosDemo(escena: Escena.cierre);
    addTearDown(s.cerrar);
    final turno = (await s.ordenes.turnoAbierto())!;
    final filas = await s.turnos.ventasDetalladas([turno.id]);
    expect(filas, hasLength(38));
    expect(filas.fold(0, (t, f) => t + f.total), 1284000);
    expect(filas.fold(0, (t, f) => t + f.efectivo), 742000);
    expect(filas.fold(0, (t, f) => t + f.nequi), 398000);
    expect(filas.fold(0, (t, f) => t + f.qr), 144000);

    final csv = ExportarCsv.ventas(filas);
    // El BOM va primero para que Excel lea las tildes.
    expect(csv.codeUnitAt(0), 0xFEFF);
    final renglones = csv.substring(1).trim().split('\n');
    expect(renglones, hasLength(39));
    expect(renglones.first, startsWith('Fecha;Hora;Turno;Orden'));
    // Cobrada a las 6:10 p. m. del 19 de diciembre, turno 2.
    expect(renglones[1], startsWith('2026-12-19;18:10;2;'));
  });

  test('los campos con «;» o comillas van entre comillas', () {
    final csv = ExportarCsv.ventas([
      FilaVenta(
        fecha: DateTime(2026, 12, 19, 20, 5),
        turno: 1,
        orden: 7,
        tipo: 'Mesa 3',
        mesero: 'Andrés',
        productos: '1 Picada "especial"; sin salsa',
        subtotal: 30000,
        domicilio: 0,
        propina: 3000,
        efectivo: 33000,
        nequi: 0,
        qr: 0,
        referencias: '',
      ),
    ]);
    expect(
      csv.trim().split('\n').last,
      '2026-12-19;20:05;1;7;Mesa 3;Andrés;'
      '"1 Picada ""especial""; sin salsa";30000;0;3000;33000;33000;0;0;',
    );
  });
}
