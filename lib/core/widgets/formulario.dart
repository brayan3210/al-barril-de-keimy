import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../formato/dinero.dart';
import '../tema/colores.dart';
import '../tema/tipografia.dart';
import 'icono.dart';

/// Campo con etiqueta arriba e ícono a la izquierda (alto 50, radio 14).
///
/// El borde se pone naranja cuando el campo tiene foco o ya tiene texto, como
/// los campos llenos del Figma.
class CampoTexto extends StatefulWidget {
  const CampoTexto({
    super.key,
    required this.etiqueta,
    required this.icono,
    required this.controlador,
    this.teclado = TextInputType.text,
    this.formatos = const [],
    this.accion = TextInputAction.next,
    this.mayusculas = TextCapitalization.none,
  });

  final String etiqueta;
  final Icono icono;
  final TextEditingController controlador;
  final TextInputType teclado;
  final List<TextInputFormatter> formatos;
  final TextInputAction accion;
  final TextCapitalization mayusculas;

  @override
  State<CampoTexto> createState() => _CampoTextoState();
}

class _CampoTextoState extends State<CampoTexto> {
  final _foco = FocusNode();

  @override
  void initState() {
    super.initState();
    _foco.addListener(_redibujar);
    widget.controlador.addListener(_redibujar);
  }

  @override
  void dispose() {
    widget.controlador.removeListener(_redibujar);
    _foco.dispose();
    super.dispose();
  }

  void _redibujar() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final activo = _foco.hasFocus || widget.controlador.text.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.etiqueta, style: Tipo.poppins(12, color: Colores.texto2)),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: _foco.requestFocus,
          child: Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colores.superficie2,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: activo ? Colores.fuego : Colores.borde,
                width: 1.5,
              ),
            ),
            child: Row(
              children: [
                IconoSvg(widget.icono, tamano: 18, color: Colores.texto2),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: widget.controlador,
                    focusNode: _foco,
                    keyboardType: widget.teclado,
                    inputFormatters: widget.formatos,
                    textInputAction: widget.accion,
                    textCapitalization: widget.mayusculas,
                    style: Tipo.poppins(14),
                    cursorColor: Colores.fuego,
                    decoration: const InputDecoration.collapsed(
                      hintText: null,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Deja escribir solo dígitos y los muestra con punto de miles (3.000).
class FormatoMiles extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue anterior,
    TextEditingValue nuevo,
  ) {
    final digitos = nuevo.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digitos.isEmpty) return const TextEditingValue();
    final texto = miles(int.parse(digitos));
    return TextEditingValue(
      text: texto,
      selection: TextSelection.collapsed(offset: texto.length),
    );
  }
}

/// Lee un valor escrito con [FormatoMiles] («3.000» → 3000).
int leerPesos(String texto) =>
    int.tryParse(texto.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

/// Control segmentado (fondo superficie 2, opción activa naranja).
class Segmentado<T> extends StatelessWidget {
  const Segmentado({
    super.key,
    required this.opciones,
    required this.valor,
    required this.etiqueta,
    required this.alCambiar,
  });

  final List<T> opciones;
  final T valor;
  final String Function(T) etiqueta;
  final ValueChanged<T> alCambiar;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colores.superficie2,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          for (final (i, opcion) in opciones.indexed) ...[
            if (i > 0) const SizedBox(width: 4),
            Expanded(
              child: Semantics(
                button: true,
                selected: opcion == valor,
                child: Material(
                  color: opcion == valor ? Colores.fuego : Colors.transparent,
                  borderRadius: BorderRadius.circular(11),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => alCambiar(opcion),
                    child: SizedBox(
                      height: 40,
                      child: Center(
                        child: Text(
                          etiqueta(opcion),
                          maxLines: 1,
                          style: Tipo.poppins(
                            13,
                            peso: Peso.semibold,
                            color: opcion == valor
                                ? Colores.tinta
                                : Colores.texto2,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
