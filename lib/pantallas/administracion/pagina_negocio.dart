import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../core/formato/dinero.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/hoja_inferior.dart';
import '../../core/widgets/icono.dart';
import '../../datos/repos/repo_ajustes.dart';

/// Ajustes → Datos del negocio (sin diseño propio en el Figma).
///
/// Lo que sale en el recibo: nombre, renglones del encabezado (con
/// `{telefono}` donde va el teléfono), NIT si lo hay y el pie.
class PaginaNegocio extends StatefulWidget {
  const PaginaNegocio({super.key});

  @override
  State<PaginaNegocio> createState() => _PaginaNegocioState();
}

class _PaginaNegocioState extends State<PaginaNegocio> {
  final _nombre = TextEditingController();
  final _telefono = TextEditingController();
  final _nit = TextEditingController();
  final _encabezado = TextEditingController();
  final _pie = TextEditingController();
  final _domicilio = TextEditingController();
  var _listo = false;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final a = await context.servicios.ajustes.todos();
    _nombre.text = a[Clave.nombreNegocio]!;
    _telefono.text = a[Clave.telefono]!;
    _nit.text = a[Clave.nit]!;
    _encabezado.text = a[Clave.encabezado]!;
    _pie.text = a[Clave.pie]!;
    _domicilio.text = miles(int.tryParse(a[Clave.valorDomicilio]!) ?? 0);
    if (mounted) setState(() => _listo = true);
  }

  @override
  void dispose() {
    for (final c in [_nombre, _telefono, _nit, _encabezado, _pie, _domicilio]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _guardar() async {
    final a = context.servicios.ajustes;
    await a.poner(Clave.nombreNegocio, _nombre.text.trim());
    await a.poner(Clave.telefono, _telefono.text.trim());
    await a.poner(Clave.nit, _nit.text.trim());
    await a.poner(Clave.encabezado, _encabezado.text.trim());
    await a.poner(Clave.pie, _pie.text.trim());
    await a.poner(Clave.valorDomicilio, leerPesos(_domicilio.text));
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
                    titulo: 'DATOS DEL NEGOCIO',
                    subtitulo: 'Lo que sale en el recibo del cliente',
                    siNoHayAnterior: Rutas.ajustes,
                  ),
                  const SizedBox(height: 16),
                  if (_listo) ...[
                    CampoTexto(
                      etiqueta: 'Nombre del negocio',
                      icono: Icono.store,
                      controlador: _nombre,
                      fondo: Colores.superficie,
                      mayusculas: TextCapitalization.words,
                    ),
                    const SizedBox(height: 12),
                    CampoTexto(
                      etiqueta: 'Teléfono para domicilios',
                      icono: Icono.phone,
                      controlador: _telefono,
                      fondo: Colores.superficie,
                      teclado: TextInputType.phone,
                    ),
                    const SizedBox(height: 12),
                    CampoTexto(
                      etiqueta: 'NIT (opcional)',
                      icono: Icono.info,
                      controlador: _nit,
                      fondo: Colores.superficie,
                    ),
                    const SizedBox(height: 12),
                    CampoTexto(
                      etiqueta: 'Encabezado del recibo',
                      icono: Icono.printer,
                      controlador: _encabezado,
                      fondo: Colores.superficie,
                      lineas: 4,
                      teclado: TextInputType.multiline,
                      accion: TextInputAction.newline,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Un renglón por línea. {telefono} se cambia por el '
                      'teléfono; si no hay teléfono, ese renglón no sale.',
                      style: Tipo.poppins(11, color: Colores.texto3),
                    ),
                    const SizedBox(height: 12),
                    CampoTexto(
                      etiqueta: 'Pie del recibo',
                      icono: Icono.msg,
                      controlador: _pie,
                      fondo: Colores.superficie,
                      lineas: 2,
                      teclado: TextInputType.multiline,
                      accion: TextInputAction.newline,
                    ),
                    const SizedBox(height: 12),
                    CampoTexto(
                      etiqueta: 'Valor del domicilio que se propone',
                      icono: Icono.bike,
                      controlador: _domicilio,
                      fondo: Colores.superficie,
                      teclado: TextInputType.number,
                      formatos: [FormatoMiles(signo: true)],
                      accion: TextInputAction.done,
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

/// Hoja de Ajustes → Mesas: cuántas mesas tiene el plano (para llevar y
/// domicilio siempre están).
Future<void> editarMesas(BuildContext context) async {
  final a = context.servicios.ajustes;
  final actual = await a.entero(Clave.numeroMesas);
  if (!context.mounted) return;
  await mostrarHoja<void>(context, (_) => _HojaMesas(inicial: actual));
}

class _HojaMesas extends StatefulWidget {
  const _HojaMesas({required this.inicial});

  final int inicial;

  @override
  State<_HojaMesas> createState() => _HojaMesasState();
}

class _HojaMesasState extends State<_HojaMesas> {
  late var _mesas = widget.inicial;

  @override
  Widget build(BuildContext context) {
    return CuerpoHoja(
      titulo: 'MESAS',
      hijos: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Mesas en el plano',
                style: Tipo.poppins(14, peso: Peso.medium),
              ),
            ),
            Contador.naranja(
              valor: _mesas,
              minimo: 1,
              maximo: 30,
              alCambiar: (n) => setState(() => _mesas = n),
            ),
          ],
        ),
        Text(
          'Para llevar y domicilio siempre están. Una mesa con cuenta '
          'abierta sigue en el plano hasta cobrarla.',
          style: Tipo.poppins(12, color: Colores.texto2),
        ),
        BotonPrimario(
          texto: 'Guardar',
          alTocar: () async {
            final nav = Navigator.of(context);
            await context.servicios.ajustes.poner(Clave.numeroMesas, _mesas);
            nav.pop();
          },
        ),
      ],
    );
  }
}
