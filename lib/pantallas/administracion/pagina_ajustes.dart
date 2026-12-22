import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/marco.dart';
import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../core/flujos.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/icono.dart';
import '../../core/widgets/nav_inferior.dart';
import '../../datos/base/base_datos.dart';
import '../../datos/repos/repo_ajustes.dart';
import '../acceso_y_mesas/hoja_sesion.dart';
import '../../servicios/impresion/impresora.dart';
import '../../servicios/respaldo/respaldos.dart';
import 'hoja_impresora.dart';
import 'hoja_respaldos.dart';
import 'pagina_negocio.dart';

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
  @override
  Widget build(BuildContext context) {
    final s = context.servicios;
    return StreamBuilder<_Resumen>(
      stream: _Resumen.ver(s),
      builder: (context, foto) => _pantalla(foto.data ?? _Resumen.vacio),
    );
  }

  Widget _pantalla(_Resumen r) {
    final s = context.servicios;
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
          _Cuenta(duenio: r.duenio),
          const SizedBox(height: 12),
          _Respaldo(
            activo: r.ajustes[Clave.respaldoActivo] != 'false',
            detalle: Respaldos.detalle(
              r.ajustes[Clave.ultimoRespaldo] ?? '',
              int.tryParse(r.ajustes[Clave.tamanoRespaldo] ?? '') ?? 0,
              s.reloj.ahora(),
            ),
            alCambiar: (v) => s.ajustes.poner(Clave.respaldoActivo, v),
            alRespaldar: () => respaldarAhora(context),
            alRestaurar: () => elegirRespaldo(context),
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
                      '${r.productos} productos · recetas · disponibilidad',
                  alTocar: () => context.push(Rutas.menu),
                ),
                ListenableBuilder(
                  listenable: s.impresion,
                  builder: (context, _) => _Opcion(
                    icono: Icono.printer,
                    color: Colores.fuego,
                    fondo: Colores.fuego14,
                    titulo: 'Impresora térmica',
                    detalle: _detalleImpresora(s.impresion),
                    alTocar: () => elegirImpresora(context),
                    derecha: s.impresion.estado == EstadoImpresora.sinElegir
                        ? null
                        : _BotonProbar(alTocar: () => probarImpresora(context)),
                  ),
                ),
                _Opcion(
                  icono: Icono.qr,
                  color: Colores.nequi,
                  fondo: Colores.nequi14,
                  titulo: 'Medios de pago',
                  detalle: r.detalleMedios,
                  alTocar: () => context.push(Rutas.mediosPago),
                ),
                _Opcion(
                  icono: Icono.users,
                  color: Colores.dorado,
                  fondo: Colores.dorado14,
                  titulo: 'Usuarios y PIN',
                  detalle: r.detalleUsuarios,
                  alTocar: () => context.push(Rutas.usuarios),
                ),
                _Opcion(
                  icono: Icono.grid,
                  color: Colores.pagado,
                  fondo: Colores.pagado14,
                  titulo: 'Mesas',
                  detalle: '${r.mesas} mesas + para llevar + domicilio',
                  alTocar: () => editarMesas(context),
                ),
                _Opcion(
                  icono: Icono.store,
                  color: Colores.fuego,
                  fondo: Colores.fuego14,
                  titulo: 'Datos del negocio',
                  detalle: 'Nombre, NIT opcional, pie de ticket',
                  alTocar: () => context.push(Rutas.negocio),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Lo que muestran la cuenta y las opciones.
class _Resumen {
  const _Resumen({
    required this.duenio,
    required this.meseros,
    required this.productos,
    required this.mesas,
    this.ajustes = const {},
  });

  static const vacio = _Resumen(
    duenio: null,
    meseros: [],
    productos: 0,
    mesas: 0,
  );

  final Usuario? duenio;
  final List<Usuario> meseros;
  final int productos;
  final int mesas;
  final Map<String, String> ajustes;

  /// `Nequi 300 000 0000 · QR cargado`.
  String get detalleMedios {
    final numero = ajustes[Clave.numeroNequi] ?? '';
    final qr =
        (ajustes[Clave.qrNequi] ?? '').isNotEmpty ||
        (ajustes[Clave.qrBancolombia] ?? '').isNotEmpty;
    return '${numero.isEmpty ? 'Nequi sin número' : 'Nequi $numero'} · '
        '${qr ? 'QR cargado' : 'sin QR'}';
  }

  /// `Keimy (dueño) · Andrés (mesero)` o `… · 3 meseros`.
  String get detalleUsuarios {
    final activos = meseros.where((m) => m.activo).toList();
    final d = '${duenio?.nombre ?? 'Dueño'} (dueño)';
    return switch (activos.length) {
      0 => '$d · sin meseros',
      1 => '$d · ${activos.first.nombre} (mesero)',
      final n => '$d · $n meseros',
    };
  }

  static Stream<_Resumen> ver(Servicios s) async* {
    // Se recalcula cuando cambia cualquiera de las partes.
    final duenio = s.usuarios.verDuenio();
    final meseros = s.usuarios.verMeseros();
    final productos = s.db.select(s.db.productos).watch();
    final ajustes = s.ajustes.verTodos();
    Usuario? d;
    var m = <Usuario>[];
    var p = 0;
    var a = <String, String>{};
    final cambios = alCambiarCualquiera([
      duenio.map((v) => d = v),
      meseros.map((v) => m = v),
      productos.map((v) => p = v.where((x) => x.activo).length),
      ajustes.map((v) => a = v),
    ]);
    await for (final _ in cambios) {
      yield _Resumen(
        duenio: d,
        meseros: m,
        productos: p,
        mesas: int.tryParse(a[Clave.numeroMesas] ?? '') ?? 0,
        ajustes: a,
      );
    }
  }
}

class _Cuenta extends StatelessWidget {
  const _Cuenta({required this.duenio});

  final Usuario? duenio;

  @override
  Widget build(BuildContext context) {
    final nombre = duenio?.nombre ?? 'Dueño';
    return Pulsable(
      alTocar: () => abrirHojaSesion(context),
      color: Colores.superficie,
      radio: 18,
      etiqueta: 'Cuenta de $nombre',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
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
                child: Text(
                  nombre.substring(0, 1).toUpperCase(),
                  style: Tipo.bebas(26, color: Colores.tinta),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$nombre · Dueño',
                    style: Tipo.poppins(15, peso: Peso.semibold),
                  ),
                  Text(
                    duenio?.correo ?? '',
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
      ),
    );
  }
}

class _Respaldo extends StatelessWidget {
  const _Respaldo({
    required this.activo,
    required this.detalle,
    required this.alCambiar,
    required this.alRespaldar,
    required this.alRestaurar,
  });

  /// Respaldar solo al cerrar caja.
  final bool activo;
  final String detalle;
  final ValueChanged<bool> alCambiar;
  final VoidCallback alRespaldar;
  final VoidCallback alRestaurar;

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
          Text(detalle, style: Tipo.poppins(12, color: Colores.texto2)),
          const SizedBox(height: 10),
          Row(
            children: [
              _BotonRespaldo(
                texto: 'Respaldar ahora',
                icono: Icono.cloud,
                color: Colores.pagado,
                tinta: Colores.tinta,
                peso: Peso.semibold,
                alTocar: alRespaldar,
              ),
              const SizedBox(width: 8),
              _BotonRespaldo(
                texto: 'Restaurar',
                icono: Icono.download,
                tinta: Colores.texto,
                peso: Peso.medium,
                borde: const BorderSide(color: Colores.borde),
                alTocar: alRestaurar,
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
    required this.alTocar,
    this.color,
    this.borde,
  });

  final String texto;
  final Icono icono;
  final Color tinta;
  final FontWeight peso;
  final Color? color;
  final BorderSide? borde;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Pulsable(
        alTocar: alTocar,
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
    if (derecha != null && alTocar == null) return fila;
    // Las opciones sin pantalla en el Figma quedan sin acción por ahora.
    return Pulsable(alTocar: alTocar, radio: 12, etiqueta: titulo, child: fila);
  }
}

class _BotonProbar extends StatelessWidget {
  const _BotonProbar({required this.alTocar});

  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return Pulsable(
      alTocar: alTocar,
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

/// `PT-210 58 mm · Bluetooth · conectada`.
String _detalleImpresora(ServicioImpresion i) => switch (i.estado) {
  EstadoImpresora.sinElegir => 'Sin elegir · toca para buscar la térmica',
  EstadoImpresora.elegida => '${i.nombre} 58 mm · Bluetooth · sin probar',
  EstadoImpresora.conectada => '${i.nombre} 58 mm · Bluetooth · conectada',
  EstadoImpresora.falla => '${i.nombre} 58 mm · Bluetooth · sin conexión',
};
