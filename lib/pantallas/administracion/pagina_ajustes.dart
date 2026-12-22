import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/marco.dart';
import '../../app/rutas.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/nav_inferior.dart';
import '../../datos/muestra.dart';

/// 12 · Ajustes y respaldo.
///
/// «Menú y precios» abre 11. El resto de opciones no tiene pantalla en el
/// Figma: la impresora llega en la fase 2 y el respaldo en la fase 5.
class PaginaAjustes extends StatefulWidget {
  const PaginaAjustes({super.key});

  @override
  State<PaginaAjustes> createState() => _PaginaAjustesState();
}

class _PaginaAjustesState extends State<PaginaAjustes> {
  var _respaldo = true;

  @override
  Widget build(BuildContext context) {
    return MarcoConNav(
      pestana: Pestana.ajustes,
      cuerpo: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 34),
        children: [
          const Encabezado(
            contexto: 'Solo visible para el dueño',
            titulo: 'AJUSTES',
          ),
          const SizedBox(height: 6),
          const _Cuenta(),
          const SizedBox(height: 12),
          _Respaldo(
            activo: _respaldo,
            alCambiar: (v) => setState(() => _respaldo = v),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(
              color: Colores.superficie,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                _Opcion(
                  icono: Icono.grid,
                  color: Colores.pagado,
                  fondo: Colores.pagado14,
                  titulo: 'Menú y precios',
                  detalle:
                      '${Muestra.catalogo.length} productos · recetas · '
                      'disponibilidad',
                  alTocar: () => context.push(Rutas.menu),
                ),
                _Opcion(
                  icono: Icono.printer,
                  color: Colores.fuego,
                  fondo: Colores.fuego14,
                  titulo: 'Impresora térmica',
                  detalle: '${Muestra.impresora} 58 mm · Bluetooth · conectada',
                  derecha: const _BotonProbar(),
                ),
                const _Opcion(
                  icono: Icono.qr,
                  color: Colores.nequi,
                  fondo: Colores.nequi14,
                  titulo: 'Medios de pago',
                  detalle: 'Nequi ${Muestra.telefonoNegocio} · QR cargado',
                ),
                const _Opcion(
                  icono: Icono.users,
                  color: Colores.dorado,
                  fondo: Colores.dorado14,
                  titulo: 'Usuarios y PIN',
                  detalle: 'Keimy (dueño) · Andrés (mesero)',
                ),
                _Opcion(
                  icono: Icono.grid,
                  color: Colores.pagado,
                  fondo: Colores.pagado14,
                  titulo: 'Mesas',
                  detalle:
                      '${Muestra.mesas.length} mesas + para llevar + '
                      'domicilio',
                ),
                const _Opcion(
                  icono: Icono.store,
                  color: Colores.fuego,
                  fondo: Colores.fuego14,
                  titulo: 'Datos del negocio',
                  detalle: 'Nombre, NIT opcional, pie de ticket',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Cuenta extends StatelessWidget {
  const _Cuenta();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: Colores.fuego,
              shape: BoxShape.circle,
            ),
            child: ExcludeSemantics(
              child: Text('K', style: Tipo.bebas(26, color: Colores.tinta)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Keimy · Dueño',
                  style: Tipo.poppins(15, peso: Peso.semibold),
                ),
                Text(
                  Muestra.correoDuenio,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Tipo.poppins(12, color: Colores.texto2),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text('Google', style: Tipo.poppins(11, color: Colores.texto3)),
        ],
      ),
    );
  }
}

class _Respaldo extends StatelessWidget {
  const _Respaldo({required this.activo, required this.alCambiar});

  final bool activo;
  final ValueChanged<bool> alCambiar;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colores.pagado08,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colores.pagado40),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const IconoSvg(Icono.cloud, tamano: 20, color: Colores.pagado),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Respaldo en Google Drive',
                  style: Tipo.poppins(14, peso: Peso.semibold),
                ),
              ),
              Interruptor(
                valor: activo,
                alCambiar: alCambiar,
                etiqueta: 'Respaldo en Google Drive',
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            Muestra.ultimoRespaldo,
            style: Tipo.poppins(12, color: Colores.texto2),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _BotonRespaldo(
                texto: 'Respaldar ahora',
                icono: Icono.cloud,
                color: Colores.pagado,
                tinta: Colores.tinta,
                peso: Peso.semibold,
              ),
              const SizedBox(width: 8),
              _BotonRespaldo(
                texto: 'Restaurar',
                icono: Icono.download,
                tinta: Colores.texto,
                peso: Peso.medium,
                borde: const BorderSide(color: Colores.borde),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BotonRespaldo extends StatelessWidget {
  const _BotonRespaldo({
    required this.texto,
    required this.icono,
    required this.tinta,
    required this.peso,
    this.color,
    this.borde,
  });

  final String texto;
  final Icono icono;
  final Color tinta;
  final FontWeight peso;
  final Color? color;
  final BorderSide? borde;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Pulsable(
        // Respaldar y restaurar llegan en la fase 5.
        alTocar: null,
        color: color,
        radio: 12,
        borde: borde,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconoSvg(icono, tamano: 16, color: tinta),
              const SizedBox(width: 6),
              Text(
                texto,
                style: Tipo.poppins(13, peso: peso, color: tinta),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Opcion extends StatelessWidget {
  const _Opcion({
    required this.icono,
    required this.color,
    required this.fondo,
    required this.titulo,
    required this.detalle,
    this.derecha,
    this.alTocar,
  });

  final Icono icono;
  final Color color;
  final Color fondo;
  final String titulo;
  final String detalle;

  /// Control propio a la derecha («Probar»); si no hay, va el chevron.
  final Widget? derecha;
  final VoidCallback? alTocar;

  @override
  Widget build(BuildContext context) {
    final fila = Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: fondo,
              borderRadius: BorderRadius.circular(10),
            ),
            child: IconoSvg(icono, tamano: 18, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titulo, style: Tipo.poppins(14, peso: Peso.medium)),
                Text(
                  detalle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Tipo.poppins(11, color: Colores.texto2),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // En el Figma el chevron queda a 18 px del borde y «Probar» a 12.
          if (derecha case final d?) ...[
            d,
            const SizedBox(width: 12),
          ] else ...[
            const IconoSvg(Icono.chev, tamano: 18, color: Colores.texto3),
            const SizedBox(width: 18),
          ],
        ],
      ),
    );
    if (derecha != null) return fila;
    // Las opciones sin pantalla en el Figma quedan sin acción por ahora.
    return Pulsable(alTocar: alTocar, radio: 12, etiqueta: titulo, child: fila);
  }
}

class _BotonProbar extends StatelessWidget {
  const _BotonProbar();

  @override
  Widget build(BuildContext context) {
    return Pulsable(
      // Imprimir una prueba llega en la fase 2.
      alTocar: null,
      color: Colores.superficie2,
      radio: 8,
      etiqueta: 'Probar impresora',
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Text('Probar', style: Tipo.poppins(11, peso: Peso.semibold)),
      ),
    );
  }
}
