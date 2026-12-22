import 'package:material_ui/material_ui.dart';

import '../../app/servicios.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/hoja_inferior.dart';
import '../../core/widgets/icono.dart';
import '../../datos/repos/repo_ajustes.dart';
import '../../servicios/impresion/impresora.dart';
import '../../servicios/impresion/tickets.dart';

/// Hoja para elegir la térmica entre las emparejadas en el Bluetooth del
/// celular (sin diseño propio en el Figma).
Future<void> elegirImpresora(BuildContext context) {
  return mostrarHoja<void>(context, (_) => const _HojaImpresora());
}

/// Imprime el ticket de prueba y avisa cómo le fue.
Future<void> probarImpresora(BuildContext context) async {
  final s = context.servicios;
  final mensajes = ScaffoldMessenger.of(context);
  try {
    await s.impresion.imprimir(
      Tickets.prueba(
        negocio: await s.ajustes.texto(Clave.nombreNegocio),
        impresora: s.impresion.modelo,
        hora: s.reloj.ahora(),
      ),
      copias: 1,
    );
    mensajes.showSnackBar(
      const SnackBar(content: Text('Prueba enviada a la impresora.')),
    );
  } on ErrorImpresora catch (e) {
    mensajes.showSnackBar(SnackBar(content: Text(e.mensaje)));
  }
}

class _HojaImpresora extends StatefulWidget {
  const _HojaImpresora();

  @override
  State<_HojaImpresora> createState() => _HojaImpresoraState();
}

class _HojaImpresoraState extends State<_HojaImpresora> {
  late final Future<List<DispositivoBt>> _lista = context.servicios.impresion
      .emparejadas();

  @override
  Widget build(BuildContext context) {
    final impresion = context.servicios.impresion;
    return CuerpoHoja(
      titulo: 'IMPRESORA',
      hijos: [
        Text(
          'Primero empareja la térmica en Ajustes de Android → Bluetooth '
          '(el PIN suele ser 0000 o 1234). Luego elígela aquí.',
          style: Tipo.poppins(13, color: Colores.texto2),
        ),
        FutureBuilder<List<DispositivoBt>>(
          future: _lista,
          builder: (context, foto) {
            if (foto.hasError) {
              return Text(
                '${foto.error}',
                style: Tipo.poppins(13, color: Colores.alerta),
              );
            }
            final lista = foto.data;
            if (lista == null) {
              return const Center(child: CircularProgressIndicator());
            }
            if (lista.isEmpty) {
              return Text(
                'No hay equipos emparejados.',
                style: Tipo.poppins(13, color: Colores.texto3),
              );
            }
            return Column(
              children: [
                for (final (i, d) in lista.indexed) ...[
                  if (i > 0) const SizedBox(height: 8),
                  Pulsable(
                    alTocar: () async {
                      final nav = Navigator.of(context);
                      await impresion.elegir(d);
                      nav.pop();
                    },
                    color: d.nombre == impresion.nombre
                        ? Colores.fuego14
                        : Colores.superficie2,
                    radio: 14,
                    etiqueta: 'Elegir ${d.nombre}',
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          const IconoSvg(
                            Icono.printer,
                            tamano: 18,
                            color: Colores.fuego,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  d.nombre,
                                  style: Tipo.poppins(14, peso: Peso.semibold),
                                ),
                                Text(
                                  d.direccion,
                                  style: Tipo.poppins(
                                    11,
                                    color: Colores.texto3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ],
    );
  }
}
