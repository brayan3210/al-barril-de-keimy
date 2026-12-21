/// Tiempo de una mesa como en el Figma: `38 min`, `1 h 05`.
String tiempoMesa(Duration d) {
  final minutos = d.inMinutes;
  if (minutos < 60) return '$minutos min';
  final horas = minutos ~/ 60;
  final resto = (minutos % 60).toString().padLeft(2, '0');
  return '$horas h $resto';
}

/// Hora corta en formato de Colombia: `6:02 p. m.`
String horaCorta(DateTime t) {
  final h12 = t.hour % 12 == 0 ? 12 : t.hour % 12;
  final mm = t.minute.toString().padLeft(2, '0');
  final sufijo = t.hour < 12 ? 'a. m.' : 'p. m.';
  return '$h12:$mm $sufijo';
}
