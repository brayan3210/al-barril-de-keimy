import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/marco.dart';
import '../../app/rutas.dart';
import '../../core/formato/tiempo.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/nav_inferior.dart';
import '../../datos/modelos.dart';
import '../../datos/muestra.dart';

enum _Filtro { pendientes, listas, todas }

/// 13 · Comandas (cola de cocina).
///
/// «Reintentar» y «Reimprimir» abren 14. La comanda que no se imprimió va
/// resaltada en naranja. El filtro y «Lista» cambian el estado de las
/// comandas: se conectan en la fase 2, con la base local.
class PaginaComandas extends StatelessWidget {
  const PaginaComandas({super.key});

  @override
  Widget build(BuildContext context) {
    final comandas = Muestra.comandas;
    final pendientes = comandas.length;

    return MarcoConNav(
      pestana: Pestana.comandas,
      cuerpo: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Encabezado(
            contexto: 'Cocina · $pendientes pendientes',
            titulo: 'COMANDAS',
            derecha: const [
              ChipAviso(
                icono: Icono.bt,
                tamanoIcono: 14,
                texto: 'Impresora OK',
                fondo: Colores.pagado12,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Segmentado<_Filtro>.filtro(
            opciones: _Filtro.values,
            valor: _Filtro.pendientes,
            etiqueta: (f) => switch (f) {
              _Filtro.pendientes => 'Pendientes · $pendientes',
              _Filtro.listas => 'Listas · ${Muestra.comandasListas}',
              _Filtro.todas => 'Todas',
            },
            alCambiar: (_) {},
          ),
          const SizedBox(height: 6),
          for (final (i, c) in comandas.indexed) ...[
            if (i > 0) const SizedBox(height: 10),
            _TarjetaComanda(
              comanda: c,
              alImprimir: () => context.push(Rutas.imprimirComanda),
            ),
          ],
        ],
      ),
    );
  }
}

class _TarjetaComanda extends StatelessWidget {
  const _TarjetaComanda({required this.comanda, required this.alImprimir});

  final Comanda comanda;
  final VoidCallback alImprimir;

  @override
  Widget build(BuildContext context) {
    final fallo = comanda.fallo;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(18),
        border: fallo
            ? Border.all(color: Colores.fuego, width: 1.5)
            : Border.all(color: Colores.borde),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(comanda.titulo, style: Tipo.bebas(26, tracking: 0.02)),
                    Text(
                      comanda.responsable,
                      style: Tipo.poppins(11, color: Colores.texto2),
                    ),
                  ],
                ),
              ),
              _ChipEspera(espera: comanda.espera, urgente: fallo),
            ],
          ),
          const SizedBox(height: 10),
          for (final (i, l) in comanda.lineas.indexed) ...[
            if (i > 0) const SizedBox(height: 4),
            Text(
              '${l.cantidad}×  ${l.producto.nombre}',
              style: Tipo.poppins(14, peso: Peso.semibold),
            ),
            if (l.notas.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(left: 26),
                child: Row(
                  children: [
                    const IconoSvg(Icono.msg, tamano: 11, color: Colores.fuego),
                    const SizedBox(width: 4),
                    Text(
                      l.notas.join(' · '),
                      style: Tipo.poppins(11, color: Colores.fuego),
                    ),
                  ],
                ),
              ),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    IconoSvg(
                      fallo ? Icono.alert : Icono.check,
                      tamano: 13,
                      color: fallo ? Colores.alerta : Colores.pagado,
                    ),
                    const SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        fallo
                            ? 'No se imprimió'
                            : 'Impresa ${horaCorta(comanda.impresa!)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Tipo.poppins(
                          11,
                          peso: Peso.medium,
                          color: fallo ? Colores.alerta : Colores.pagado,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (fallo)
                _BotonComanda(
                  icono: Icono.refresh,
                  texto: 'Reintentar',
                  color: Colores.alerta,
                  borde: Colores.alerta,
                  alTocar: alImprimir,
                )
              else
                _BotonComanda(
                  icono: Icono.printer,
                  texto: 'Reimprimir',
                  color: Colores.texto,
                  borde: Colores.borde,
                  alTocar: alImprimir,
                ),
              const SizedBox(width: 6),
              const _BotonComanda(
                icono: Icono.check,
                texto: 'Lista',
                color: Colores.tinta,
                fondo: Colores.pagado,
                separacion: 4,
                peso: Peso.bold,
                alTocar: null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChipEspera extends StatelessWidget {
  const _ChipEspera({required this.espera, required this.urgente});

  final Duration espera;
  final bool urgente;

  @override
  Widget build(BuildContext context) {
    final color = urgente ? Colores.fuego : Colores.texto2;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: urgente ? Colores.fuego16 : Colores.superficie2,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconoSvg(Icono.clock, tamano: 12, color: color),
          const SizedBox(width: 4),
          Text(
            tiempoMesa(espera),
            style: Tipo.poppins(11, peso: Peso.semibold, color: color),
          ),
        ],
      ),
    );
  }
}

class _BotonComanda extends StatelessWidget {
  const _BotonComanda({
    required this.icono,
    required this.texto,
    required this.color,
    required this.alTocar,
    this.borde,
    this.fondo,
    this.separacion = 5,
    this.peso = Peso.semibold,
  });

  final Icono icono;
  final String texto;
  final Color color;
  final VoidCallback? alTocar;
  final Color? borde;
  final Color? fondo;
  final double separacion;
  final FontWeight peso;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: Pulsable(
        alTocar: alTocar,
        color: fondo,
        radio: 10,
        borde: borde == null ? null : BorderSide(color: borde!),
        child: Padding(
          // 10 del diseño + 1 del borde cuando lo hay.
          padding: EdgeInsets.symmetric(horizontal: borde == null ? 10 : 11),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconoSvg(icono, tamano: 14, color: color),
              SizedBox(width: separacion),
              Text(
                texto,
                style: Tipo.poppins(12, peso: peso, color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
