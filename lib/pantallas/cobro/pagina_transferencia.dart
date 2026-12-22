import 'dart:io';

import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../app/sesion.dart';
import '../../core/formato/dinero.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/icono.dart';
import '../../datos/modelos.dart';
import '../../datos/repos/repo_ajustes.dart';
import '../../datos/repos/repo_ordenes.dart';

/// 07 · Cobrar mesa — Nequi / QR.
///
/// Muestra el QR y el número que el dueño cargó en Ajustes → Medios de
/// pago. La app no se conecta al banco: el cajero confirma después de ver
/// el dinero en su app. La referencia y la foto del comprobante son
/// opcionales (el dueño puede volver obligatoria la referencia).
class PaginaTransferencia extends StatefulWidget {
  const PaginaTransferencia({
    super.key,
    required this.ordenId,
    required this.metodo,
    required this.monto,
  });

  final int ordenId;
  final MetodoPago metodo;
  final int monto;

  @override
  State<PaginaTransferencia> createState() => _PaginaTransferenciaState();
}

class _PaginaTransferenciaState extends State<PaginaTransferencia> {
  final _referencia = TextEditingController();
  late var _metodo = widget.metodo;
  String? _foto;
  String? _error;
  var _guardando = false;
  late final _datos = _cargar();

  Future<(Orden?, Map<String, String>)> _cargar() async {
    final s = context.servicios;
    return (await s.ordenes.orden(widget.ordenId), await s.ajustes.todos());
  }

  @override
  void dispose() {
    _referencia.dispose();
    super.dispose();
  }

  Future<void> _tomarFoto() async {
    final ruta = await context.servicios.fotos.tomar('comprobantes');
    if (ruta != null && mounted) setState(() => _foto = ruta);
  }

