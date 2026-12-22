import 'package:al_barril_keimy/app/reloj.dart';
import 'package:al_barril_keimy/app/servicios.dart';
import 'package:al_barril_keimy/datos/base/base_datos.dart';
import 'package:al_barril_keimy/datos/repos/repo_ajustes.dart';
import 'package:drift/drift.dart';

import 'google_falso.dart';

/// Hora de las capturas: sábado 19 de diciembre de 2026, 7:15 p. m.
final ahoraDemo = DateTime(2026, 12, 19, 19, 15);

/// PIN de los meseros de prueba.
const pinDemo = '1234';

/// Servicios sobre una base en memoria con los datos del Figma.
Future<Servicios> serviciosDemo({DateTime? ahora}) async {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final s = Servicios(
    db: BaseDatos.memoria(),
    reloj: RelojFijo(ahora ?? ahoraDemo),
    google: GoogleFalso(),
  );
  await cargarDemo(s);
  return s;
}

/// Carga en la base los datos que muestra el Figma.
Future<void> cargarDemo(Servicios s) async {
  final db = s.db;
  final creado = DateTime(2026, 12, 1);
  await db
      .into(db.usuarios)
      .insert(
        UsuariosCompanion.insert(
          nombre: 'Keimy',
          rol: RolUsuario.duenio,
          correo: const Value('keimy@ejemplo.com'),
          creado: creado,
        ),
      );
  for (final nombre in ['Andrés', 'Carolina', 'Julián']) {
    await s.usuarios.crearMesero(nombre, pinDemo);
  }
  await s.ajustes.poner(Clave.telefono, '300 000 0000');
}
