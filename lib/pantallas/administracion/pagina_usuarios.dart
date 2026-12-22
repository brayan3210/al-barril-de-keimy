import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/rutas.dart';
import '../../app/servicios.dart';
import '../../app/sesion.dart';
import '../../core/tema/colores.dart';
import '../../core/tema/tipografia.dart';
import '../../core/widgets/botones.dart';
import '../../core/widgets/encabezado.dart';
import '../../core/widgets/formulario.dart';
import '../../core/widgets/hoja_inferior.dart';
import '../../core/widgets/icono.dart';
import '../../datos/base/base_datos.dart';

/// Ajustes → Usuarios y PIN (sin diseño propio en el Figma).
///
/// El dueño entra con Google y, si quiere, con un PIN para cuando no hay
/// internet. Los meseros entran con su PIN de 4 dígitos. Un mesero no se
/// borra (sus ventas lo nombran): se apaga y deja de salir en 01b.
class PaginaUsuarios extends StatelessWidget {
  const PaginaUsuarios({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.servicios;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          children: [
            const EncabezadoConAtras(
              titulo: 'USUARIOS Y PIN',
              subtitulo: 'El dueño entra con Google; los meseros con PIN',
              siNoHayAnterior: Rutas.ajustes,
            ),
            const SizedBox(height: 16),
            StreamBuilder<Usuario?>(
              stream: s.usuarios.verDuenio(),
              builder: (context, foto) {
                final d = foto.data;
                if (d == null) return const SizedBox.shrink();
                return _FilaUsuario(
                  usuario: d,
                  detalle: d.pinHash == null
                      ? '${d.correo ?? ''} · sin PIN'
                      : '${d.correo ?? ''} · PIN para entrar sin internet',
                  etiqueta: 'Dueño',
                  alTocar: () => editarUsuario(context, d),
                );
              },
            ),
            const SizedBox(height: 16),
            Text(
              'MESEROS',
              style: Tipo.poppins(
                11,
                peso: Peso.semibold,
                color: Colores.texto2,
                tracking: 0.08,
              ),
            ),
            const SizedBox(height: 8),
            StreamBuilder<List<Usuario>>(
              stream: s.usuarios.verMeseros(),
              builder: (context, foto) {
                final meseros = foto.data ?? const [];
                if (meseros.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      'Aún no hay meseros. Agrégalos para que puedan entrar '
                      'con su PIN.',
                      style: Tipo.poppins(12, color: Colores.texto3),
                    ),
                  );
                }
                return Column(
                  children: [
                    for (final (i, m) in meseros.indexed) ...[
                      if (i > 0) const SizedBox(height: 8),
                      _FilaUsuario(
                        usuario: m,
                        detalle: m.activo
                            ? 'PIN de 4 dígitos'
                            : 'Apagado · no sale al entrar',
                        alTocar: () => editarUsuario(context, m),
                        derecha: Interruptor(
                          valor: m.activo,
                          etiqueta: 'Activo: ${m.nombre}',
                          alCambiar: (v) => s.usuarios.activar(m.id, v),
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
            const SizedBox(height: 12),
            BotonContorno(
              texto: 'Agregar mesero',
              icono: Icono.plus,
              alTocar: () => editarUsuario(context, null),
              alto: 48,
              radio: 14,
              color: Colores.fuego,
              tamanoTexto: 13,
              peso: Peso.semibold,
              tamanoIcono: 18,
              separacion: 8,
            ),
          ],
        ),
      ),
    );
  }
}

class _FilaUsuario extends StatelessWidget {
  const _FilaUsuario({
    required this.usuario,
    required this.detalle,
    required this.alTocar,
    this.etiqueta,
    this.derecha,
  });

  final Usuario usuario;
  final String detalle;
  final VoidCallback alTocar;
  final String? etiqueta;
  final Widget? derecha;

  @override
  Widget build(BuildContext context) {
    final apagado = !usuario.activo;
    return Pulsable(
      alTocar: alTocar,
      color: Colores.superficie,
      radio: 14,
      etiqueta: 'Editar ${usuario.nombre}',
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: etiqueta != null ? Colores.fuego : Colores.superficie2,
                shape: BoxShape.circle,
              ),
              child: Text(
                usuario.nombre.substring(0, 1).toUpperCase(),
                style: Tipo.bebas(
                  22,
                  color: etiqueta != null ? Colores.tinta : Colores.texto,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          usuario.nombre,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Tipo.poppins(
                            14,
                            peso: Peso.semibold,
                            color: apagado ? Colores.texto3 : Colores.texto,
                          ),
                        ),
                      ),
                      if (etiqueta != null) ...[
                        const SizedBox(width: 6),
                        Text(
                          etiqueta!,
                          style: Tipo.poppins(10, color: Colores.texto3),
                        ),
                      ],
                    ],
                  ),
                  Text(
                    detalle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Tipo.poppins(11, color: Colores.texto2),
                  ),
                ],
              ),
            ),
            if (derecha != null) ...[const SizedBox(width: 12), derecha!],
          ],
        ),
      ),
    );
  }
}