  Future<void> _confirmar(Orden o, bool referenciaObligatoria) async {
    if (referenciaObligatoria && _referencia.text.trim().isEmpty) {
      setState(() => _error = 'Escribe la referencia del pago.');
      return;
    }
    final s = context.servicios;
    final sesion = AlcanceSesion.de(context);
    final mensajes = ScaffoldMessenger.of(context);
    final ir = GoRouter.of(context);
    setState(() => _guardando = true);
    try {
      final pagada = await s.ordenes.registrarPago(
        o.id,
        metodo: _metodo,
        monto: widget.monto,
        referencia: _referencia.text,
        fotoRuta: _foto,
        usuarioId: sesion.usuarioId,
      );
      if (pagada) {
        ir.go(Rutas.pagoDe(o.id));
      } else {
        mensajes.showSnackBar(
          SnackBar(
            content: Text(
              'Abono de ${cop(widget.monto)} registrado · falta '
              '${cop(o.restante - widget.monto)}',
            ),
          ),
        );
        ir.pop();
      }
    } on OperacionInvalida catch (e) {
      setState(() => _error = e.mensaje);
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<(Orden?, Map<String, String>)>(
      future: _datos,
      builder: (context, foto) {
        final datos = foto.data;
        if (datos == null || datos.$1 == null) return const Scaffold();
        return _pantalla(datos.$1!, datos.$2);
      },
    );
  }

  Widget _pantalla(Orden o, Map<String, String> ajustes) {
    final total = cop(widget.monto);
    final nequi = _metodo == MetodoPago.nequi;
    final obligatoria = ajustes[Clave.referenciaObligatoria] == 'true';
    final qr = ajustes[nequi ? Clave.qrNequi : Clave.qrBancolombia] ?? '';

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                children: [
                  EncabezadoConAtras(
                    titulo: 'PAGO NEQUI / QR',
                    subtitulo: '${o.nombre} · $total',
                    siNoHayAnterior: Rutas.cobrarDe(o.id),
                  ),
                  const SizedBox(height: 12),
                  _Segmento(
                    metodo: _metodo,
                    alCambiar: (m) => setState(() => _metodo = m),
                  ),
                  const SizedBox(height: 8),
                  _TarjetaQr(
                    total: total,
                    nequi: nequi,
                    numero: ajustes[Clave.numeroNequi] ?? '',
                    imagen: qr,
                  ),
                  const SizedBox(height: 14),
                  _CampoReferencia(
                    controlador: _referencia,
                    obligatoria: obligatoria,
                  ),
                  const SizedBox(height: 10),
                  BotonContorno(
                    texto: _foto == null
                        ? 'Adjuntar foto del comprobante (opcional)'
                        : 'Foto adjunta · tomar otra',
                    icono: _foto == null ? Icono.camera : Icono.check,
                    color: _foto == null ? Colores.texto : Colores.pagado,
                    alto: 48,
                    radio: 14,
                    tamanoTexto: 13,
                    tamanoIcono: 18,
                    separacion: 8,
                    alTocar: _tomarFoto,
                  ),
                  const SizedBox(height: 10),
                  _Aviso(nequi: nequi),
                ],
              ),
            ),
            // El error va junto al botón, siempre a la vista.
            if (_error != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                child: Text(
                  _error!,
                  style: Tipo.poppins(12, color: Colores.alerta),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
              child: BotonPrimario(
                texto: 'Ya recibí el pago',
                icono: Icono.check,
                separacion: 10,
                color: nequi ? Colores.nequi : Colores.fuego,
                colorTexto: nequi ? Colores.blanco : Colores.tinta,
                alTocar: _guardando ? null : () => _confirmar(o, obligatoria),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Nequi o QR Bancolombia / Bre-B. El Figma solo dibuja Nequi; el QR usa
/// la misma tarjeta con la imagen del QR del negocio.
class _Segmento extends StatelessWidget {
  const _Segmento({required this.metodo, required this.alCambiar});

  final MetodoPago metodo;
  final ValueChanged<MetodoPago> alCambiar;

  @override
  Widget build(BuildContext context) {
    Widget opcion(MetodoPago m, String texto) {
      final activo = m == metodo;
      final color = m == MetodoPago.nequi ? Colores.nequi : Colores.fuego;
      return Expanded(
        child: SizedBox(
          height: 40,
          child: Pulsable(
            alTocar: () => alCambiar(m),
            color: activo ? color : Colors.transparent,
            radio: 11,
            seleccionado: activo,
            child: Center(
              child: Text(
                texto,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.visible,
                style: activo
                    ? Tipo.poppins(
                        14,
                        peso: Peso.semibold,
                        color: m == MetodoPago.nequi
                            ? Colores.blanco
                            : Colores.tinta,
                      )
                    : Tipo.poppins(
                        13,
                        peso: Peso.medium,
                        color: Colores.texto2,
                      ),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          opcion(MetodoPago.nequi, 'Nequi'),
          const SizedBox(width: 4),
          opcion(MetodoPago.qr, 'QR Bancolombia / Bre-B'),
        ],
      ),
    );
  }
}

class _TarjetaQr extends StatelessWidget {
  const _TarjetaQr({
    required this.total,
    required this.nequi,
    required this.numero,
    required this.imagen,
  });

  final String total;
  final bool nequi;
  final String numero;

  /// Ruta de la imagen del QR en el celular (vacía si no se ha cargado).
  final String imagen;

  @override
  Widget build(BuildContext context) {
    final hayQr = imagen.isNotEmpty && File(imagen).existsSync();
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          // Sin la imagen del QR no se muestra ninguno: un QR de ejemplo
          // llevaría el pago a ninguna parte.
          Container(
            width: 216,
            height: 216,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: hayQr ? Colores.blanco : Colores.superficie2,
              borderRadius: BorderRadius.circular(16),
            ),
            clipBehavior: Clip.antiAlias,
            child: hayQr
                ? Image.file(File(imagen), fit: BoxFit.contain)
                : Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      'Carga la imagen del QR en Ajustes → Medios de pago',
                      textAlign: TextAlign.center,
                      style: Tipo.poppins(12, color: Colores.texto2),
                    ),
                  ),
          ),
          const SizedBox(height: 12),
          Text(total, style: Tipo.bebas(40, color: Colores.dorado)),
          if (nequi) ...[
            const SizedBox(height: 12),
            if (numero.isEmpty)
              Text(
                'Sin número Nequi: agrégalo en Ajustes',
                style: Tipo.poppins(13, color: Colores.alerta),
              )
            else
              Semantics(
                button: true,
                label: 'Copiar número Nequi $numero',
                excludeSemantics: true,
                child: Material(
                  color: Colores.superficie2,
                  borderRadius: BorderRadius.circular(12),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => Clipboard.setData(
                      ClipboardData(text: numero.replaceAll(' ', '')),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Nequi  $numero',
                            style: Tipo.poppins(15, peso: Peso.semibold),
                          ),
                          const SizedBox(width: 10),
                          const IconoSvg(
                            Icono.copy,
                            tamano: 16,
                            color: Colores.texto2,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
          const SizedBox(height: 12),
          SizedBox(
            width: 300,
            child: Text(
              'QR y número se configuran una vez en Ajustes → Medios de pago',
              textAlign: TextAlign.center,
              style: Tipo.poppins(11, color: Colores.texto3),
            ),
          ),
        ],
      ),
    );
  }
}

class _CampoReferencia extends StatelessWidget {
  const _CampoReferencia({required this.controlador, this.obligatoria = false});

  final TextEditingController controlador;
  final bool obligatoria;

  @override
  Widget build(BuildContext context) {
    final estilo = Tipo.poppins(13, color: Colores.texto3);
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colores.borde),
      ),
      child: Row(
        children: [
          Text(
            obligatoria
                ? 'Referencia (obligatoria)'
                : 'Referencia / últimos 4 dígitos',
            style: estilo,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controlador,
              textAlign: TextAlign.end,
              textCapitalization: TextCapitalization.characters,
              style: Tipo.poppins(13),
              cursorColor: Colores.fuego,
              decoration: InputDecoration.collapsed(
                hintText: 'M12…',
                hintStyle: estilo,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Aviso extends StatelessWidget {
  const _Aviso({required this.nequi});

  final bool nequi;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colores.dorado10,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const IconoSvg(Icono.info, tamano: 16, color: Colores.dorado),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Confirma solo después de ver el dinero en tu app '
              '${nequi ? 'Nequi' : 'Bancolombia'}. La app no se conecta al '
              'banco.',
              style: Tipo.poppins(11, color: Colores.dorado),
            ),
          ),
        ],
      ),
    );
  }
}
