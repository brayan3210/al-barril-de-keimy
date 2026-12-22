import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/marco.dart';
import '../../app/rutas.dart';
import '../../core/formato/dinero.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/nav_inferior.dart';
import '../../datos/modelos.dart';
import '../../datos/muestra.dart';

enum _Periodo {
  hoy('Hoy'),
  semana('Semana'),
  mes('Mes'),
  rango('Rango');

  const _Periodo(this.nombre);
  final String nombre;
}

/// 09 · Ventas (panel del dueño).
///
/// «Cerrar caja» abre 16. Los periodos distintos de «Hoy» no tienen diseño
/// y llegan con los turnos reales (fase 4).
class PaginaVentas extends StatelessWidget {
  const PaginaVentas({super.key});

  @override
  Widget build(BuildContext context) {
    const total = Muestra.ventasTurno;
    const anterior = Muestra.ventasSabadoAnterior;
    final variacion = ((total - anterior) * 100 / anterior).round();
    final promedio = (total / Muestra.ordenesCobradas / 100).round() * 100;

    return MarcoConNav(
      pestana: Pestana.ventas,
      cuerpo: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 114),
        children: [
          Encabezado(
            contexto: '${Muestra.diaTurno} · turno ${Muestra.horarioTurno}',
            titulo: 'VENTAS',
            derecha: [
              _BotonCerrarCaja(alTocar: () => context.push(Rutas.cierreCaja)),
            ],
          ),
          const SizedBox(height: 6),
          Segmentado<_Periodo>.filtro(
            opciones: _Periodo.values,
            valor: _Periodo.hoy,
            etiqueta: (p) => p.nombre,
            tamanoTexto: 13,
            alCambiar: (_) {},
          ),
          const SizedBox(height: 6),
          _TarjetaTotal(total: total, anterior: anterior, variacion: variacion),
          const SizedBox(height: 11),
          Row(
            children: [
              Expanded(
                child: _MiniDato(
                  titulo: 'Órdenes cobradas',
                  valor: '${Muestra.ordenesCobradas}',
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _MiniDato(
                  titulo: 'Ticket promedio',
                  valor: cop(promedio),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const _PorMedio(ventas: Muestra.ventasPorMedio),
          const SizedBox(height: 12),
          const _PorHora(),
        ],
      ),
    );
  }
}

class _BotonCerrarCaja extends StatelessWidget {
  const _BotonCerrarCaja({required this.alTocar});

  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Pulsable(
        alTocar: alTocar,
        color: Colores.dorado,
        radio: 12,
        child: Padding(
          padding: const EdgeInsets.only(left: 12, right: 14),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const IconoSvg(Icono.lock, tamano: 18, color: Colores.tinta),
              const SizedBox(width: 8),
              Text(
                'Cerrar caja',
                style: Tipo.poppins(13, peso: Peso.bold, color: Colores.tinta),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final _rotulo = Tipo.poppins(
  11,
  peso: Peso.semibold,
  color: Colores.texto2,
  tracking: 0.08,
);

class _TarjetaTotal extends StatelessWidget {
  const _TarjetaTotal({
    required this.total,
    required this.anterior,
    required this.variacion,
  });

  final int total;
  final int anterior;
  final int variacion;

  @override
  Widget build(BuildContext context) {
    final sube = variacion >= 0;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colores.fuego35),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('VENTAS DEL TURNO', style: _rotulo),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  cop(total),
                  style: Tipo.bebas(48, color: Colores.dorado, alto: 50),
                ),
              ),
              // El Figma solo dibuja el caso de subida.
              Semantics(
                label: '${sube ? 'Sube' : 'Baja'} $variacion %',
                excludeSemantics: true,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colores.pagado14,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const IconoSvg(
                        Icono.up,
                        tamano: 14,
                        color: Colores.pagado,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${sube ? '+' : ''}$variacion%',
                        style: Tipo.poppins(
                          12,
                          peso: Peso.semibold,
                          color: Colores.pagado,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'vs. sábado anterior (${cop(anterior)})',
            style: Tipo.poppins(12, color: Colores.texto2),
          ),
        ],
      ),
    );
  }
}

class _MiniDato extends StatelessWidget {
  const _MiniDato({required this.titulo, required this.valor});

  final String titulo;
  final String valor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(titulo, style: Tipo.poppins(12, color: Colores.texto2)),
          const SizedBox(height: 2),
          Text(valor, style: Tipo.bebas(28)),
        ],
      ),
    );
  }
}

Color _colorMedio(MedioPago m) => switch (m) {
  MedioPago.efectivo => Colores.pagado,
  MedioPago.nequi => Colores.nequi,
  MedioPago.qr => Colores.fuego,
};

/// «Por medio de pago»: barra repartida y leyenda con valor y porcentaje
/// (el color nunca va solo: cada medio lleva su nombre).
class _PorMedio extends StatelessWidget {
  const _PorMedio({required this.ventas});

  final Map<MedioPago, int> ventas;

  @override
  Widget build(BuildContext context) {
    final total = ventas.values.fold(0, (s, v) => s + v);
    final medios = ventas.entries.toList();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Por medio de pago',
            style: Tipo.poppins(14, peso: Peso.semibold),
          ),
          const SizedBox(height: 12),
          ExcludeSemantics(
            child: SizedBox(
              height: 12,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (i, e) in medios.indexed) ...[
                    if (i > 0) const SizedBox(width: 3),
                    Expanded(
                      flex: e.value,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: _colorMedio(e.key),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          for (final (i, e) in medios.indexed) ...[
            if (i > 0) const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: _colorMedio(e.key),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(e.key.nombre, style: Tipo.poppins(13))),
                Text(
                  '${cop(e.value)}  ·  ${(e.value * 100 / total).round()}%',
                  style: Tipo.poppins(13, peso: Peso.semibold),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _PorHora extends StatelessWidget {
  const _PorHora();

  static const _altoPico = 70.0;

  @override
  Widget build(BuildContext context) {
    const barras = Muestra.barrasPorHora;
    final pico = barras.map((b) => b.alto).reduce((a, b) => a > b ? a : b);
    final resumen = 'Pico ${Muestra.horaPico} · ${cop(Muestra.ventasHoraPico)}';
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  'Ventas por hora',
                  style: Tipo.poppins(14, peso: Peso.semibold),
                ),
              ),
              Text(resumen, style: Tipo.poppins(12, color: Colores.fuego)),
            ],
          ),
          const SizedBox(height: 10),
          Semantics(
            label: 'Ventas por hora, de 6 p. m. a 12 a. m. $resumen',
            excludeSemantics: true,
            child: SizedBox(
              height: 96,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (final b in barras)
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 28,
                          height: b.alto / pico * _altoPico,
                          decoration: BoxDecoration(
                            color: b.alto == pico
                                ? Colores.fuego
                                : Colores.fuego45,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          b.hora,
                          style: Tipo.poppins(10, color: Colores.texto2),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
