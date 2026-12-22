import 'package:material_ui/material_ui.dart';

import '../../app/app.dart';
import '../../app/servicios.dart';
import '../../core/formato/tiempo.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/hoja_inferior.dart';
import '../../core/widgets/icono.dart';
import '../../servicios/respaldo/respaldos.dart';

/// Sube una copia ahora y avisa cómo le fue.
Future<void> respaldarAhora(BuildContext context) async {
  final mensajes = ScaffoldMessenger.of(context);
  final respaldos = context.servicios.respaldos;
  mensajes.showSnackBar(
    const SnackBar(content: Text('Respaldando en Google Drive…')),
  );
  try {
    await respaldos.respaldar(pedir: true);
    mensajes
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Respaldo guardado.')));
  } on ErrorRespaldo catch (e) {
    mensajes
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(e.mensaje)));
  }
}

/// Lista los respaldos del Drive para elegir cuál restaurar (sin diseño
/// propio en el Figma).
Future<void> elegirRespaldo(BuildContext context) {
  return mostrarHoja<void>(context, (_) => const _HojaRespaldos());
}

class _HojaRespaldos extends StatefulWidget {
  const _HojaRespaldos();

  @override
  State<_HojaRespaldos> createState() => _HojaRespaldosState();
}

class _HojaRespaldosState extends State<_HojaRespaldos> {
  late final Future<List<InfoRespaldo>> _lista = context.servicios.respaldos
      .listar(pedir: true);
  var _restaurando = false;

  Future<void> _restaurar(InfoRespaldo r) async {
    final seguro = await mostrarHoja<bool>(
      context,
      (hoja) => CuerpoHoja(
        titulo: '¿RESTAURAR?',
        hijos: [
          Text(
            'La base de este celular se cambia por el respaldo del '
            '${diaMes(r.fecha)} a las ${horaCorta(r.fecha)}. Lo que se hizo '
            'después de ese momento se pierde (la base de ahora queda '
            'guardada como copia en el celular).',
            style: Tipo.poppins(13, color: Colores.texto2),
          ),
          BotonPrimario(
            texto: 'Sí, restaurar',
            color: Colores.alerta,
            colorTexto: Colores.blanco,
            alTocar: () => Navigator.of(hoja).pop(true),
          ),
          BotonContorno(
            texto: 'Cancelar',
            alTocar: () => Navigator.of(hoja).pop(false),
          ),
        ],
      ),
    );
    if (seguro != true || !mounted) return;
    final mensajes = ScaffoldMessenger.of(context);
    final nav = Navigator.of(context);
    setState(() => _restaurando = true);
    try {
      final bytes = await context.servicios.respaldos.bajar(r);
      if (!mounted) return;
      nav.pop();
      await AppKeimy.restaurar(context, bytes);
      mensajes.showSnackBar(
        const SnackBar(content: Text('Respaldo restaurado.')),
      );
    } on ErrorRespaldo catch (e) {
      if (mounted) setState(() => _restaurando = false);
      mensajes.showSnackBar(SnackBar(content: Text(e.mensaje)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return CuerpoHoja(
      titulo: 'RESTAURAR',
      hijos: [
        if (_restaurando)
          const Center(child: CircularProgressIndicator())
        else
          FutureBuilder<List<InfoRespaldo>>(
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
                  'Aún no hay respaldos en el Drive de esta cuenta.',
                  style: Tipo.poppins(13, color: Colores.texto3),
                );
              }
              return Column(
                children: [
                  for (final (i, r) in lista.indexed) ...[
                    if (i > 0) const SizedBox(height: 8),
                    Pulsable(
                      alTocar: () => _restaurar(r),
                      color: Colores.superficie2,
                      radio: 14,
                      etiqueta:
                          'Respaldo del ${diaMes(r.fecha)} '
                          '${horaCorta(r.fecha)}',
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            const IconoSvg(
                              Icono.cloud,
                              tamano: 18,
                              color: Colores.pagado,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                '${diaLargo(r.fecha)} · ${horaCorta(r.fecha)}',
                                style: Tipo.poppins(14, peso: Peso.semibold),
                              ),
                            ),
                            Text(
                              '${(r.tamano / 1048576).toStringAsFixed(1).replaceAll('.', ',')} MB',
                              style: Tipo.poppins(11, color: Colores.texto3),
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
