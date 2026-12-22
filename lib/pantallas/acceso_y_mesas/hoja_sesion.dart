import 'package:material_ui/material_ui.dart';

import '../../app/servicios.dart';
import '../../app/sesion.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/hoja_inferior.dart';
import '../../core/widgets/icono.dart';

/// Quién está usando el celular y «Cerrar sesión» (sin diseño propio en el
/// Figma; se abre desde el avatar de Mesas y desde la cuenta en Ajustes).
Future<void> abrirHojaSesion(BuildContext context) {
  final sesion = AlcanceSesion.de(context);
  return mostrarHoja<void>(
    context,
    (hoja) => CuerpoHoja(
      titulo: sesion.nombre.toUpperCase(),
      hijos: [
        Text(
          sesion.esDuenio
              ? 'Dueño. Al cerrar sesión el celular vuelve a Ingreso; los '
                    'datos se quedan aquí.'
              : 'Mesero. Al cerrar sesión otro mesero puede entrar con su '
                    'PIN.',
          style: Tipo.poppins(13, color: Colores.texto2),
        ),
        BotonContorno(
          texto: 'Cerrar sesión',
          icono: Icono.lock,
          alTocar: () async {
            final s = hoja.servicios;
            Navigator.of(hoja).pop();
            await sesion.salir(s);
          },
        ),
      ],
    ),
  );
}
