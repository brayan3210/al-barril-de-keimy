import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/marco.dart';
import '../../app/rutas.dart';
import '../../core/formato/dinero.dart';
import '../../core/formato/tiempo.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/decoracion.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/nav_inferior.dart';
import '../../datos/modelos.dart';
import '../../datos/muestra.dart';
import 'hoja_nueva_orden.dart';
import 'hoja_sesion.dart';

/// 02 · Mesas (inicio).
///
/// Mesa libre → tomar pedido. Mesa ocupada o por cobrar → revisar orden.
/// Para llevar, Domicilio y «Nueva orden» abren la hoja 02b.
class PaginaMesas extends StatelessWidget {
  const PaginaMesas({super.key});

  @override
  Widget build(BuildContext context) {
    const mesas = Muestra.mesas;
    int contar(EstadoMesa e) => mesas.where((m) => m.estado == e).length;

    return MarcoConNav(
      pestana: Pestana.mesas,
      flotante: _BotonNuevaOrden(
        alTocar: () => abrirNuevaOrden(context, TipoOrden.mesa),
      ),
      cuerpo: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 104),
        children: [
          Encabezado(
            contexto: 'Turno abierto · ${horaCorta(Muestra.turnoAbierto)}',
            titulo: 'MESAS',
            derecha: [
              const ChipRespaldo(),
              AvatarUsuario(alTocar: () => abrirHojaSesion(context)),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ChipConteo(
                texto: 'Libres ${contar(EstadoMesa.libre)}',
                color: Colores.pagado,
                fondo: Colores.pagado14,
              ),
              ChipConteo(
                texto: 'Ocupadas ${contar(EstadoMesa.ocupada)}',
                color: Colores.fuego,
                fondo: Colores.fuego14,
              ),
              ChipConteo(
                texto: 'Por cobrar ${contar(EstadoMesa.porCobrar)}',
                color: Colores.dorado,
                fondo: Colores.dorado14,
              ),
            ],
          ),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, limites) {
              // Tres columnas de 108 px con 13 px entre ellas (350 px).
              final ancho = (limites.maxWidth - 26) / 3;
              return Wrap(
                spacing: 13,
                runSpacing: 13,
                children: [
                  for (final mesa in mesas)
                    SizedBox(
                      width: ancho,
                      height: 118,
                      child: TarjetaMesa(
                        mesa: mesa,
                        alTocar: () => context.push(
                          mesa.estado == EstadoMesa.libre
                              ? Rutas.tomarPedido
                              : Rutas.revisarOrden,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 48),
          Row(
            children: [
              Expanded(
                child: _TarjetaSinMesa(
                  icono: Icono.bag,
                  titulo: 'Para llevar',
                  detalle: '${Muestra.paraLlevarAbiertos} abiertos',
                  alTocar: () => abrirNuevaOrden(context, TipoOrden.paraLlevar),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _TarjetaSinMesa(
                  icono: Icono.bike,
                  titulo: 'Domicilio',
                  detalle: '${Muestra.domiciliosEnCamino} en camino',
                  alTocar: () => abrirNuevaOrden(context, TipoOrden.domicilio),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Tarjeta de mesa (108 × 118): libre con borde punteado verde, ocupada en
/// naranja y por cobrar en dorado. El estado se dice con color y con texto.
class TarjetaMesa extends StatelessWidget {
  const TarjetaMesa({super.key, required this.mesa, required this.alTocar});

  final Mesa mesa;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final (color, fondo, borde) = switch (mesa.estado) {
      EstadoMesa.libre => (
        Colores.pagado,
        Colores.superficie,
        Colores.pagado35,
      ),
      EstadoMesa.ocupada => (Colores.fuego, Colores.fuego12, Colores.fuego90),
      EstadoMesa.porCobrar => (
        Colores.dorado,
        Colores.dorado12,
        Colores.dorado90,
      ),
    };
    final libre = mesa.estado == EstadoMesa.libre;
    final estado = switch (mesa.estado) {
      EstadoMesa.libre => 'libre',
      EstadoMesa.ocupada => 'ocupada',
      EstadoMesa.porCobrar => 'por cobrar',
    };

    // Relleno 12 + borde 1.5. Abajo no se reserva: en el Figma la hora
    // entra en el relleno inferior y la tarjeta recorta (118 px fijos).
    final contenido = Padding(
      padding: const EdgeInsets.fromLTRB(13.5, 13.5, 13.5, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'MESA',
                  style: Tipo.poppins(
                    10,
                    peso: Peso.semibold,
                    color: Colores.texto2,
                    tracking: 0.06,
                  ),
                ),
              ),
              Punto(color: color, tamano: 10),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            '${mesa.numero}',
            style: Tipo.bebas(
              40,
              color: libre ? Colores.texto : color,
              alto: 42,
            ),
          ),
          const SizedBox(height: 2),
          if (libre)
            Text(
              'Libre',
              style: Tipo.poppins(12, peso: Peso.medium, color: Colores.pagado),
            )
          else ...[
            Text(cop(mesa.total), style: Tipo.poppins(13, peso: Peso.semibold)),
            const SizedBox(height: 2),
            Row(
              children: [
                const IconoSvg(Icono.clock, tamano: 11, color: Colores.texto2),
                const SizedBox(width: 4),
                Text(
                  tiempoMesa(mesa.tiempo),
                  style: Tipo.poppins(10, color: Colores.texto2),
                ),
              ],
            ),
          ],
        ],
      ),
    );

    final tarjeta = Pulsable(
      alTocar: alTocar,
      color: fondo,
      radio: 18,
      borde: libre ? null : BorderSide(color: borde, width: 1.5),
      etiqueta: libre
          ? 'Mesa ${mesa.numero}, $estado'
          : 'Mesa ${mesa.numero}, $estado, ${cop(mesa.total)}, '
                '${tiempoMesa(mesa.tiempo)}',
      child: ExcludeSemantics(child: contenido),
    );

    return libre
        ? BordePunteado(color: borde, radio: 18, child: tarjeta)
        : tarjeta;
  }
}

class _TarjetaSinMesa extends StatelessWidget {
  const _TarjetaSinMesa({
    required this.icono,
    required this.titulo,
    required this.detalle,
    required this.alTocar,
  });

  final Icono icono;
  final String titulo;
  final String detalle;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: Pulsable(
        alTocar: alTocar,
        color: Colores.superficie,
        radio: 16,
        borde: const BorderSide(color: Colores.borde),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colores.fuego15,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconoSvg(icono, tamano: 20, color: Colores.fuego),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      titulo,
                      maxLines: 1,
                      style: Tipo.poppins(14, peso: Peso.semibold),
                    ),
                    Text(
                      detalle,
                      maxLines: 1,
                      style: Tipo.poppins(11, color: Colores.texto2),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BotonNuevaOrden extends StatelessWidget {
  const _BotonNuevaOrden({required this.alTocar});

  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colores.sombraFuego,
            offset: Offset(0, 8),
            // Desenfoque 24 del Figma (CSS) = sigma 12 en Flutter.
            blurRadius: 20,
          ),
        ],
      ),
      child: SizedBox(
        height: 56,
        child: Pulsable(
          alTocar: alTocar,
          color: Colores.fuego,
          radio: 20,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const IconoSvg(Icono.plus, tamano: 22, color: Colores.tinta),
                const SizedBox(width: 8),
                Text(
                  'Nueva orden',
                  style: Tipo.poppins(
                    16,
                    peso: Peso.bold,
                    color: Colores.tinta,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
