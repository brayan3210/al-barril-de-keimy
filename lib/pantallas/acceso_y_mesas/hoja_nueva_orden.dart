import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../core/formato/dinero.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/hoja_inferior.dart';
import '../../core/widgets/icono.dart';
import '../../datos/modelos.dart';
import '../../datos/repos/repo_ajustes.dart';
import '../../datos/repos/repo_ordenes.dart';

/// Abre la hoja 02b sobre Mesas con el tipo de orden ya elegido. La orden
/// se crea con el primer producto que se pida en 03.
Future<void> abrirNuevaOrden(
  BuildContext context,
  TipoOrden tipo, {
  required Plano plano,
}) async {
  final valor = await context.servicios.ajustes.entero(Clave.valorDomicilio);
  if (!context.mounted) return;
  final borrador = await mostrarHoja<BorradorOrden>(
    context,
    (_) => HojaNuevaOrden(
      tipoInicial: tipo,
      valorDomicilio: valor,
      mesasLibres: [
        for (final m in plano.mesas)
          if (m.estado == EstadoMesa.libre) m.numero,
      ],
    ),
  );
  if (borrador != null && context.mounted) {
    await context.push(Rutas.tomarPedido, extra: borrador);
  }
}

/// 02b · Nueva orden (tipo y cliente).
///
/// Dirección y valor del domicilio solo aplican a domicilios. Con el tipo
/// Mesa se elige una de las mesas libres (el Figma no lo dibuja).
class HojaNuevaOrden extends StatefulWidget {
  const HojaNuevaOrden({
    super.key,
    required this.tipoInicial,
    this.valorDomicilio = 0,
    this.mesasLibres = const [],
    this.cliente = '',
    this.telefono = '',
    this.direccion = '',
  });

  final TipoOrden tipoInicial;
  final int valorDomicilio;
  final List<int> mesasLibres;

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
  late final _domicilio = TextEditingController(
    text: miles(widget.valorDomicilio),
  );
  late int? _mesa = widget.mesasLibres.firstOrNull;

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
        if (_tipo == TipoOrden.mesa)
          _ElegirMesa(
            libres: widget.mesasLibres,
            elegida: _mesa,
            alElegir: (m) => setState(() => _mesa = m),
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
          alTocar: _tipo == TipoOrden.mesa && _mesa == null
              ? null
              : () => Navigator.of(context).pop(
                  BorradorOrden(
                    tipo: _tipo,
                    mesa: _tipo == TipoOrden.mesa ? _mesa : null,
                    cliente: _cliente.text,
                    telefono: _telefono.text,
                    direccion: esDomicilio ? _direccion.text : null,
                    valorDomicilio: esDomicilio
                        ? leerPesos(_domicilio.text)
                        : 0,
                  ),
                ),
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
        Expanded(child: Text('Valor del domicilio', style: Tipo.poppins(13))),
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

/// Mesas libres para la orden nueva (con el tipo Mesa).
class _ElegirMesa extends StatelessWidget {
  const _ElegirMesa({
    required this.libres,
    required this.elegida,
    required this.alElegir,
  });

  final List<int> libres;
  final int? elegida;
  final ValueChanged<int> alElegir;

  @override
  Widget build(BuildContext context) {
    if (libres.isEmpty) {
      return Text(
        'No hay mesas libres. Cobra una mesa o crea la orden para llevar.',
        style: Tipo.poppins(12, color: Colores.alerta),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Mesa', style: Tipo.poppins(12, color: Colores.texto2)),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final m in libres)
              SizedBox(
                width: 48,
                height: 48,
                child: Pulsable(
                  alTocar: () => alElegir(m),
                  color: m == elegida ? Colores.fuego : Colores.superficie2,
                  radio: 14,
                  seleccionado: m == elegida,
                  etiqueta: 'Mesa $m',
                  child: Center(
                    child: Text(
                      '$m',
                      style: Tipo.bebas(
                        24,
                        color: m == elegida ? Colores.tinta : Colores.texto,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
