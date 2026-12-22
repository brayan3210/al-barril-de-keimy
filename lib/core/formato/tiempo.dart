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

const _diasLargos = [
  'Lunes',
  'Martes',
  'Miércoles',
  'Jueves',
  'Viernes',
  'Sábado',
  'Domingo',
];
const _meses = [
  'ene',
  'feb',
  'mar',
  'abr',
  'may',
  'jun',
  'jul',
  'ago',
  'sep',
  'oct',
  'nov',
  'dic',
];
const _mesesLargos = [
  'Enero',
  'Febrero',
  'Marzo',
  'Abril',
  'Mayo',
  'Junio',
  'Julio',
  'Agosto',
  'Septiembre',
  'Octubre',
  'Noviembre',
  'Diciembre',
];

/// `Sábado 19 dic`
String diaLargo(DateTime t) =>
    '${_diasLargos[t.weekday - 1]} ${t.day} ${_meses[t.month - 1]}';

/// `sáb 19 dic`
String diaCorto(DateTime t) =>
    '${_diasLargos[t.weekday - 1].substring(0, 3).toLowerCase()} '
    '${t.day} ${_meses[t.month - 1]}';

/// `19 dic`
String diaMes(DateTime t) => '${t.day} ${_meses[t.month - 1]}';

/// `Diciembre 2026`
String mesLargo(DateTime t) => '${_mesesLargos[t.month - 1]} ${t.year}';

/// Nombre del día en minúscula: `sábado`.
String nombreDia(DateTime t) => _diasLargos[t.weekday - 1].toLowerCase();

/// Hora sin minutos: `6 p. m.`, `12 a. m.`
String horaRedonda(DateTime t) {
  final h12 = t.hour % 12 == 0 ? 12 : t.hour % 12;
  return '$h12 ${t.hour < 12 ? 'a. m.' : 'p. m.'}';
}

/// Etiqueta de una barra por hora: `6p`, `12a`.
String horaBarra(int hora) {
  final h12 = hora % 12 == 0 ? 12 : hora % 12;
  return '$h12${hora < 12 ? 'a' : 'p'}';
}
