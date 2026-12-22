import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/marco.dart';
import '../../app/rutas.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/nav_inferior.dart';
import '../../datos/modelos.dart';
import '../../datos/muestra.dart';

/// Cantidad como en el Figma: `30 und`, `3,5 kg`.
String cantidadExistencia(double valor, String unidad) {
  final numero = valor == valor.roundToDouble()
      ? valor.toStringAsFixed(0)
      : valor.toString().replaceAll('.', ',');
  return '$numero $unidad';
}

Color _colorNivel(NivelExistencia n) => switch (n) {
  NivelExistencia.bien => Colores.pagado,
  NivelExistencia.cerca => Colores.dorado,
  NivelExistencia.bajo => Colores.alerta,
};

/// 10 · Inventario.
///
/// «Entrada de mercancía» abre 17. La búsqueda y los filtros no tienen
/// pantalla en el Figma y llegan con el inventario real (fase 5).
class PaginaInventario extends StatelessWidget {
  const PaginaInventario({super.key});

  @override
  Widget build(BuildContext context) {
    const existencias = Muestra.existencias;
    final bajas = existencias
        .where((e) => e.nivel == NivelExistencia.bajo)
        .toList();

    return MarcoConNav(
      pestana: Pestana.inventario,
      margenFlotante: 16,
      flotante: _BotonEntrada(
        alTocar: () => context.push(Rutas.entradaMercancia),
      ),
      cuerpo: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 84),
        children: [
          Encabezado(
            contexto: 'Se descuenta solo con cada venta',
            titulo: 'INVENTARIO',
            derecha: [
              BotonIcono(
                icono: Icono.search,
                etiqueta: 'Buscar producto',
                alTocar: null,
              ),
            ],
          ),
          const SizedBox(height: 6),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            child: Row(
              children: [
                const _ChipFiltro(texto: 'Todo', activo: true),
                const SizedBox(width: 8),
                const _ChipFiltro(texto: 'Bebidas'),
                const SizedBox(width: 8),
                const _ChipFiltro(texto: 'Insumos'),
                const SizedBox(width: 8),
                _ChipFiltro(
                  texto: 'Bajo stock · ${bajas.length}',
                  alerta: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (bajas.isNotEmpty) ...[
            _Alerta(bajas: bajas),
            const SizedBox(height: 7),
          ],
          for (final (i, e) in existencias.indexed) ...[
            if (i > 0) const SizedBox(height: 8),
            _FilaExistencia(existencia: e),
          ],
        ],
      ),
    );
  }
}

class _ChipFiltro extends StatelessWidget {
  const _ChipFiltro({
    required this.texto,
    this.activo = false,
    this.alerta = false,
  });

  final String texto;
  final bool activo;
  final bool alerta;

  @override
  Widget build(BuildContext context) {
    final (fondo, tinta) = activo
        ? (Colores.fuego, Colores.tinta)
        : alerta
        ? (Colores.alerta14, Colores.alerta)
        : (Colores.superficie, Colores.texto2);
    return SizedBox(
      height: 36,
      child: Pulsable(
        // Filtrar llega en la fase 5.
        alTocar: () {},
        color: fondo,
        radio: 20,
        seleccionado: activo,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Center(
            widthFactor: 1,
            child: Text(
              texto,
              style: Tipo.poppins(13, peso: Peso.semibold, color: tinta),
            ),
          ),
        ),
      ),
    );
  }
}

class _Alerta extends StatelessWidget {
  const _Alerta({required this.bajas});

  final List<Existencia> bajas;

  @override
  Widget build(BuildContext context) {
    // Los insumos van en minúscula y las marcas como se escriben.
    final nombres = [
      for (final e in bajas)
        e.tipo == TipoExistencia.insumo ? e.nombre.toLowerCase() : e.nombre,
    ].join(', ');
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colores.alerta10,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colores.alerta40),
      ),
      child: Row(
        children: [
          const IconoSvg(Icono.alert, tamano: 20, color: Colores.alerta),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${bajas.length} productos por agotarse',
                  style: Tipo.poppins(
                    14,
                    peso: Peso.semibold,
                    color: Colores.alerta,
                  ),
                ),
                Text(
                  nombres,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Tipo.poppins(12, color: Colores.texto2),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilaExistencia extends StatelessWidget {
  const _FilaExistencia({required this.existencia});

  final Existencia existencia;

  @override
  Widget build(BuildContext context) {
    final e = existencia;
    final color = _colorNivel(e.nivel);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        e.nombre,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Tipo.poppins(14, peso: Peso.semibold),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      e.tipo.nombre,
                      style: Tipo.poppins(10, color: Colores.texto3),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ExcludeSemantics(
                  child: Container(
                    height: 6,
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: Colores.superficie2,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: FractionallySizedBox(
                      widthFactor: e.llenado,
                      heightFactor: 1,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 96,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  cantidadExistencia(e.cantidad, e.unidad),
                  style: Tipo.bebas(24, color: color),
                ),
                Text(
                  'mín. ${cantidadExistencia(e.minimo, e.unidad)}',
                  style: Tipo.poppins(10, color: Colores.texto3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BotonEntrada extends StatelessWidget {
  const _BotonEntrada({required this.alTocar});

  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Colores.sombraFuego35,
            offset: Offset(0, 6),
            // Desenfoque 20 del Figma (CSS) = sigma 10 en Flutter.
            blurRadius: 16.5,
          ),
        ],
      ),
      child: SizedBox(
        height: 52,
        child: Pulsable(
          alTocar: alTocar,
          color: Colores.fuego,
          radio: 18,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const IconoSvg(Icono.plus, tamano: 20, color: Colores.tinta),
                const SizedBox(width: 8),
                Text(
                  'Entrada de mercancía',
                  style: Tipo.poppins(
                    15,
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
