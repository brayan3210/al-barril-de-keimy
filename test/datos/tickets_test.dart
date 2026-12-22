import 'package:al_barril_keimy/core/widgets/ticket_termico.dart';
import 'package:al_barril_keimy/servicios/impresion/escpos.dart';
import 'package:al_barril_keimy/servicios/impresion/texto_ticket.dart';
import 'package:al_barril_keimy/servicios/impresion/tickets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('los renglones del ticket se arman como en el Figma', () {
    expect(
      TextoTicket.fila('Orden #0142', '19/12 7:12 p.m.'),
      'Orden #0142      19/12 7:12 p.m.',
    );
    expect(TextoTicket.partir('1 HAMBURGUESA AL BARRIL', 16, sangria: '  '), [
      '1 HAMBURGUESA',
      '  AL BARRIL',
    ]);
    expect(TextoTicket.compactar('1 COCA-COLA 1,5 L', 16), '1 COCA-COLA 1,5L');
    expect(
      TextoTicket.acortar('Hamburguesa al barril', 19),
      'Hamburguesa barril',
    );
    expect(TextoTicket.sinTildes('Águila · Andrés'), 'Aguila · Andres');
  });

  test('ESC/POS: inicia, usa PC850, estilos y corta', () {
    final b = Escpos.armar(const [
      LineaTicket('HOLA · 1', EstiloTicket.grande),
    ]);
    expect(b.sublist(0, 5), [0x1B, 0x40, 0x1B, 0x74, 2]);
    // Doble alto y ancho + negrilla.
    expect(b.sublist(5, 11), [0x1D, 0x21, 0x11, 0x1B, 0x45, 1]);
    // «·» en PC850 es 0xFA.
    expect(b.contains(0xFA), isTrue);
    expect(b.sublist(b.length - 4), [0x1D, 0x56, 0x42, 0x00]);
    // Sin corte, termina en los tres saltos de línea.
    final sinCorte = Escpos.armar(const [LineaTicket('x')], corte: false);
    expect(sinCorte.sublist(sinCorte.length - 3), [0x0A, 0x0A, 0x0A]);
    // Dos copias = el doble de bytes.
    final dos = Escpos.armar(const [LineaTicket('x')], copias: 2);
    expect(dos.length, Escpos.armar(const [LineaTicket('x')]).length * 2);
  });

  test('el cierre lleva la nota o «Sin justificar»', () {
    List<String> cierre({String? nota, int contado = 840000}) => [
      for (final l in Tickets.cierre(
        negocio: 'Al Barril de Keimy',
        cerro: 'Keimy',
        apertura: DateTime(2026, 12, 19, 18, 2),
        cierre: DateTime(2026, 12, 20, 0, 4),
        cobradas: 38,
        anuladas: 1,
        promedio: 33800,
        efectivo: 742000,
        nequi: 398000,
        qr: 144000,
        base: 100000,
        contado: contado,
        nota: nota,
        masVendidos: const [('Águila', 52)],
        stockBajo: 3,
        respaldo: 'OK 12:04 a.m.',
      ))
        l.texto,
    ];
    final sinNota = cierre();
    expect(sinNota, contains('DIFERENCIA                -2.000'));
    expect(sinNota, contains('Sin justificar'));
    expect(sinNota, contains('Sab 19/12/2026             Keimy'));
    expect(sinNota, contains('Respaldo Drive     OK 12:04 a.m.'));
    expect(cierre(nota: 'Vuelto mal'), contains('Nota: Vuelto mal'));
    expect(cierre(contado: 842000), isNot(contains('Sin justificar')));
  });
}
