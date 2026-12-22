import 'package:material_ui/material_ui.dart';

import '../../app/servicios.dart';
import '../../app/sesion.dart';
import '../../core/formato/dinero.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/hoja_inferior.dart';
import '../../core/widgets/icono.dart';
import '../../datos/modelos.dart';
import '../../datos/repos/repo_ordenes.dart';

/// Motivos rápidos para quitar algo que ya salió a cocina.
const motivosAnulacion = [
  'Se pidió por error',
  'El cliente cambió de opinión',
  'Se demoró mucho',
  'Salió mal de cocina',
];

/// Hoja para quitar unidades de un producto que ya está en cocina (sin
/// diseño en el Figma). El motivo es obligatorio y queda registrado; el
/// producto no se borra de la orden.
Future<void> abrirAnular(BuildContext context, LineaOrden linea) {
  return mostrarHoja<void>(context, (_) => _HojaAnular(linea: linea));
}

class _HojaAnular extends StatefulWidget {
  const _HojaAnular({required this.linea});

  final LineaOrden linea;

  @override
  State<_HojaAnular> createState() => _HojaAnularState();
}

class _HojaAnularState extends State<_HojaAnular> {
  var _cantidad = 1;
  String? _motivo;
  final _otro = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _otro.dispose();
    super.dispose();
  }

  Future<void> _quitar() async {
    final s = context.servicios;
    final sesion = AlcanceSesion.de(context);
    final nav = Navigator.of(context);
    final motivo = _motivo == null
        ? _otro.text.trim()
        : [
            _motivo!,
            if (_otro.text.trim().isNotEmpty) _otro.text.trim(),
          ].join(' · ');
    if (motivo.isEmpty) {
      setState(() => _error = 'Elige o escribe por qué se quita.');
      return;
    }
    try {
      await s.ordenes.anular(
        widget.linea.itemId,
        _cantidad,
        motivo,
        usuarioId: sesion.usuarioId,
      );
      nav.pop();
    } on OperacionInvalida catch (e) {
      setState(() => _error = e.mensaje);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.linea;
    return CuerpoHoja(
      titulo: 'QUITAR DE LA ORDEN',
      hijos: [
        Text(
          '${l.nombre} ya está en cocina (envío ${l.envio}). Se quita de la '
          'cuenta y queda registrado quién lo quitó y por qué.',
          style: Tipo.poppins(13, color: Colores.texto2),
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                'Cantidad a quitar',
                style: Tipo.poppins(15, peso: Peso.medium),
              ),
            ),
            Contador.naranja(
              valor: _cantidad,
              minimo: 1,
              maximo: l.cantidad,
              alCambiar: (n) => setState(() => _cantidad = n),
            ),
          ],
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final m in motivosAnulacion)
              SizedBox(
                height: 40,
                child: Pulsable(
                  alTocar: () => setState(() {
                    _motivo = _motivo == m ? null : m;
                    _error = null;
                  }),
                  color: _motivo == m ? Colores.fuego : Colores.superficie2,
                  radio: 20,
                  seleccionado: _motivo == m,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Center(
                      widthFactor: 1,
                      child: Text(
                        m,
                        style: Tipo.poppins(
                          13,
                          peso: Peso.medium,
                          color: _motivo == m ? Colores.tinta : Colores.texto,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        CampoTexto(
          etiqueta: 'Otro motivo o detalle',
          icono: Icono.msg,
          controlador: _otro,
          accion: TextInputAction.done,
        ),
        if (_error != null)
          Text(_error!, style: Tipo.poppins(12, color: Colores.alerta)),
        BotonPrimario(
          texto: 'Quitar · ${cop(l.precio * _cantidad)}',
          color: Colores.alerta,
          colorTexto: Colores.blanco,
          alTocar: _quitar,
        ),
      ],
    );
  }
}
