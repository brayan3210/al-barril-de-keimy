import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../datos/base/base_datos.dart';
import '../datos/repos/repo_ajustes.dart';
import '../datos/repos/repo_inventario.dart';
import '../datos/repos/repo_menu.dart';
import '../datos/repos/repo_ordenes.dart';
import '../datos/repos/repo_turnos.dart';
import '../datos/repos/repo_usuarios.dart';
import '../servicios/cuenta_google.dart';
import '../servicios/fotos.dart';
import '../servicios/impresion/escpos.dart';
import '../servicios/impresion/impresora.dart';
import '../servicios/impresion/logo_1bit.dart';
import '../servicios/respaldo/respaldos.dart';
import 'reloj.dart';

/// Todo lo que las pantallas usan para leer y guardar: la base local, la
/// hora y los servicios del celular (Google, impresora, Drive).
class Servicios {
  Servicios({
    required this.db,
    this.reloj = const Reloj(),
    CuentaGoogle? google,
    Impresora? impresora,
    Fotos? fotos,
    Future<LogoBits?> Function()? logo,
    this.almacenElegido,
    this.carpetaTemporal,
  }) : _logo = logo ?? logoUnBit,
       google = google ?? CuentaGoogleReal(),
       impresora = impresora ?? ImpresoraBluetooth(),
       fotos = fotos ?? FotosCelular();

  final BaseDatos db;
  final Reloj reloj;
  final CuentaGoogle google;
  final Impresora impresora;
  final Fotos fotos;

  /// En pruebas, un almacén falso; si no, el Drive del dueño.
  final AlmacenRespaldos? almacenElegido;

  /// Dónde van los respaldos (la carpeta oculta del Drive del dueño).
  late final almacen = almacenElegido ?? AlmacenDrive(google);
  late final respaldos = Respaldos(
    db,
    almacen,
    ajustes,
    reloj,
    carpetaTemporal: carpetaTemporal,
  );

  /// En pruebas, una carpeta temporal del sistema (path_provider no está).
  final Future<Directory> Function()? carpetaTemporal;

  /// Los mismos servicios del celular sobre otra base (al restaurar).
  Servicios conBase(BaseDatos otra) => Servicios(
    db: otra,
    reloj: reloj,
    google: google,
    impresora: impresora,
    fotos: fotos,
    logo: _logo,
    almacenElegido: almacen,
    carpetaTemporal: carpetaTemporal,
  );
  final Future<LogoBits?> Function() _logo;
  LogoBits? _logoListo;

  /// El logo de 1 bit del recibo (se arma una sola vez).
  Future<LogoBits?> logoRecibo() async => _logoListo ??= await _logo();

  late final ajustes = RepoAjustes(db);
  late final usuarios = RepoUsuarios(db, reloj);
  late final menu = RepoMenu(db);
  late final inventario = RepoInventario(db, reloj);
  // Las órdenes descuentan y devuelven inventario por receta.
  late final ordenes = _conInventario(RepoOrdenes(db, reloj, ajustes));

  RepoOrdenes _conInventario(RepoOrdenes o) {
    inventario.conectar(o);
    return o;
  }

  late final turnos = RepoTurnos(db, reloj, ordenes);
  late final impresion = ServicioImpresion(ajustes, impresora);

  /// Lo que hay que leer antes de mostrar la app.
  Future<void> iniciar() => impresion.cargar();

  Future<void> cerrar() => db.close();
}

/// Pone los [Servicios] al alcance de cualquier pantalla.
class AlcanceServicios extends InheritedWidget {
  const AlcanceServicios({
    super.key,
    required this.servicios,
    required super.child,
  });

  final Servicios servicios;

  static Servicios de(BuildContext context) {
    final alcance = context.getInheritedWidgetOfExactType<AlcanceServicios>();
    assert(alcance != null, 'Falta AlcanceServicios arriba en el árbol');
    return alcance!.servicios;
  }

  @override
  bool updateShouldNotify(AlcanceServicios oldWidget) =>
      servicios != oldWidget.servicios;
}

extension ServiciosDelContexto on BuildContext {
  Servicios get servicios => AlcanceServicios.de(this);
}
