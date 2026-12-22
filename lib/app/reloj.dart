/// Hora del celular. Las pruebas usan [RelojFijo] para que las capturas no
/// cambien con la hora real.
class Reloj {
  const Reloj();

  DateTime ahora() => DateTime.now();
}

class RelojFijo extends Reloj {
  RelojFijo(this.momento);

  DateTime momento;

  @override
  DateTime ahora() => momento;

  void avanzar(Duration d) => momento = momento.add(d);
}
