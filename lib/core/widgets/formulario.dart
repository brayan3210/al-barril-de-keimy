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
    this.fondo = Colores.superficie2,
    this.lineas = 1,
    this.oculto = false,
    this.ayuda,
  });

  final String etiqueta;
  final Icono icono;
  final TextEditingController controlador;
  final TextInputType teclado;
  final List<TextInputFormatter> formatos;
  final TextInputAction accion;
  final TextCapitalization mayusculas;

  /// Superficie 2 sobre hojas y tarjetas; superficie sobre el fondo (17).
  final Color fondo;

  /// Más de 1 para textos de varios renglones (encabezado del recibo).
  final int lineas;

  /// Para el PIN: muestra puntos en vez de los números.
  final bool oculto;

  /// Texto de ayuda dentro del campo vacío.
  final String? ayuda;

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
            height: widget.lineas == 1 ? 50 : null,
            constraints: const BoxConstraints(minHeight: 50),
            padding: EdgeInsets.symmetric(
              horizontal: 14,
              vertical: widget.lineas == 1 ? 0 : 13,
            ),
            decoration: BoxDecoration(
              color: widget.fondo,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: activo ? Colores.fuego : Colores.borde,
                width: 1.5,
              ),
            ),
            child: Row(
              crossAxisAlignment: widget.lineas == 1
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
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
                    minLines: widget.lineas,
                    maxLines: widget.lineas,
                    obscureText: widget.oculto,
                    style: Tipo.poppins(14),
                    cursorColor: Colores.fuego,
                    decoration: InputDecoration.collapsed(
                      hintText: widget.ayuda,
                      hintStyle: Tipo.poppins(14, color: Colores.texto3),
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
  /// Con [signo] el texto lleva el «\$» pegado (\$100.000), en un solo
  /// texto como en el Figma.
  FormatoMiles({this.signo = false});

  final bool signo;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue anterior,
    TextEditingValue nuevo,
  ) {
    final digitos = nuevo.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digitos.isEmpty) return const TextEditingValue();
    final texto = '${signo ? r'$' : ''}${miles(int.parse(digitos))}';
    return TextEditingValue(
      text: texto,
      selection: TextSelection.collapsed(offset: texto.length),
    );
  }
}

/// Lee un valor escrito con [FormatoMiles] («3.000» → 3000).
int leerPesos(String texto) =>
    int.tryParse(texto.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

/// Control segmentado (opción activa naranja).
///
/// Por defecto es el de la hoja de nueva orden (alto 40, fondo superficie 2);
/// [Segmentado.filtro] es el de Comandas (alto 34, fondo superficie).
class Segmentado<T> extends StatelessWidget {
  const Segmentado({
    super.key,
    required this.opciones,
    required this.valor,
    required this.etiqueta,
    required this.alCambiar,
  }) : _alto = 40,
       _radio = 14,
       _radioOpcion = 11,
       _texto = 13,
       _fondo = Colores.superficie2;

  const Segmentado.filtro({
    super.key,
    required this.opciones,
    required this.valor,
    required this.etiqueta,
    required this.alCambiar,
    double tamanoTexto = 12,
  }) : _alto = 34,
       _radio = 12,
       _radioOpcion = 9,
       _texto = tamanoTexto,
       _fondo = Colores.superficie;

  final List<T> opciones;
  final T valor;
  final String Function(T) etiqueta;
  final ValueChanged<T> alCambiar;

  final double _alto;
  final double _radio;
  final double _radioOpcion;
  final double _texto;
  final Color _fondo;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: _fondo,
        borderRadius: BorderRadius.circular(_radio),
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
                  borderRadius: BorderRadius.circular(_radioOpcion),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => alCambiar(opcion),
                    child: SizedBox(
                      height: _alto,
                      child: Center(
                        child: Text(
                          etiqueta(opcion),
                          maxLines: 1,
                          style: Tipo.poppins(
                            _texto,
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

/// Interruptor verde del Figma (perilla blanca; apagado sobre superficie 2).
///
/// Normal: 46 × 28 (Menú y precios). [Interruptor.pequeno]: 40 × 24
/// (opciones de impresión).
class Interruptor extends StatelessWidget {
  const Interruptor({
    super.key,
    required this.valor,
    required this.alCambiar,
    required this.etiqueta,
  }) : _ancho = 46,
       _alto = 28,
       _perilla = 22;

  const Interruptor.pequeno({
    super.key,
    required this.valor,
    required this.alCambiar,
    required this.etiqueta,
  }) : _ancho = 40,
       _alto = 24,
       _perilla = 20;

  final bool valor;
  final ValueChanged<bool> alCambiar;
  final String etiqueta;

  final double _ancho;
  final double _alto;
  final double _perilla;

  @override
  Widget build(BuildContext context) {
    final margen = (_alto - _perilla) / 2;
    // container: como en Pulsable, para que TalkBack lo lea como un control
    // propio y no junto con el texto de la fila.
    return Semantics(
      container: true,
      toggled: valor,
      label: etiqueta,
      child: GestureDetector(
        onTap: () => alCambiar(!valor),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: _ancho,
          height: _alto,
          padding: EdgeInsets.all(margen),
          decoration: BoxDecoration(
            color: valor ? Colores.pagado : Colores.superficie2,
            borderRadius: BorderRadius.circular(_alto / 2),
          ),
          child: AnimatedAlign(
            duration: const Duration(milliseconds: 160),
            curve: Curves.easeOut,
            alignment: valor ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              width: _perilla,
              height: _perilla,
              decoration: const BoxDecoration(
                color: Colores.blanco,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
