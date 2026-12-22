import 'package:material_ui/material_ui.dart';

import '../../core/formato/dinero.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/hoja_inferior.dart';
import '../../core/widgets/icono.dart';

/// Notas rápidas del Figma (04).
const notasRapidas = [
  'Sin cebolla',
  'Sin salsas',
  'Bien asada',
  'Término medio',
  'Salsas aparte',
  'Para llevar',
];

/// Lo que se eligió en 04.
typedef NotaCocina = ({int cantidad, List<String> notas});

/// Abre 04 · Nota para cocina para un producto y devuelve la cantidad y las
/// notas elegidas, o `null` si se cerró sin agregar.
Future<NotaCocina?> abrirNotaCocina(
  BuildContext context, {
  required String nombre,
  required int precio,
  int cantidad = 1,
  List<String> notas = const [],
}) {
  return mostrarHoja<NotaCocina>(
    context,
    (_) => HojaNotaCocina(
      nombre: nombre,
      precio: precio,
      cantidad: cantidad,
      notas: notas,
    ),
    velo: Colores.velo60,
  );
}

/// 04 · Nota para cocina (hoja inferior sobre Tomar pedido).
class HojaNotaCocina extends StatefulWidget {
  const HojaNotaCocina({
    super.key,
    required this.nombre,
    required this.precio,
    this.cantidad = 1,
    this.notas = const [],
  });

  final String nombre;
  final int precio;
  final int cantidad;
  final List<String> notas;

  @override
  State<HojaNotaCocina> createState() => _HojaNotaCocinaState();
}

class _HojaNotaCocinaState extends State<HojaNotaCocina> {
  late var _cantidad = widget.cantidad;
  late final Set<String> _rapidas = widget.notas
      .where(notasRapidas.contains)
      .toSet();
  late final _otra = TextEditingController(
    text: widget.notas.where((n) => !notasRapidas.contains(n)).join(' · '),
  );

  @override
  void dispose() {
    _otra.dispose();
    super.dispose();
  }

  void _agregar() {
    final otra = _otra.text.trim();
    final NotaCocina nota = (
      cantidad: _cantidad,
      notas: [
        ...notasRapidas.where(_rapidas.contains),
        if (otra.isNotEmpty) otra,
      ],
    );
    Navigator.of(context).pop(nota);
  }

  @override
  Widget build(BuildContext context) {
    return CuerpoHoja(
      separacion: 18,
      cabecera: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.nombre, style: Tipo.poppins(20, peso: Peso.bold)),
                const SizedBox(height: 2),
                Text(
                  '${cop(widget.precio)} c/u',
                  style: Tipo.poppins(13, color: Colores.dorado),
                ),
              ],
            ),
          ),
          BotonIcono(
            icono: Icono.x,
            etiqueta: 'Cerrar',
            color: Colores.superficie2,
            alTocar: () => Navigator.of(context).pop(),
          ),
        ],
      ),
      hijos: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Cantidad',
                style: Tipo.poppins(15, peso: Peso.medium),
              ),
            ),
            Contador.naranja(
              valor: _cantidad,
              minimo: 1,
              alCambiar: (n) => setState(() => _cantidad = n),
            ),
          ],
        ),
        Text(
          'NOTA PARA COCINA',
          style: Tipo.poppins(
            11,
            peso: Peso.semibold,
            color: Colores.texto2,
            tracking: 0.08,
          ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final nota in notasRapidas)
              _ChipNota(
                texto: nota,
                activa: _rapidas.contains(nota),
                alTocar: () => setState(() {
                  if (!_rapidas.remove(nota)) _rapidas.add(nota);
                }),
              ),
          ],
        ),
        _CampoNota(controlador: _otra),
        BotonPrimario(
          texto: 'Agregar a la orden · ${cop(widget.precio * _cantidad)}',
          alTocar: _agregar,
        ),
      ],
    );
  }
}

class _ChipNota extends StatelessWidget {
  const _ChipNota({
    required this.texto,
    required this.activa,
    required this.alTocar,
  });

  final String texto;
  final bool activa;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final color = activa ? Colores.fuego : Colores.texto;
    return SizedBox(
      height: 40,
      child: Pulsable(
        alTocar: alTocar,
        color: activa ? Colores.fuego16 : Colores.superficie2,
        radio: 20,
        seleccionado: activa,
        borde: BorderSide(color: activa ? Colores.fuego : Colores.borde),
        child: Padding(
          // 14 del diseño + 1 del borde.
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (activa) ...[
                const IconoSvg(Icono.check, tamano: 16, color: Colores.fuego),
                const SizedBox(width: 6),
              ],
              Text(
                texto,
                style: Tipo.poppins(13, peso: Peso.medium, color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// «Campo nota»: texto libre para cocina.
class _CampoNota extends StatefulWidget {
  const _CampoNota({required this.controlador});

  final TextEditingController controlador;

  @override
  State<_CampoNota> createState() => _CampoNotaState();
}

class _CampoNotaState extends State<_CampoNota> {
  final _foco = FocusNode();

  @override
  void initState() {
    super.initState();
    _foco.addListener(_redibujar);
  }

  @override
  void dispose() {
    _foco.dispose();
    super.dispose();
  }

  void _redibujar() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _foco.requestFocus,
      child: Container(
        height: 52,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colores.superficie2,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _foco.hasFocus ? Colores.fuego : Colores.borde,
          ),
        ),
        child: Row(
          children: [
            const IconoSvg(Icono.msg, tamano: 18, color: Colores.texto2),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: widget.controlador,
                focusNode: _foco,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.done,
                style: Tipo.poppins(14),
                cursorColor: Colores.fuego,
                decoration: InputDecoration.collapsed(
                  hintText: 'Escribe otra indicación…',
                  hintStyle: Tipo.poppins(14, color: Colores.texto3),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
