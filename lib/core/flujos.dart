import 'dart:async';

/// Un stream que avisa cada vez que cualquiera de [fuentes] da un valor
/// (para recalcular una pantalla que lee varias tablas).
Stream<void> alCambiarCualquiera(List<Stream<Object?>> fuentes) {
  late final StreamController<void> c;
  final subs = <StreamSubscription<Object?>>[];
  c = StreamController<void>(
    onListen: () {
      for (final f in fuentes) {
        subs.add(f.listen((_) => c.add(null), onError: c.addError));
      }
    },
    onCancel: () async {
      for (final s in subs) {
        await s.cancel();
      }
    },
  );
  return c.stream;
}
