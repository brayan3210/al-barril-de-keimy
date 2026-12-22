import '../../core/formato/dinero.dart';

/// Ayudas para armar renglones de ticket de ancho fijo.
abstract final class TextoTicket {
  /// Caracteres por línea en letra normal y en letra grande.
  static const ancho = 32;
  static const anchoGrande = 16;

  static const _tildes = {
    'á': 'a',
    'é': 'e',
    'í': 'i',
    'ó': 'o',
    'ú': 'u',
    'ü': 'u',
    'ñ': 'n',
    'Á': 'A',
    'É': 'E',
    'Í': 'I',
    'Ó': 'O',
    'Ú': 'U',
    'Ü': 'U',
    'Ñ': 'N',
    '–': '-',
    '—': '-',
    '−': '-',
    '×': 'x',
    '“': '"',
    '”': '"',
    '‘': "'",
    '’': "'",
    '¿': '',
    '¡': '',
    '…': '...',
  };

  /// Sin tildes ni símbolos que muchas térmicas imprimen como basura (el
  /// «·» se deja: va en la página PC850).
  static String sinTildes(String t) {
    final b = StringBuffer();
    for (final ch in t.split('')) {
      b.write(_tildes[ch] ?? ch);
    }
    return b.toString();
  }

  /// Izquierda y derecha en un renglón de [ancho]; la izquierda se corta si
  /// no cabe.
  static String fila(String izq, String der, [int ancho = ancho]) {
    final libre = ancho - der.length - 1;
    final i = izq.length > libre ? izq.substring(0, libre) : izq;
    return i + ' ' * (ancho - i.length - der.length) + der;
  }

  static String centrar(String t, [int ancho = ancho]) {
    if (t.length >= ancho) return t.substring(0, ancho);
    return ' ' * ((ancho - t.length) ~/ 2) + t;
  }

  /// Parte un texto en renglones de [ancho] por palabras; los renglones
  /// siguientes llevan [sangria].
  static List<String> partir(String t, int ancho, {String sangria = ''}) {
    final palabras = t.split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    final renglones = <String>[];
    var actual = '';
    for (final p in palabras) {
      final prefijo = renglones.isEmpty ? '' : sangria;
      final candidato = actual.isEmpty ? '$prefijo$p' : '$actual $p';
      if (candidato.length <= ancho || actual.isEmpty) {
        actual = candidato.length > ancho
            ? candidato.substring(0, ancho)
            : candidato;
      } else {
        renglones.add(actual);
        actual = '$sangria$p';
      }
    }
    if (actual.isNotEmpty) renglones.add(actual);
    // Una palabra corta («al», «de»…) no se queda sola al final: pasa al
    // renglón siguiente si cabe («1 HAMBURGUESA» / «  AL BARRIL»).
    for (var i = 0; i < renglones.length - 1; i++) {
      final partes = renglones[i].trimRight().split(' ');
      if (partes.length < 2 || !_cortas.contains(partes.last.toLowerCase())) {
        continue;
      }
      final siguiente = renglones[i + 1].substring(sangria.length);
      final movido = '$sangria${partes.last} $siguiente';
      if (movido.length > ancho) continue;
      renglones[i] = partes.sublist(0, partes.length - 1).join(' ');
      renglones[i + 1] = movido;
    }
    return renglones;
  }

  static const _cortas = {
    'al',
    'de',
    'del',
    'la',
    'el',
    'con',
    'y',
    'en',
    'para',
    'sin',
    'a',
  };

  /// Junta número y unidad («1,5 L» → «1,5L») si así cabe en [ancho].
  static String compactar(String t, int ancho) {
    if (t.length <= ancho) return t;
    return t.replaceAllMapped(
      RegExp(r'(\d) (L|ml|g|kg)\b', caseSensitive: false),
      (m) => '${m[1]}${m[2]}',
    );
  }

  /// Acorta una descripción quitando palabras cortas («al», «de», «con»…)
  /// y, si aún no cabe, la corta.
  static String acortar(String t, int ancho) {
    if (t.length <= ancho) return t;
    final palabras = t.split(' ');
    for (var i = palabras.length - 1; i > 0; i--) {
      if (_cortas.contains(palabras[i].toLowerCase())) {
        palabras.removeAt(i);
        final r = palabras.join(' ');
        if (r.length <= ancho) return r;
      }
    }
    final r = palabras.join(' ');
    return r.length <= ancho ? r : r.substring(0, ancho);
  }

  /// `7:12 p.m.`
  static String hora(DateTime t) {
    final h = t.hour % 12 == 0 ? 12 : t.hour % 12;
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m ${t.hour < 12 ? 'a.m.' : 'p.m.'}';
  }

  /// `7:12:45 p.m.`
  static String horaSegundos(DateTime t) {
    final h = t.hour % 12 == 0 ? 12 : t.hour % 12;
    final m = t.minute.toString().padLeft(2, '0');
    final s = t.second.toString().padLeft(2, '0');
    return '$h:$m:$s ${t.hour < 12 ? 'a.m.' : 'p.m.'}';
  }

  /// `6:14p`
  static String horaCorta(DateTime t) {
    final h = t.hour % 12 == 0 ? 12 : t.hour % 12;
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m${t.hour < 12 ? 'a' : 'p'}';
  }

  static String dosDigitos(int n) => n.toString().padLeft(2, '0');

  /// `19/12`
  static String diaMes(DateTime t) =>
      '${dosDigitos(t.day)}/${dosDigitos(t.month)}';

  /// `19/12/2026`
  static String fecha(DateTime t) => '${diaMes(t)}/${t.year}';

  static String valor(int pesos) => miles(pesos);
}
