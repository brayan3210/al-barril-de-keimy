/// Pesos colombianos sin decimales y con punto de miles: 54000 → `$54.000`.
String cop(int valor) => '\$${miles(valor)}';

/// Solo el número con punto de miles: 54000 → `54.000`.
String miles(int valor) {
  final signo = valor < 0 ? '-' : '';
  final cifras = valor.abs().toString();
  final partes = <String>[];
  for (var fin = cifras.length; fin > 0; fin -= 3) {
    final inicio = fin - 3 < 0 ? 0 : fin - 3;
    partes.insert(0, cifras.substring(inicio, fin));
  }
  return '$signo${partes.join('.')}';
}
