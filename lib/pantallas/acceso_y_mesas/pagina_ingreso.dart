import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../app/sesion.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/decoracion.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/logo.dart';

/// 01 · Ingreso con Google.
///
/// El dueño entra con su cuenta de Google; el mesero va al teclado de PIN.
/// El ingreso real con Google llega en la fase 1.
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

class _Contenido extends StatelessWidget {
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
            alTocar: () {
              AlcanceSesion.de(context).entrarComoDuenio();
              context.go(Rutas.mesas);
            },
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
  const _BotonGoogle({required this.alTocar});

  final VoidCallback alTocar;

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
