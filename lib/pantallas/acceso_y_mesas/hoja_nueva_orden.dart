import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../core/formato/dinero.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/hoja_inferior.dart';
import '../../core/widgets/icono.dart';
import '../../datos/modelos.dart';
import '../../datos/muestra.dart';

/// Abre la hoja 02b sobre Mesas con el tipo de orden ya elegido.
Future<void> abrirNuevaOrden(BuildContext context, TipoOrden tipo) async {
  final crear = await mostrarHoja<bool>(
    context,
    (_) => HojaNuevaOrden(tipoInicial: tipo),
  );
  if (crear == true && context.mounted) {
    await context.push(Rutas.tomarPedido);
  }
}

/// 02b · Nueva orden (tipo y cliente).
///
/// Dirección y valor del domicilio solo aplican a domicilios.
class HojaNuevaOrden extends StatefulWidget {
  const HojaNuevaOrden({
    super.key,
    required this.tipoInicial,
    this.cliente = '',
    this.telefono = '',
    this.direccion = '',
  });

  final TipoOrden tipoInicial;

  /// Valores iniciales (las capturas usan los del Figma).
  final String cliente;
  final String telefono;
  final String direccion;

  @override
  State<HojaNuevaOrden> createState() => _HojaNuevaOrdenState();
}

class _HojaNuevaOrdenState extends State<HojaNuevaOrden> {
  late TipoOrden _tipo = widget.tipoInicial;
  late final _cliente = TextEditingController(text: widget.cliente);
  late final _telefono = TextEditingController(text: widget.telefono);
  late final _direccion = TextEditingController(text: widget.direccion);
  final _domicilio = TextEditingController(
    text: miles(Muestra.valorDomicilio),
  );

  @override
  void dispose() {
    _cliente.dispose();
    _telefono.dispose();
    _direccion.dispose();
    _domicilio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final esDomicilio = _tipo == TipoOrden.domicilio;
    return CuerpoHoja(
      titulo: 'NUEVA ORDEN',
      hijos: [
        Segmentado<TipoOrden>(
          opciones: TipoOrden.values,
          valor: _tipo,
          etiqueta: (t) => t.etiqueta,
          alCambiar: (t) => setState(() => _tipo = t),
        ),
        CampoTexto(
          etiqueta: 'Nombre del cliente',
          icono: Icono.user,
          controlador: _cliente,
          mayusculas: TextCapitalization.words,
        ),
        CampoTexto(
          etiqueta: 'Teléfono',
          icono: Icono.phone,
          controlador: _telefono,
          teclado: TextInputType.phone,
          formatos: [FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]'))],
          accion: esDomicilio ? TextInputAction.next : TextInputAction.done,
        ),
        if (esDomicilio) ...[
          CampoTexto(
            etiqueta: 'Dirección',
            icono: Icono.pin,
            controlador: _direccion,
            accion: TextInputAction.done,
          ),
          _ValorDomicilio(controlador: _domicilio),
        ],
        BotonPrimario(
          texto: 'Crear orden y tomar pedido',
          alTocar: () => Navigator.of(context).pop(true),
        ),
      ],
    );
  }
}

class _ValorDomicilio extends StatelessWidget {
  const _ValorDomicilio({required this.controlador});

  final TextEditingController controlador;

  @override
  Widget build(BuildContext context) {
    final estilo = Tipo.poppins(14, peso: Peso.semibold, color: Colores.dorado);
    return Row(
      children: [
        const IconoSvg(Icono.bike, tamano: 18, color: Colores.fuego),
        const SizedBox(width: 8),
        Expanded(
          child: Text('Valor del domicilio', style: Tipo.poppins(13)),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colores.superficie2,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('\$', style: estilo),
              IntrinsicWidth(
                child: TextField(
                  controller: controlador,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FormatoMiles()],
                  style: estilo,
                  cursorColor: Colores.fuego,
                  decoration: InputDecoration.collapsed(
                    hintText: '0',
                    hintStyle: estilo.copyWith(color: Colores.texto3),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
