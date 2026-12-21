import 'package:al_barril_keimy/core/formato/dinero.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('pesos con punto de miles', () {
    expect(cop(0), r'$0');
    expect(cop(950), r'$950');
    expect(cop(3000), r'$3.000');
    expect(cop(54000), r'$54.000');
    expect(cop(1250000), r'$1.250.000');
    expect(miles(-18000), '-18.000');
  });
}
