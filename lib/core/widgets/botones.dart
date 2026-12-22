import 'package:material_ui/material_ui.dart';

import '../tema/colores.dart';
import '../tema/tipografia.dart';
import 'icono.dart';

/// Superficie tocable con el fondo, borde y radio del diseño, y efecto de
/// toque (ripple) recortado a su forma.
class Pulsable extends StatelessWidget {
  const Pulsable({
    super.key,
    required this.child,
    this.alTocar,
    this.color,
    this.radio = 16,
    this.borde,
    this.etiqueta,
    this.seleccionado,
  });

  final Widget child;
  final VoidCallback? alTocar;
  final Color? color;
  final double radio;
  final BorderSide? borde;

  /// Nombre para TalkBack cuando el contenido no lo dice solo.
  final String? etiqueta;
  final bool? seleccionado;

  @override
  Widget build(BuildContext context) {
    final forma = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radio),
      side: borde ?? BorderSide.none,
    );
    // container: dentro de una lista, sin esto TalkBack lee el botón junto
    // con el texto de al lado (p. ej. «Atrás» con el título).
    return Semantics(
      container: true,
      button: alTocar != null,
      selected: seleccionado,
      label: etiqueta,
      child: Material(
        color: color ?? Colors.transparent,
        shape: forma,
        clipBehavior: Clip.antiAlias,
        child: InkWell(onTap: alTocar, customBorder: forma, child: child),
      ),
    );
  }
}

/// Botón principal naranja (alto 56, radio 16, Poppins Bold 16).
class BotonPrimario extends StatelessWidget {
  const BotonPrimario({
    super.key,
    required this.texto,
    required this.alTocar,
    this.icono,
    this.ancho = double.infinity,
    this.alto = 56,
    this.radio = 16,
    this.color = Colores.fuego,
    this.colorTexto = Colores.tinta,
    this.tamanoTexto = 16,
    this.tamanoIcono = 22,
    this.separacion = 8,
  });

  final String texto;
  final VoidCallback? alTocar;
  final Icono? icono;
  final double ancho;
  final double alto;
  final double radio;
  final Color color;

