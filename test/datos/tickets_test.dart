import 'package:al_barril_keimy/core/widgets/ticket_termico.dart';
import 'package:al_barril_keimy/servicios/impresion/escpos.dart';
import 'package:al_barril_keimy/servicios/impresion/texto_ticket.dart';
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
}
