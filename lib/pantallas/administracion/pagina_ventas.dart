import 'dart:io';

import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/marco.dart';
import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../core/formato/dinero.dart';
import '../../core/formato/tiempo.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/nav_inferior.dart';
import '../../datos/base/base_datos.dart';
import '../../datos/repos/repo_ordenes.dart';
import '../../datos/repos/repo_turnos.dart';
import '../../servicios/exportar_csv.dart';

enum _Periodo {
  hoy('Hoy'),
  semana('Semana'),
  mes('Mes'),
  rango('Rango');

  const _Periodo(this.nombre);
  final String nombre;
}

/// Lo que muestra 09 para el período elegido.
class _Datos {
  const _Datos({
    required this.contexto,
    required this.titulo,
    required this.resumen,
    required this.turnoAbierto,
    this.turnos = const [],
    this.anterior,
    this.comparacion,
  });

  /// Turnos del período (para exportar).
  final List<int> turnos;

  final String contexto;
  final String titulo;
  final ResumenVentas resumen;

  /// Hay un turno abierto (se puede cerrar caja).
  final bool turnoAbierto;

  /// Ventas del período anterior equivalente (`null` si no hay).
  final int? anterior;

  /// `sábado anterior`, `semana anterior`, `mes anterior`.
  final String? comparacion;
}

/// 09 · Ventas (panel del dueño).
///
/// Ventas = lo cobrado. «Hoy» es el turno abierto (o el último), comparado
/// con el del mismo día de la semana anterior; «Semana», «Mes» y «Rango»
/// suman los turnos del período. «Cerrar caja» abre 16.
class PaginaVentas extends StatefulWidget {
  const PaginaVentas({super.key});

  @override
  State<PaginaVentas> createState() => _PaginaVentasState();
}

class _PaginaVentasState extends State<PaginaVentas> {
  var _periodo = _Periodo.hoy;
  DateTimeRange? _rango;
  late Stream<_Datos> _datos = _vigilar();

  /// La carga en vivo usa los servicios ya tomados (no el `context`, que
  /// puede ya no existir cuando llega un cambio).
  Stream<_Datos> _vigilar() {
    final s = context.servicios;
    return vigilarBase(s.db, [
      s.db.pagos,
      s.db.ordenes,
      s.db.turnos,
      s.db.ordenItems,
    ], () => _cargar(s));
  }

  Future<_Datos> _cargar(Servicios s) async {
    final turnos = s.turnos;
    final ahora = s.reloj.ahora();
    final abierto = await s.ordenes.turnoAbierto();
    switch (_periodo) {
      case _Periodo.hoy:
        final t = await turnos.actualOUltimo();
        if (t == null) {
          return _Datos(
            contexto: 'Aún no hay turnos',
            titulo: 'VENTAS DEL TURNO',
            resumen: ResumenVentas.vacio,
            turnoAbierto: false,
          );
        }
        final fin = t.cierre ?? ahora;
        final previo = await turnos.semanaAnterior(t);
        return _Datos(
          contexto:
              '${diaLargo(t.apertura)} · turno ${horaRedonda(t.apertura)} – '
              '${horaRedonda(fin)}',
          titulo: 'VENTAS DEL TURNO',
          resumen: await turnos.resumen([t.id]),
          turnoAbierto: abierto != null,
          turnos: [t.id],
          anterior: previo == null
              ? null
              : (await turnos.resumen([previo.id])).ventas,
          comparacion: '${nombreDia(t.apertura)} anterior',
        );
      case _Periodo.semana:
        final hoy = DateTime(ahora.year, ahora.month, ahora.day);
        final desde = hoy.subtract(const Duration(days: 6));
        final hasta = hoy.add(const Duration(days: 1));
        final ids = await turnos.turnosEntre(desde, hasta);
        final antes = await turnos.turnosEntre(
          desde.subtract(const Duration(days: 7)),
          desde,
        );
        return _Datos(
          contexto: 'Últimos 7 días · ${_turnos(ids.length)}',
          titulo: 'VENTAS DE LA SEMANA',
          resumen: await turnos.resumen(ids),
          turnoAbierto: abierto != null,
          turnos: ids,
          anterior: antes.isEmpty ? null : (await turnos.resumen(antes)).ventas,
          comparacion: 'semana anterior',
        );
      case _Periodo.mes:
        final desde = DateTime(ahora.year, ahora.month);
        final hasta = DateTime(ahora.year, ahora.month + 1);
        final ids = await turnos.turnosEntre(desde, hasta);
        final antes = await turnos.turnosEntre(
          DateTime(ahora.year, ahora.month - 1),
          desde,
        );
        return _Datos(
          contexto: '${mesLargo(ahora)} · ${_turnos(ids.length)}',
          titulo: 'VENTAS DEL MES',
          resumen: await turnos.resumen(ids),
          turnoAbierto: abierto != null,
          turnos: ids,
          anterior: antes.isEmpty ? null : (await turnos.resumen(antes)).ventas,
          comparacion: 'mes anterior',
        );
      case _Periodo.rango:
        final r = _rango!;
        final ids = await turnos.turnosEntre(
          r.start,
          r.end.add(const Duration(days: 1)),
        );
        return _Datos(
          contexto:
              '${diaMes(r.start)} – ${diaMes(r.end)} · ${_turnos(ids.length)}',
          titulo: 'VENTAS DEL RANGO',
          resumen: await turnos.resumen(ids),
          turnoAbierto: abierto != null,
          turnos: ids,
        );
    }
  }