/// Hoja para crear un mesero ([usuario] `null`) o cambiar nombre y PIN.
Future<void> editarUsuario(BuildContext context, Usuario? usuario) {
  return mostrarHoja<void>(context, (_) => _HojaUsuario(usuario: usuario));
}

class _HojaUsuario extends StatefulWidget {
  const _HojaUsuario({required this.usuario});

  final Usuario? usuario;

  @override
  State<_HojaUsuario> createState() => _HojaUsuarioState();
}

class _HojaUsuarioState extends State<_HojaUsuario> {
  late final _nombre = TextEditingController(text: widget.usuario?.nombre);
  final _pin = TextEditingController();
  final _pin2 = TextEditingController();
  String? _error;

  bool get _nuevo => widget.usuario == null;
  bool get _esDuenio => widget.usuario?.rol == RolUsuario.duenio;

  @override
  void dispose() {
    _nombre.dispose();
    _pin.dispose();
    _pin2.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    final s = context.servicios;
    final sesion = AlcanceSesion.de(context);
    final nav = Navigator.of(context);
    final nombre = _nombre.text.trim();
    final pin = _pin.text;
    if (nombre.isEmpty) return setState(() => _error = 'Escribe el nombre.');
    if ((_nuevo || pin.isNotEmpty) && pin.length != 4) {
      return setState(() => _error = 'El PIN lleva 4 dígitos.');
    }
    if (pin != _pin2.text) {
      return setState(() => _error = 'Los dos PIN no coinciden.');
    }
    if (_nuevo) {
      await s.usuarios.crearMesero(nombre, pin);
    } else {
      final id = widget.usuario!.id;
      await s.usuarios.renombrar(id, nombre);
      if (pin.isNotEmpty) await s.usuarios.cambiarPin(id, pin);
      final u = await s.usuarios.porId(id);
      if (u != null) sesion.actualizar(u);
    }
    nav.pop();
  }

  @override
  Widget build(BuildContext context) {
    final soloDigitos = [
      FilteringTextInputFormatter.digitsOnly,
      LengthLimitingTextInputFormatter(4),
    ];
    return CuerpoHoja(
      titulo: _nuevo
          ? 'NUEVO MESERO'
          : (_esDuenio ? 'TU PIN' : 'EDITAR MESERO'),
      hijos: [
        CampoTexto(
          etiqueta: 'Nombre',
          icono: Icono.user,
          controlador: _nombre,
          mayusculas: TextCapitalization.words,
        ),
        CampoTexto(
          etiqueta: _nuevo ? 'PIN de 4 dígitos' : 'PIN nuevo (vacío = igual)',
          icono: Icono.lock,
          controlador: _pin,
          teclado: TextInputType.number,
          formatos: soloDigitos,
          oculto: true,
        ),
        CampoTexto(
          etiqueta: 'Repite el PIN',
          icono: Icono.lock,
          controlador: _pin2,
          teclado: TextInputType.number,
          formatos: soloDigitos,
          oculto: true,
          accion: TextInputAction.done,
        ),
        if (_error != null)
          Text(_error!, style: Tipo.poppins(12, color: Colores.alerta)),
        BotonPrimario(
          texto: _nuevo ? 'Agregar mesero' : 'Guardar',
          alTocar: _guardar,
        ),
      ],
    );
  }
}
