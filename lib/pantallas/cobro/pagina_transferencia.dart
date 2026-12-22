import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../core/formato/dinero.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/icono.dart';
import '../../datos/muestra.dart';
import 'qr_muestra.dart';

/// 07 · Cobrar mesa — Nequi / QR.
///
/// «Ya recibí el pago» va a 08. La app no se conecta al banco: el cajero
/// confirma después de ver el dinero en su app.
class PaginaTransferencia extends StatefulWidget {
  const PaginaTransferencia({super.key});

  @override
  State<PaginaTransferencia> createState() => _PaginaTransferenciaState();
}

class _PaginaTransferenciaState extends State<PaginaTransferencia> {
  final _referencia = TextEditingController();

  @override
  void dispose() {
    _referencia.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final orden = Muestra.ordenMesa3;
    final total = cop(orden.total);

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
                    subtitulo: 'Mesa ${orden.mesa} · $total',
                    siNoHayAnterior: Rutas.cobrar,
                  ),
                  const SizedBox(height: 12),
                  const _Segmento(),
                  const SizedBox(height: 8),
                  _TarjetaQr(total: total),
                  const SizedBox(height: 14),
                  _CampoReferencia(controlador: _referencia),
                  const SizedBox(height: 10),
                  const BotonContorno(
                    texto: 'Adjuntar foto del comprobante (opcional)',
                    icono: Icono.camera,
                    alto: 48,
                    radio: 14,
                    tamanoTexto: 13,
                    tamanoIcono: 18,
                    separacion: 8,
                    // Adjuntar el comprobante llega en la fase 3 (cobro).
                    alTocar: null,
                  ),
                  const SizedBox(height: 10),
                  const _Aviso(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
              child: BotonPrimario(
                texto: 'Ya recibí el pago',
                icono: Icono.check,
                separacion: 10,
                color: Colores.nequi,
                colorTexto: Colores.blanco,
                alTocar: () => context.go(Rutas.pagoRegistrado),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Nequi o QR Bancolombia / Bre-B. El Figma solo dibuja Nequi: la vista de
/// QR Bancolombia está en las preguntas abiertas (docs/01).
class _Segmento extends StatelessWidget {
  const _Segmento();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              selected: true,
              button: true,
              child: Container(
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colores.nequi,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Text(
                  'Nequi',
                  style: Tipo.poppins(
                    14,
                    peso: Peso.semibold,
                    color: Colores.blanco,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Semantics(
              selected: false,
              button: true,
              child: Container(
                height: 40,
                alignment: Alignment.center,
                child: Text(
                  'QR Bancolombia / Bre-B',
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.visible,
                  style: Tipo.poppins(
                    13,
                    peso: Peso.medium,
                    color: Colores.texto2,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TarjetaQr extends StatelessWidget {
  const _TarjetaQr({required this.total});

  final String total;

  @override
  Widget build(BuildContext context) {
    const telefono = Muestra.telefonoNegocio;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const QrMuestra(letraCentro: 'N'),
          const SizedBox(height: 12),
          Text(total, style: Tipo.bebas(40, color: Colores.dorado)),
          const SizedBox(height: 12),
          Semantics(
            button: true,
            label: 'Copiar número Nequi $telefono',
            excludeSemantics: true,
            child: Material(
              color: Colores.superficie2,
              borderRadius: BorderRadius.circular(12),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => Clipboard.setData(
                  ClipboardData(text: telefono.replaceAll(' ', '')),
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
                        'Nequi  $telefono',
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
  const _CampoReferencia({required this.controlador});

  final TextEditingController controlador;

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
          Text('Referencia / últimos 4 dígitos', style: estilo),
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
  const _Aviso();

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
              'Confirma solo después de ver el dinero en tu app Nequi. '
              'La app no se conecta al banco.',
              style: Tipo.poppins(11, color: Colores.dorado),
            ),
          ),
        ],
      ),
    );
  }
}
