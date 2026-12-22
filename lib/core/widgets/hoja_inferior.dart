import 'package:material_ui/material_ui.dart';

import '../tema/colores.dart';
import '../tema/tipografia.dart';
import 'botones.dart';

/// Abre una hoja inferior con el velo oscuro del Figma.
///
/// Tocar el velo o la X la cierra, igual que en el prototipo.
Future<T?> mostrarHoja<T>(
  BuildContext context,
  WidgetBuilder constructor, {
  Color velo = Colores.velo,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colores.superficie,
    barrierColor: velo,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    clipBehavior: Clip.antiAlias,
    builder: constructor,
  );
}

/// Contenido base de una hoja: agarradera, título con X y cuerpo.
///
/// Márgenes del Figma: 24 a los lados, 12 arriba, 28 abajo, 16 entre bloques.
/// Con [cabecera] se reemplaza la fila de título (Bebas + X) por otra.
class CuerpoHoja extends StatelessWidget {
  const CuerpoHoja({
    super.key,
    this.titulo = '',
    this.cabecera,
    required this.hijos,
    this.separacion = 16,
  });

  final String titulo;
  final Widget? cabecera;
  final List<Widget> hijos;
  final double separacion;

  @override
  Widget build(BuildContext context) {
    final teclado = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: teclado),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          24,
          12,
          24,
          28 + MediaQuery.viewPaddingOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                  color: Colores.borde,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            SizedBox(height: separacion),
            cabecera ??
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        titulo,
                        style: Tipo.bebas(30, tracking: 0.02),
                      ),
                    ),
                    BotonIcono.cerrar(
                      alTocar: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
            for (final hijo in hijos) ...[SizedBox(height: separacion), hijo],
          ],
        ),
      ),
    );
  }
}
