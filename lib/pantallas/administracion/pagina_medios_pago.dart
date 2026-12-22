import 'dart:io';

import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/icono.dart';
import '../../datos/repos/repo_ajustes.dart';

/// Ajustes → Medios de pago (sin diseño propio en el Figma).
///
/// El número de Nequi y las imágenes de los QR del negocio que se muestran
/// al cliente en 07. Se guardan solo en este celular (nunca en el código).
class PaginaMediosPago extends StatefulWidget {
  const PaginaMediosPago({super.key});

  @override
  State<PaginaMediosPago> createState() => _PaginaMediosPagoState();
}

class _PaginaMediosPagoState extends State<PaginaMediosPago> {
  final _numero = TextEditingController();
  var _qrNequi = '';
  var _qrBancolombia = '';
  var _obligatoria = false;
  var _listo = false;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final a = await context.servicios.ajustes.todos();
    _numero.text = a[Clave.numeroNequi]!;
    _qrNequi = a[Clave.qrNequi]!;
    _qrBancolombia = a[Clave.qrBancolombia]!;
    _obligatoria = a[Clave.referenciaObligatoria] == 'true';
    if (mounted) setState(() => _listo = true);
  }

  @override
  void dispose() {
    _numero.dispose();
    super.dispose();
  }

  Future<String?> _elegir() => context.servicios.fotos.elegir('qr');

  Future<void> _guardar() async {
    final a = context.servicios.ajustes;
    await a.poner(Clave.numeroNequi, _numero.text.trim());
    await a.poner(Clave.qrNequi, _qrNequi);
    await a.poner(Clave.qrBancolombia, _qrBancolombia);
    await a.poner(Clave.referenciaObligatoria, _obligatoria);
    if (!mounted) return;
    context.canPop() ? context.pop() : context.go(Rutas.ajustes);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                children: [
                  const EncabezadoConAtras(
                    titulo: 'MEDIOS DE PAGO',
                    subtitulo: 'Lo que ve el cliente al pagar por Nequi o QR',
                    siNoHayAnterior: Rutas.ajustes,
                  ),
                  const SizedBox(height: 16),
                  if (_listo) ...[
                    CampoTexto(
                      etiqueta: 'Número de Nequi',
                      icono: Icono.phone,
                      controlador: _numero,
                      fondo: Colores.superficie,
                      teclado: TextInputType.phone,
                      formatos: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]')),
                      ],
                      accion: TextInputAction.done,
                    ),
                    const SizedBox(height: 16),
                    _ImagenQr(
                      titulo: 'QR de Nequi',
                      ruta: _qrNequi,
                      alElegir: () async {
                        final r = await _elegir();
                        if (r != null) setState(() => _qrNequi = r);
                      },
                      alQuitar: () => setState(() => _qrNequi = ''),
                    ),
                    const SizedBox(height: 12),
                    _ImagenQr(
                      titulo: 'QR Bancolombia / llave Bre-B',
                      ruta: _qrBancolombia,
                      alElegir: () async {
                        final r = await _elegir();
                        if (r != null) setState(() => _qrBancolombia = r);
                      },
                      alQuitar: () => setState(() => _qrBancolombia = ''),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Pedir siempre la referencia del pago',
                            style: Tipo.poppins(14, peso: Peso.medium),
                          ),
                        ),
                        Interruptor(
                          valor: _obligatoria,
                          etiqueta: 'Referencia obligatoria',
                          alCambiar: (v) => setState(() => _obligatoria = v),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Las imágenes se toman de la galería: guarda antes el '
                      'QR que te da la app del banco.',
                      style: Tipo.poppins(11, color: Colores.texto3),
                    ),
                  ],
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
              child: BotonPrimario(
                texto: 'Guardar',
                alTocar: _listo ? _guardar : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ImagenQr extends StatelessWidget {
  const _ImagenQr({
    required this.titulo,
    required this.ruta,
    required this.alElegir,
    required this.alQuitar,
  });

  final String titulo;
  final String ruta;
  final VoidCallback alElegir;
  final VoidCallback alQuitar;

  @override
  Widget build(BuildContext context) {
    final hay = ruta.isNotEmpty && File(ruta).existsSync();
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: hay ? Colores.blanco : Colores.superficie2,
              borderRadius: BorderRadius.circular(10),
            ),
            clipBehavior: Clip.antiAlias,
            child: hay
                ? Image.file(File(ruta), fit: BoxFit.contain)
                : const IconoSvg(Icono.qr, tamano: 24, color: Colores.texto3),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titulo, style: Tipo.poppins(14, peso: Peso.semibold)),
                Text(
                  hay ? 'Cargado' : 'Sin imagen',
                  style: Tipo.poppins(
                    11,
                    color: hay ? Colores.pagado : Colores.texto3,
                  ),
                ),
              ],
            ),
          ),
          if (hay)
            BotonIcono(
              icono: Icono.x,
              etiqueta: 'Quitar $titulo',
              tamano: 40,
              tamanoIcono: 18,
              color: Colores.superficie2,
              alTocar: alQuitar,
            ),
          const SizedBox(width: 8),
          BotonIcono(
            icono: Icono.camera,
            etiqueta: 'Elegir imagen de $titulo',
            tamano: 40,
            tamanoIcono: 18,
            color: Colores.superficie2,
            alTocar: alElegir,
          ),
        ],
      ),
    );
  }
}