  /// Texto e ícono: tinta sobre fuego o verde, blanco sobre Nequi.
  final Color colorTexto;
  final double tamanoTexto;
  final double tamanoIcono;
  final double separacion;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ancho,
      height: alto,
      child: Pulsable(
        alTocar: alTocar,
        color: color,
        radio: radio,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icono != null) ...[
              IconoSvg(icono!, tamano: tamanoIcono, color: colorTexto),
              SizedBox(width: separacion),
            ],
            Flexible(
              child: Text(
                texto,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Tipo.poppins(
                  tamanoTexto,
                  peso: Peso.bold,
                  color: colorTexto,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Botón secundario con borde (alto 56, radio 16, borde 1.5).
///
/// Con [color] cambian juntos el texto y el ícono (dorado en «Cobrar mesa»).
class BotonContorno extends StatelessWidget {
  const BotonContorno({
    super.key,
    required this.texto,
    required this.alTocar,
    this.icono,
    this.ancho = double.infinity,
    this.alto = 56,
    this.radio = 16,
    this.fondo,
    this.color = Colores.texto,
    this.colorBorde = Colores.borde,
    this.grosorBorde = 1.5,
    this.tamanoTexto = 15,
    this.peso = Peso.medium,
    this.tamanoIcono = 20,
    this.separacion = 10,
  });

  final String texto;
  final VoidCallback? alTocar;
  final Icono? icono;
  final double ancho;
  final double alto;
  final double radio;

  /// Relleno opcional (superficie en «Pago registrado»).
  final Color? fondo;
  final Color color;
  final Color colorBorde;
  final double grosorBorde;
  final double tamanoTexto;
  final FontWeight peso;
  final double tamanoIcono;
  final double separacion;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ancho,
      height: alto,
      child: Pulsable(
        alTocar: alTocar,
        color: fondo,
        radio: radio,
        borde: BorderSide(color: colorBorde, width: grosorBorde),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icono != null) ...[
              IconoSvg(icono!, tamano: tamanoIcono, color: color),
              SizedBox(width: separacion),
            ],
            Flexible(
              child: Text(
                texto,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Tipo.poppins(tamanoTexto, peso: peso, color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Botón cuadrado de solo ícono («IconBtn» del Figma).
///
/// Variante grande: 44 px, fondo superficie, ícono 20 (atrás).
/// Variante de hoja: 40 px, fondo superficie 2, ícono 18 (cerrar).
class BotonIcono extends StatelessWidget {
  const BotonIcono({
    super.key,
    required this.icono,
    required this.etiqueta,
    required this.alTocar,
    this.tamano = 44,
    this.tamanoIcono = 20,
    this.color = Colores.superficie,
    this.colorIcono = Colores.texto,
  });

  /// Atrás (44 px).
  const BotonIcono.atras({super.key, required this.alTocar})
    : icono = Icono.back,
      etiqueta = 'Atrás',
      tamano = 44,
      tamanoIcono = 20,
      color = Colores.superficie,
      colorIcono = Colores.texto;

  /// Cerrar hoja (40 px).
  const BotonIcono.cerrar({super.key, required this.alTocar})
    : icono = Icono.x,
      etiqueta = 'Cerrar',
      tamano = 40,
      tamanoIcono = 18,
      color = Colores.superficie2,
      colorIcono = Colores.texto;

  final Icono icono;
  final String etiqueta;
  final VoidCallback? alTocar;
  final double tamano;
  final double tamanoIcono;
  final Color color;
  final Color colorIcono;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: tamano,
      child: Pulsable(
        alTocar: alTocar,
        color: color,
        radio: 14,
        etiqueta: etiqueta,
        child: Center(
          child: IconoSvg(icono, tamano: tamanoIcono, color: colorIcono),
        ),
      ),
    );
  }
}

/// Contador − n + («Stepper» del Figma).
///
/// [Contador.naranja]: alto 44, fondo fuego, botones de 32 con ícono 18
/// grueso y número Bebas 24 (pedido y hoja de nota).
/// [Contador.discreto]: alto 36, fondo superficie, botones de 28 con ícono
/// 16 y número Bebas 22 (copias de la comanda).
class Contador extends StatelessWidget {
  const Contador.naranja({
    super.key,
    required this.valor,
    required this.alCambiar,
    this.minimo = 0,
    this.maximo = 99,
  }) : _alto = 44,
       _radio = 12,
       _relleno = 6,
       _separacion = 10,
       _boton = 32,
       _icono = 18,
       _numero = 24,
       _fondo = Colores.fuego,
       _tinta = Colores.tinta,
       _grueso = true,
       signo = false;

  const Contador.discreto({
    super.key,
    required this.valor,
    required this.alCambiar,
    this.minimo = 1,
    this.maximo = 9,
  }) : _alto = 36,
       _radio = 10,
       _relleno = 4,
       _separacion = 8,
       _boton = 28,
       _icono = 16,
       _numero = 22,
       _fondo = Colores.superficie,
       _tinta = Colores.texto,
       _grueso = false,
       signo = false;

  /// Conteo de billetes del cierre de caja (16) y unidades recibidas de la
  /// entrada de mercancía (17): como el discreto, sobre superficie 2, número
  /// Bebas 20 y desde 0. En 17 el número lleva «+» ([signo]).
  const Contador.billetes({
    super.key,
    required this.valor,
    required this.alCambiar,
    this.minimo = 0,
    this.maximo = 999,
    this.signo = false,
  }) : _alto = 36,
       _radio = 10,
       _relleno = 4,
       _separacion = 8,
       _boton = 28,
       _icono = 16,
       _numero = 20,
       _fondo = Colores.superficie2,
       _tinta = Colores.texto,
       _grueso = false;

  final int valor;
  final ValueChanged<int> alCambiar;
  final int minimo;
  final int maximo;

  /// Muestra `+24` en vez de `24` cuando el valor es mayor que 0.
  final bool signo;

  final double _alto;
  final double _radio;
  final double _relleno;
  final double _separacion;
  final double _boton;
  final double _icono;
  final double _numero;
  final Color _fondo;
  final Color _tinta;
  final bool _grueso;

  @override
  Widget build(BuildContext context) {
    Widget boton(Icono icono, String etiqueta, int nuevo) {
      final activo = nuevo >= minimo && nuevo <= maximo;
      return Pulsable(
        alTocar: activo ? () => alCambiar(nuevo) : null,
        radio: _radio - 2,
        etiqueta: etiqueta,
        child: SizedBox(
          width: _boton,
          height: _alto,
          child: Center(
            child: IconoSvg(icono, tamano: _icono, color: _tinta),
          ),
        ),
      );
    }

    return Container(
      height: _alto,
      padding: EdgeInsets.symmetric(horizontal: _relleno),
      decoration: BoxDecoration(
        color: _fondo,
        borderRadius: BorderRadius.circular(_radio),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          boton(
            _grueso ? Icono.minusGrueso : Icono.minus,
            'Quitar uno',
            valor - 1,
          ),
          SizedBox(width: _separacion),
          Semantics(
            label: 'Cantidad $valor',
            excludeSemantics: true,
            child: Text(
              signo && valor > 0 ? '+$valor' : '$valor',
              style: Tipo.bebas(_numero, color: _tinta),
            ),
          ),
          SizedBox(width: _separacion),
          boton(
            _grueso ? Icono.plusGrueso : Icono.plus,
            'Agregar uno',
            valor + 1,
          ),
        ],
      ),
    );
  }
}