  static String _turnos(int n) => n == 1 ? '1 turno' : '$n turnos';

  Future<void> _elegir(_Periodo p) async {
    if (p == _Periodo.rango) {
      final ahora = context.servicios.reloj.ahora();
      final r = await showDateRangePicker(
        context: context,
        firstDate: DateTime(2026),
        lastDate: ahora,
        initialDateRange: _rango,
        helpText: 'Rango de fechas',
        saveText: 'Ver ventas',
      );
      if (r == null || !mounted) return;
      _rango = r;
    }
    setState(() {
      _periodo = p;
      _datos = _vigilar();
    });
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<_Datos>(
      stream: _datos,
      builder: (context, foto) {
        final d = foto.data;
        if (d == null) {
          return const MarcoConNav(
            pestana: Pestana.ventas,
            cuerpo: SizedBox.shrink(),
          );
        }
        return _pantalla(d);
      },
    );
  }

  Widget _pantalla(_Datos d) {
    final r = d.resumen;
    final anterior = d.anterior;
    final variacion = anterior == null || anterior == 0
        ? null
        : ((r.ventas - anterior) * 100 / anterior).round();

    return MarcoConNav(
      pestana: Pestana.ventas,
      cuerpo: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 34),
        children: [
          Encabezado(
            contexto: d.contexto,
            titulo: 'VENTAS',
            derecha: [
              if (d.turnoAbierto)
                _BotonCerrarCaja(alTocar: () => context.push(Rutas.cierreCaja)),
            ],
          ),
          const SizedBox(height: 6),
          Segmentado<_Periodo>.filtro(
            opciones: _Periodo.values,
            valor: _periodo,
            etiqueta: (p) => p.nombre,
            tamanoTexto: 13,
            alCambiar: _elegir,
          ),
          const SizedBox(height: 6),
          _TarjetaTotal(
            titulo: d.titulo,
            total: r.ventas,
            anterior: anterior,
            variacion: variacion,
            comparacion: d.comparacion,
          ),
          const SizedBox(height: 11),
          Row(
            children: [
              Expanded(
                child: _MiniDato(
                  titulo: 'Órdenes cobradas',
                  valor: '${r.cobradas}',
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _MiniDato(
                  titulo: 'Ticket promedio',
                  valor: cop(r.promedio),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          _PorMedio(
            ventas: {
              for (final m in MetodoPago.values)
                if (r.medio(m) > 0) m: r.medio(m),
            },
          ),
          const SizedBox(height: 12),
          _PorHora(barras: r.porHora),
          const SizedBox(height: 12),
          BotonContorno(
            texto: 'Exportar ventas para el contador (CSV)',
            icono: Icono.share,
            alto: 48,
            radio: 14,
            tamanoTexto: 13,
            tamanoIcono: 18,
            separacion: 8,
            alTocar: r.cobradas == 0 ? null : () => _exportar(d),
          ),
        ],
      ),
    );
  }

  /// Comparte un CSV con las órdenes cobradas del período (Excel, Sheets o
  /// correo, desde el menú de Android).
  Future<void> _exportar(_Datos d) async {
    final s = context.servicios;
    final mensajes = ScaffoldMessenger.of(context);
    try {
      final filas = await s.turnos.ventasDetalladas(d.turnos);
      final carpeta = await getTemporaryDirectory();
      final hoy = s.reloj.ahora();
      final nombre =
          'ventas-${hoy.year}${hoy.month.toString().padLeft(2, '0')}'
          '${hoy.day.toString().padLeft(2, '0')}.csv';
      final archivo = File(p.join(carpeta.path, nombre));
      await archivo.writeAsBytes(ExportarCsv.bytes(ExportarCsv.ventas(filas)));
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(archivo.path, mimeType: 'text/csv')],
          text: '${d.titulo.toLowerCase()} · ${d.contexto}',
        ),
      );
    } catch (_) {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No se pudo exportar el archivo.')),
      );
    }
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
    required this.titulo,
    required this.total,
    required this.anterior,
    required this.variacion,
    required this.comparacion,
  });

  final String titulo;
  final int total;
  final int? anterior;
  final int? variacion;
  final String? comparacion;

  @override
  Widget build(BuildContext context) {
    final v = variacion;
    final sube = (v ?? 0) >= 0;
    final color = sube ? Colores.pagado : Colores.alerta;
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
          Text(titulo, style: _rotulo),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  cop(total),
                  style: Tipo.bebas(48, color: Colores.dorado, alto: 50),
                ),
              ),
              // El Figma solo dibuja la subida; la bajada va en rojo y con la
              // flecha hacia abajo.
              if (v != null)
                Semantics(
                  label: '${sube ? 'Sube' : 'Baja'} ${v.abs()} %',
                  excludeSemantics: true,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: sube ? Colores.pagado14 : Colores.alerta14,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        RotatedBox(
                          quarterTurns: sube ? 0 : 2,
                          child: IconoSvg(Icono.up, tamano: 14, color: color),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${sube ? '+' : ''}$v%',
                          style: Tipo.poppins(
                            12,
                            peso: Peso.semibold,
                            color: color,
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
            anterior == null || comparacion == null
                ? 'Sin datos para comparar'
                : 'vs. $comparacion (${cop(anterior!)})',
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

Color _colorMedio(MetodoPago m) => switch (m) {
  MetodoPago.efectivo => Colores.pagado,
  MetodoPago.nequi => Colores.nequi,
  MetodoPago.qr => Colores.fuego,
};

/// «Por medio de pago»: barra repartida y leyenda con valor y porcentaje
/// (el color nunca va solo: cada medio lleva su nombre).
class _PorMedio extends StatelessWidget {
  const _PorMedio({required this.ventas});

  final Map<MetodoPago, int> ventas;

  @override
  Widget build(BuildContext context) {
    final total = ventas.values.fold(0, (s, v) => s + v);
    final medios = ventas.entries.toList();
    if (total == 0) {
      return _Vacio(titulo: 'Por medio de pago');
    }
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
  const _PorHora({required this.barras});

  /// `(hora, valor)` en el orden del servicio.
  final List<(int, int)> barras;

  static const _altoPico = 70.0;

  @override
  Widget build(BuildContext context) {
    if (barras.isEmpty) return _Vacio(titulo: 'Ventas por hora');
    final (horaPico, pico) = barras.reduce((a, b) => a.$2 >= b.$2 ? a : b);
    final inicio = barras.first.$1;
    final fin = barras.last.$1;
    final resumen =
        'Pico ${horaRedonda(DateTime(2000, 1, 1, horaPico))} · ${cop(pico)}';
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
            label:
                'Ventas por hora, de '
                '${horaRedonda(DateTime(2000, 1, 1, inicio))} a '
                '${horaRedonda(DateTime(2000, 1, 1, fin))}. $resumen',
            excludeSemantics: true,
            child: SizedBox(
              height: 96,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (final (hora, valor) in barras)
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 28,
                          // Alto redondeado al punto, como el Figma.
                          height: (valor / pico * _altoPico).roundToDouble(),
                          decoration: BoxDecoration(
                            color: valor == pico
                                ? Colores.fuego
                                : Colores.fuego45,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          horaBarra(hora),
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

/// Tarjeta sin ventas en el período.
class _Vacio extends StatelessWidget {
  const _Vacio({required this.titulo});

  final String titulo;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(titulo, style: Tipo.poppins(14, peso: Peso.semibold)),
          const SizedBox(height: 8),
          Text(
            'Sin ventas en este período.',
            style: Tipo.poppins(12, color: Colores.texto3),
          ),
        ],
      ),
    );
  }
}

extension on MetodoPago {
  String get nombre => switch (this) {
    MetodoPago.efectivo => 'Efectivo',
    MetodoPago.nequi => 'Nequi',
    MetodoPago.qr => 'QR',
  };
}
