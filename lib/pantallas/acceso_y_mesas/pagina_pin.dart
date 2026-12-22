import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../app/sesion.dart';
import '../../core/formato/tiempo.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/logo.dart';
import '../../datos/base/base_datos.dart';
import '../../datos/repos/repo_usuarios.dart';

/// 01b · Ingreso con PIN (mesero).
///
/// Se elige el nombre y se teclea el PIN de 4 dígitos. Salen los meseros
/// activos y el dueño si se puso un PIN (para entrar sin internet). Tras 5
/// fallos seguidos el usuario queda bloqueado un rato que crece con cada
/// bloqueo.
class PaginaPin extends StatefulWidget {
  const PaginaPin({super.key, this.pinInicial = ''});

  /// Solo para capturas: arranca con dígitos ya tecleados.
  final String pinInicial;

  @override
  State<PaginaPin> createState() => _PaginaPinState();
}

class _PaginaPinState extends State<PaginaPin> {
  static const _largo = 4;

  late String _pin = widget.pinInicial;
  int? _elegidoId;
  String? _aviso;
  var _verificando = false;

  void _teclear(String digito) {
    if (_pin.length >= _largo) return;
    setState(() {
      _pin += digito;
      _aviso = null;
    });
  }

  void _borrar() {
    if (_pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  Future<void> _entrar(Usuario elegido) async {
    if (_pin.length < _largo || _verificando) return;
    final s = context.servicios;
    final sesion = AlcanceSesion.de(context);
    setState(() => _verificando = true);
    final r = await s.usuarios.verificarPin(elegido.id, _pin);
    if (!mounted) return;
    switch (r) {
      case PinCorrecto(:final usuario):
        await sesion.entrar(s, usuario);
      case PinIncorrecto(:final quedan):
        setState(() {
          _pin = '';
          _aviso = quedan == 1
              ? 'PIN incorrecto · queda 1 intento'
              : 'PIN incorrecto · quedan $quedan intentos';
        });
      case PinBloqueado(:final hasta):
        setState(() {
          _pin = '';
          _aviso = 'Demasiados intentos · espera hasta las ${horaCorta(hasta)}';
        });
    }
    if (mounted) setState(() => _verificando = false);
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Usuario>>(
      stream: context.servicios.usuarios.verConPin(),
      builder: (context, foto) {
        final usuarios = foto.data ?? const [];
        final elegido =
            usuarios.where((u) => u.id == _elegidoId).firstOrNull ??
            usuarios.firstOrNull;
        return _pantalla(usuarios, elegido);
      },
    );
  }

  Widget _pantalla(List<Usuario> usuarios, Usuario? elegido) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 120,
                child: Stack(
                  children: [
                    Positioned(
                      left: 20,
                      top: 8,
                      child: BotonIcono.atras(
                        alTocar: () => context.canPop()
                            ? context.pop()
                            : context.go(Rutas.ingreso),
                      ),
                    ),
                    const Positioned(
                      top: 12,
                      left: 0,
                      right: 0,
                      child: Center(child: Logo(ancho: 150)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text('¿QUIÉN ATIENDE?', style: Tipo.bebas(32, tracking: 0.02)),
              const SizedBox(height: 4),
              Text(
                'Elige tu nombre y escribe tu PIN de 4 dígitos',
                style: Tipo.poppins(13, color: Colores.texto2),
              ),
              const SizedBox(height: 12),
              _Meseros(
                meseros: usuarios,
                elegido: elegido,
                alElegir: (m) => setState(() {
                  _elegidoId = m.id;
                  _pin = '';
                  _aviso = null;
                }),
              ),
              const SizedBox(height: 32),
              _PuntosPin(
                llenos: _pin.length,
                total: _largo,
                error: _aviso != null,
              ),
              // El aviso ocupa el espacio que ya había bajo los puntos.
              SizedBox(
                height: 34,
                child: Center(
                  child: Text(
                    _aviso ?? '',
                    style: Tipo.poppins(12, color: Colores.alerta),
                  ),
                ),
              ),
              _Teclado(
                alDigito: _teclear,
                alBorrar: _borrar,
                alEntrar: _pin.length == _largo && elegido != null
                    ? () => _entrar(elegido)
                    : null,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: 330,
                child: Text(
                  '¿Olvidaste el PIN? Pídeselo al dueño en Ajustes → Usuarios',
                  textAlign: TextAlign.center,
                  style: Tipo.poppins(11, color: Colores.texto3),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _Meseros extends StatelessWidget {
  const _Meseros({
    required this.meseros,
    required this.elegido,
    required this.alElegir,
  });

  final List<Usuario> meseros;
  final Usuario? elegido;
  final ValueChanged<Usuario> alElegir;

  @override
  Widget build(BuildContext context) {
    // Con muchos meseros la fila se desliza; con pocos queda centrada.
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: MediaQuery.sizeOf(context).width - 24,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final m in meseros) ...[
              _Avatar(
                nombre: m.nombre,
                elegido: m.id == elegido?.id,
                alTocar: () => alElegir(m),
                child: Text(
                  m.nombre.substring(0, 1).toUpperCase(),
                  style: Tipo.bebas(
                    28,
                    color: m.id == elegido?.id ? Colores.tinta : Colores.texto,
                  ),
                ),
              ),
              const SizedBox(width: 12),
            ],
            // Los meseros los agrega el dueño en Ajustes → Usuarios y PIN.
            _Avatar(
              nombre: 'Nuevo',
              elegido: false,
              contorno: true,
              alTocar: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Los meseros los agrega el dueño en Ajustes → Usuarios '
                    'y PIN.',
                  ),
                ),
              ),
              child: const IconoSvg(
                Icono.plus,
                tamano: 22,
                color: Colores.texto2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({
    required this.nombre,
    required this.elegido,
    required this.child,
    this.alTocar,
    this.contorno = false,
  });

  final String nombre;
  final bool elegido;
  final Widget child;
  final VoidCallback? alTocar;
  final bool contorno;

  @override
  Widget build(BuildContext context) {
    final Color fondo;
    final BorderSide borde;
    if (contorno) {
      fondo = Colors.transparent;
      borde = const BorderSide(color: Colores.borde, width: 1.5);
    } else if (elegido) {
      fondo = Colores.fuego;
      borde = const BorderSide(color: Colores.fuego, width: 2);
    } else {
      fondo = Colores.superficie2;
      borde = const BorderSide(color: Colores.borde, width: 2);
    }
    return Semantics(
      button: alTocar != null,
      selected: elegido,
      label: nombre,
      excludeSemantics: true,
      child: InkWell(
        onTap: alTocar,
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          width: 76,
          child: Column(
            children: [
              Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: fondo,
                  shape: BoxShape.circle,
                  border: Border.fromBorderSide(borde),
                ),
                child: child,
              ),
              const SizedBox(height: 6),
              Text(
                nombre,
                style: Tipo.poppins(
                  12,
                  peso: elegido ? Peso.semibold : Peso.regular,
                  color: elegido ? Colores.fuego : Colores.texto2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Cuatro círculos de 18 px separados 18 px: llenos en naranja, vacíos con
/// borde apagado.
class _PuntosPin extends StatelessWidget {
  const _PuntosPin({
    required this.llenos,
    required this.total,
    this.error = false,
  });

  final int llenos;
  final int total;

  /// Tras un PIN incorrecto los círculos vacíos se ven en rojo.
  final bool error;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'PIN: $llenos de $total dígitos',
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < total; i++) ...[
            if (i > 0) const SizedBox(width: 18),
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: i < llenos ? Colores.fuego : null,
                border: Border.all(
                  color: i < llenos
                      ? Colores.fuego
                      : (error ? Colores.alerta : Colores.texto3),
                  width: 2,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Teclado extends StatelessWidget {
  const _Teclado({
    required this.alDigito,
    required this.alBorrar,
    required this.alEntrar,
  });

  final ValueChanged<String> alDigito;
  final VoidCallback alBorrar;
  final VoidCallback? alEntrar;

  @override
  Widget build(BuildContext context) {
    Widget digito(String d) => _Tecla(
      etiqueta: d,
      alTocar: () => alDigito(d),
      child: Text(d, style: Tipo.bebas(32)),
    );
    Widget fila(List<Widget> teclas) => Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        teclas[0],
        const SizedBox(width: 16),
        teclas[1],
        const SizedBox(width: 16),
        teclas[2],
      ],
    );
    return Column(
      children: [
        fila([digito('1'), digito('2'), digito('3')]),
        const SizedBox(height: 14),
        fila([digito('4'), digito('5'), digito('6')]),
        const SizedBox(height: 14),
        fila([digito('7'), digito('8'), digito('9')]),
        const SizedBox(height: 14),
        fila([
          _Tecla(
            etiqueta: 'Borrar',
            alTocar: alBorrar,
            child: const IconoSvg(Icono.del, tamano: 24, color: Colores.texto2),
          ),
          digito('0'),
          _Tecla(
            etiqueta: 'Entrar',
            alTocar: alEntrar,
            color: Colores.fuego,
            child: const IconoSvg(
              Icono.check,
              tamano: 26,
              color: Colores.tinta,
            ),
          ),
        ]),
      ],
    );
  }
}

class _Tecla extends StatelessWidget {
  const _Tecla({
    required this.etiqueta,
    required this.alTocar,
    required this.child,
    this.color = Colores.superficie,
  });

  final String etiqueta;
  final VoidCallback? alTocar;
  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 96,
      height: 64,
      child: Pulsable(
        alTocar: alTocar,
        color: color,
        radio: 20,
        etiqueta: etiqueta,
        child: Center(child: child),
      ),
    );
  }
}
