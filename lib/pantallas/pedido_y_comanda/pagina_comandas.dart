import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/marco.dart';
import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../core/formato/tiempo.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/latido.dart';
import '../../core/widgets/nav_inferior.dart';
import '../../datos/modelos.dart';
import '../../servicios/impresion/impresora.dart';

enum _Filtro { pendientes, listas, todas }

/// 13 · Comandas (cola de cocina del turno).
///
/// «Reintentar» y «Reimprimir» abren 14. La comanda que no se imprimió va
/// resaltada en naranja. «Lista» la pasa a Listas (y se puede devolver).
class PaginaComandas extends StatefulWidget {
  const PaginaComandas({super.key});

  @override
  State<PaginaComandas> createState() => _PaginaComandasState();
}

class _PaginaComandasState extends State<PaginaComandas> {
  var _filtro = _Filtro.pendientes;
  late final _comandas = context.servicios.ordenes.verComandas();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Comanda>>(
      stream: _comandas,
      builder: (context, foto) =>
          Latido(hijo: (_) => _pantalla(foto.data ?? const [])),
    );
  }

  Widget _pantalla(List<Comanda> todas) {
    final pendientes = todas.where((c) => c.lista == null).toList();
    final listas = todas.where((c) => c.lista != null).toList();
    final visibles = switch (_filtro) {
      _Filtro.pendientes => pendientes,
      // Las listas más recientes primero.
      _Filtro.listas => listas.reversed.toList(),
      _Filtro.todas => todas,
    };
    final impresion = context.servicios.impresion;

    return MarcoConNav(
      pestana: Pestana.comandas,
      cuerpo: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Encabezado(
            contexto: 'Cocina · ${pendientes.length} pendientes',
            titulo: 'COMANDAS',
            derecha: [
              ListenableBuilder(
                listenable: impresion,
                builder: (_, _) => switch (impresion.estado) {
                  EstadoImpresora.conectada => const ChipAviso(
                    icono: Icono.bt,
                    tamanoIcono: 14,
                    texto: 'Impresora OK',
                    fondo: Colores.pagado12,
                  ),
                  EstadoImpresora.elegida => const ChipAviso(
                    icono: Icono.bt,
                    tamanoIcono: 14,
                    texto: 'Sin probar',
                    color: Colores.dorado,
                    fondo: Colores.dorado12,
                  ),
                  _ => const ChipAviso(
                    icono: Icono.bt,
                    tamanoIcono: 14,
                    texto: 'Sin impresora',
                    color: Colores.alerta,
                    fondo: Colores.alerta14,
                  ),
                },
              ),
            ],
          ),
          const SizedBox(height: 6),
          Segmentado<_Filtro>.filtro(
            opciones: _Filtro.values,
            valor: _filtro,
            etiqueta: (f) => switch (f) {
              _Filtro.pendientes => 'Pendientes · ${pendientes.length}',
              _Filtro.listas => 'Listas · ${listas.length}',
              _Filtro.todas => 'Todas',
            },
            alCambiar: (f) => setState(() => _filtro = f),
          ),
          const SizedBox(height: 6),
          if (visibles.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 24),
              child: Text(
                _filtro == _Filtro.pendientes
                    ? 'Nada pendiente en cocina.'
                    : 'Aún no hay comandas en este turno.',
                textAlign: TextAlign.center,
                style: Tipo.poppins(13, color: Colores.texto3),
              ),
            ),
          for (final (i, c) in visibles.indexed) ...[
            if (i > 0) const SizedBox(height: 10),
            _TarjetaComanda(
              comanda: c,
              alImprimir: () => context.push(Rutas.reimprimir(c.id)),
              alLista: () => context.servicios.ordenes.marcarLista(
                c.id,
                lista: c.lista == null,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _TarjetaComanda extends StatelessWidget {
  const _TarjetaComanda({
    required this.comanda,
    required this.alImprimir,
    required this.alLista,
  });

  final Comanda comanda;
  final VoidCallback alImprimir;
  final VoidCallback alLista;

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
              '${l.cantidad}×  ${l.nombre}',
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
              if (comanda.lista == null)
                _BotonComanda(
                  icono: Icono.check,
                  texto: 'Lista',
                  color: Colores.tinta,
                  fondo: Colores.pagado,
                  separacion: 4,
                  peso: Peso.bold,
                  alTocar: alLista,
                )
              else
                _BotonComanda(
                  icono: Icono.refresh,
                  texto: 'Devolver',
                  color: Colores.texto,
                  borde: Colores.borde,
                  alTocar: alLista,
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
