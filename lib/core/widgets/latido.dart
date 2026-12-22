import 'dart:async';

import 'package:material_ui/material_ui.dart';

/// Vuelve a dibujar a [hijo] cada [cada] (para los «38 min» de las mesas y
/// las comandas, que cambian con la hora aunque la base no cambie).
class Latido extends StatefulWidget {
  const Latido({
    super.key,
    this.cada = const Duration(seconds: 30),
    required this.hijo,
  });

  final Duration cada;
  final WidgetBuilder hijo;

  @override
  State<Latido> createState() => _LatidoState();
}

class _LatidoState extends State<Latido> {
  late final Timer _timer = Timer.periodic(widget.cada, (_) => setState(() {}));

  @override
  void initState() {
    super.initState();
    _timer;
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.hijo(context);
}
