import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/app.dart';
import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../app/sesion.dart';
import '../../core/formato/tiempo.dart';
import '../../core/widgets/hoja_inferior.dart';
import '../../datos/repos/repo_usuarios.dart';
import '../../servicios/cuenta_google.dart';
import '../../servicios/respaldo/respaldos.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/decoracion.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/logo.dart';

/// 01 · Ingreso con Google.
///
/// El dueño entra con su cuenta de Google; el mesero va al teclado de PIN.
/// La primera cuenta de Google que entra en un celular nuevo queda como la
/// del dueño; después solo esa cuenta entra como dueño.
class PaginaIngreso extends StatelessWidget {
  const PaginaIngreso({super.key});

  @override
  Widget build(BuildContext context) {
    final arriba = MediaQuery.paddingOf(context).top;
    return Scaffold(
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          // Resplandor: círculo de 420 px a 4 px sobre el borde de la zona
          // segura y 15 px por fuera del borde izquierdo, como en el Figma.
          Positioned(
            left: -15,
            top: arriba - 4,
            child: const Brillo(color: Colores.fuego18),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, limites) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: limites.maxHeight),
                  child: IntrinsicHeight(child: _Contenido()),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Contenido extends StatefulWidget {
  @override
  State<_Contenido> createState() => _ContenidoState();
}

class _ContenidoState extends State<_Contenido> {
  var _entrando = false;

  Future<void> _entrarConGoogle() async {
    final s = context.servicios;
    final sesion = AlcanceSesion.de(context);
    final mensajes = ScaffoldMessenger.of(context);
    setState(() => _entrando = true);
    try {
      final PerfilGoogle perfil;
      if (!s.google.configurada && kDebugMode) {
        // Solo en compilaciones de desarrollo sin Google configurado: entra
        // como el dueño ya registrado o como uno de prueba.
        final d = await s.usuarios.duenio();
        perfil = PerfilGoogle(
          correo: d?.correo ?? 'dueno.prueba@ejemplo.com',
          nombre: d?.nombre ?? 'Dueño',
        );
      } else {
        perfil = await s.google.entrar();
      }
      final nuevo = await s.usuarios.duenio() == null;
      final u = await s.usuarios.entrarConGoogle(
        correo: perfil.correo,
        nombre: perfil.nombre,
      );
      // Celular nuevo: si esta cuenta tiene respaldos, se ofrece traerlos.
      if (nuevo && mounted && await _ofrecerRestaurar()) return;
      await sesion.entrar(s, u);
    } on ErrorGoogle catch (e) {
      if (!e.cancelado) _avisar(mensajes, e.mensaje);
    } on CuentaAjena catch (e) {
      await s.google.salir();
      _avisar(
        mensajes,
        'Esa cuenta no es la del dueño de este celular '
        '(${ocultarCorreo(e.correoDuenio)}).',
      );
    } finally {
      if (mounted) setState(() => _entrando = false);
    }
  }

  /// Devuelve `true` si restauró (la app se vuelve a abrir con esa base).
  Future<bool> _ofrecerRestaurar() async {
    final s = context.servicios;
    final List<InfoRespaldo> lista;
    try {
      lista = await s.respaldos.listar(pedir: true);
    } on ErrorRespaldo {
      return false;
    }
    if (lista.isEmpty || !mounted) return false;
    final r = lista.first;
    final si = await mostrarHoja<bool>(
      context,
      (hoja) => CuerpoHoja(
        titulo: 'HAY UN RESPALDO',
        hijos: [
          Text(
            'Esta cuenta tiene un respaldo del ${diaMes(r.fecha)} a las '
            '${horaCorta(r.fecha)}. ¿Traer esos datos a este celular?',
            style: Tipo.poppins(13, color: Colores.texto2),
          ),
          BotonPrimario(
            texto: 'Restaurar respaldo',
            alTocar: () => Navigator.of(hoja).pop(true),
          ),
          BotonContorno(
            texto: 'Empezar de cero',
            alTocar: () => Navigator.of(hoja).pop(false),
          ),
        ],
      ),
    );
    if (si != true || !mounted) return false;
    try {
      final bytes = await s.respaldos.bajar(r);
      if (!mounted) return false;
      await AppKeimy.restaurar(context, bytes);
      return true;
    } on ErrorRespaldo catch (e) {
      if (mounted) _avisar(ScaffoldMessenger.of(context), e.mensaje);
      return false;
    }
  }

  void _avisar(ScaffoldMessengerState m, String texto) {
    m.showSnackBar(SnackBar(content: Text(texto)));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        children: [
          const SizedBox(height: 52),
          // En el Figma el logo está en x 39, 4 px a la derecha del centro.
          const Padding(
            padding: EdgeInsets.only(left: 8),
            child: Logo(ancho: 320),
          ),
          const SizedBox(height: 5.43),
          Text('PUNTO DE VENTA', style: Tipo.bebas(40, tracking: 0.03)),
          const SizedBox(height: 12),
          SizedBox(
            width: 320,
            child: Text(
              'Toma pedidos, imprime la comanda y cobra la mesa desde el '
              'celular.',
              textAlign: TextAlign.center,
              style: Tipo.poppins(15, color: Colores.texto2, alto: 22),
            ),
          ),
          const SizedBox(height: 66),
          _BotonGoogle(
            cargando: _entrando,
            alTocar: _entrando ? null : _entrarConGoogle,
          ),
          const SizedBox(height: 12),
          BotonContorno(
            texto: 'Entrar con PIN de mesero',
            icono: Icono.lock,
            alTocar: () => context.push(Rutas.pin),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colores.superficie,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                const IconoSvg(Icono.cloud, tamano: 22, color: Colores.dorado),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Los datos viven en este celular y se respaldan en el '
                    'Google Drive del dueño. Sin servidor, sin mensualidad.',
                    style: Tipo.poppins(12, color: Colores.texto2, alto: 17),
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const IconoSvg(Icono.wifioff, tamano: 14, color: Colores.texto3),
              const SizedBox(width: 6),
              Text(
                'Funciona sin internet',
                style: Tipo.poppins(12, color: Colores.texto3),
              ),
            ],
          ),
          const SizedBox(height: 36),
        ],
      ),
    );
  }
}

class _BotonGoogle extends StatelessWidget {
  const _BotonGoogle({required this.alTocar, this.cargando = false});

  final VoidCallback? alTocar;
  final bool cargando;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: double.infinity,
      child: Pulsable(
        alTocar: alTocar,
        color: Colores.blanco,
        radio: 16,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (cargando)
              const SizedBox.square(
                dimension: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Colores.textoGoogle,
                ),
              )
            else
              const IconoSvg(Icono.google, tamano: 22),
            const SizedBox(width: 12),
            Text(
              'Continuar con Google',
              style: Tipo.poppins(
                16,
                peso: Peso.semibold,
                color: Colores.textoGoogle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// `keimy@gmail.com` → `ke***@gmail.com`.
String ocultarCorreo(String correo) {
  final at = correo.indexOf('@');
  if (at < 0) return correo;
  final usuario = correo.substring(0, at);
  final visible = usuario.length <= 2 ? usuario : usuario.substring(0, 2);
  return '$visible***${correo.substring(at)}';
}
