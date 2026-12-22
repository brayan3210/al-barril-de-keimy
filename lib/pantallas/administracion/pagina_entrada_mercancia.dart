import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../core/formato/dinero.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/icono.dart';
import '../../datos/muestra.dart';

/// 17 · Entrada de mercancía.
///
/// Las cantidades se ajustan y el total de la factura se recalcula. Agregar
/// otro producto, la foto de la factura y sumar al inventario llegan en la
/// fase 5; «Guardar entrada» vuelve a 10 como en el prototipo.
class PaginaEntradaMercancia extends StatefulWidget {
  const PaginaEntradaMercancia({super.key});

  @override
  State<PaginaEntradaMercancia> createState() => _PaginaEntradaMercanciaState();
}

class _PaginaEntradaMercanciaState extends State<PaginaEntradaMercancia> {
  final _proveedor = TextEditingController(text: Muestra.proveedorEntrada);
  final _cantidades = [for (final p in Muestra.productosEntrada) p.cantidad];

  @override
  void dispose() {
    _proveedor.dispose();
    super.dispose();
  }

  void _volver() =>
      context.canPop() ? context.pop() : context.go(Rutas.inventario);

  @override
  Widget build(BuildContext context) {
    const productos = Muestra.productosEntrada;
    var total = 0;
    for (final (i, p) in productos.indexed) {
      total += p.costo * _cantidades[i];
    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                children: [
                  const EncabezadoConAtras(
                    titulo: 'ENTRADA DE MERCANCÍA',
                    subtitulo: 'Suma al inventario y guarda el costo',
                    siNoHayAnterior: Rutas.inventario,
                  ),
                  const SizedBox(height: 12),
                  CampoTexto(
                    etiqueta: 'Proveedor',
                    icono: Icono.truck,
                    controlador: _proveedor,
                    mayusculas: TextCapitalization.words,
                    accion: TextInputAction.done,
                    fondo: Colores.superficie,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'PRODUCTOS RECIBIDOS',
                    style: Tipo.poppins(
                      11,
                      peso: Peso.semibold,
                      color: Colores.texto2,
                      tracking: 0.08,
                    ),
                  ),
                  for (final (i, p) in productos.indexed) ...[
                    const SizedBox(height: 8),
                    _FilaProducto(
                      nombre: p.nombre,
                      detalle: 'Costo ${cop(p.costo)} · ${p.unidad}',
                      cantidad: _cantidades[i],
                      alCambiar: (n) => setState(() => _cantidades[i] = n),
                    ),
                  ],
                  const SizedBox(height: 8),
                  const BotonContorno(
                    texto: 'Agregar producto',
                    icono: Icono.plus,
                    // Elegir otro producto llega en la fase 5.
                    alTocar: null,
                    alto: 48,
                    radio: 14,
                    color: Colores.fuego,
                    tamanoTexto: 13,
                    peso: Peso.semibold,
                    tamanoIcono: 18,
                    separacion: 8,
                  ),
                  const SizedBox(height: 12),
                  _Total(total: total),
                  const SizedBox(height: 10),
                  const BotonContorno(
                    texto: 'Foto de la factura',
                    icono: Icono.camera,
                    // La cámara llega en la fase 5.
                    alTocar: null,
                    alto: 48,
                    radio: 14,
                    tamanoTexto: 13,
                    tamanoIcono: 18,
                    separacion: 8,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
              child: BotonPrimario(texto: 'Guardar entrada', alTocar: _volver),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilaProducto extends StatelessWidget {
  const _FilaProducto({
    required this.nombre,
    required this.detalle,
    required this.cantidad,
    required this.alCambiar,
  });

  final String nombre;
  final String detalle;
  final int cantidad;
  final ValueChanged<int> alCambiar;

  @override
  Widget build(BuildContext context) {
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
                Text(
                  nombre,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Tipo.poppins(14, peso: Peso.semibold),
                ),
                Text(detalle, style: Tipo.poppins(11, color: Colores.texto2)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Semantics(
            label: nombre,
            child: Contador.billetes(
              valor: cantidad,
              alCambiar: alCambiar,
              signo: true,
            ),
          ),
        ],
      ),
    );
  }
}

class _Total extends StatelessWidget {
  const _Total({required this.total});

  final int total;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colores.superficie,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Total de la factura',
              style: Tipo.poppins(13, color: Colores.texto2),
            ),
          ),
          Text(cop(total), style: Tipo.bebas(28, color: Colores.dorado)),
        ],
      ),
    );
  }
}
