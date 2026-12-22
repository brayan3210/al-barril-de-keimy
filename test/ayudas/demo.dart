import 'package:al_barril_keimy/app/reloj.dart';
import 'package:al_barril_keimy/app/servicios.dart';
import 'package:al_barril_keimy/datos/base/base_datos.dart';
import 'package:al_barril_keimy/datos/repos/repo_ajustes.dart';
import 'package:al_barril_keimy/servicios/impresion/impresora.dart';
import 'package:al_barril_keimy/servicios/impresion/tickets.dart';
import 'package:drift/drift.dart';

import 'google_falso.dart';
import 'impresora_falsa.dart';

/// Hora de las capturas: sábado 19 de diciembre de 2026, 7:15 p. m.
final ahoraDemo = DateTime(2026, 12, 19, 19, 15);

/// PIN de los meseros de prueba.
const pinDemo = '1234';

/// Servicios sobre una base en memoria con los datos del Figma.
Future<Servicios> serviciosDemo({DateTime? ahora}) async {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final s = Servicios(
    db: BaseDatos.memoria(),
    reloj: RelojFijo(ahora ?? ahoraDemo),
    google: GoogleFalso(),
    impresora: ImpresoraFalsa(),
    // En las pruebas el logo no se dibuja (necesita la GPU).
    logo: () async => null,
  );
  await cargarDemo(s);
  await s.iniciar();
  // Una prueba que salió bien: la impresora queda «Conectada».
  await s.impresion.imprimir(
    Tickets.prueba(negocio: 'x', impresora: 'PT-210', hora: s.reloj.ahora()),
  );
  (s.impresora as ImpresoraFalsa).enviados.clear();
  return s;
}

RelojFijo relojDe(Servicios s) => s.reloj as RelojFijo;
ImpresoraFalsa impresoraDe(Servicios s) => s.impresora as ImpresoraFalsa;

/// Carga en la base los datos que muestra el Figma.
Future<void> cargarDemo(Servicios s) async {
  final db = s.db;
  final creado = DateTime(2026, 12, 1);
  await db
      .into(db.usuarios)
      .insert(
        UsuariosCompanion.insert(
          nombre: 'Keimy',
          rol: RolUsuario.duenio,
          correo: const Value('keimy@ejemplo.com'),
          creado: creado,
        ),
      );
  for (final nombre in ['Andrés', 'Carolina', 'Julián']) {
    await s.usuarios.crearMesero(nombre, pinDemo);
  }
  await s.ajustes.poner(Clave.telefono, '300 000 0000');
  await s.ajustes.poner(Clave.numeroNequi, '300 000 0000');
  await s.impresion.elegir(
    const DispositivoBt(nombre: 'PT-210', direccion: '66:22:B1:00:00:01'),
  );
  await _servicio(s);
  // En el Figma de 11 la Heineken está agotada.
  await (s.db.update(s.db.productos)..where((p) => p.nombre.equals('Heineken')))
      .write(const ProductosCompanion(disponible: Value(false)));
}

DateTime _a(int h, int m, [int seg = 0]) => DateTime(2026, 12, 19, h, m, seg);

/// El servicio de las 7:15 p. m. del Figma (02, 03, 05, 13, 14).
Future<void> _servicio(Servicios s) async {
  final db = s.db;
  final productos = {
    for (final p in await db.select(db.productos).get()) p.nombre: p,
  };
  final usuarios = {
    for (final u in await db.select(db.usuarios).get()) u.nombre: u.id,
  };
  final andres = usuarios['Andrés']!;
  final turno = await db
      .into(db.turnos)
      .insert(TurnosCompanion.insert(numero: 1, apertura: _a(18, 2)));

  Future<int> orden(
    int numero,
    DateTime creada, {
    TipoOrden tipo = TipoOrden.mesa,
    int? mesa,
    String? cliente,
    String? direccion,
    int domicilio = 0,
    int? personas,
    bool porCobrar = false,
    EstadoOrden estado = EstadoOrden.abierta,
  }) => db
      .into(db.ordenes)
      .insert(
        OrdenesCompanion.insert(
          numero: numero,
          turnoId: turno,
          tipo: tipo,
          mesa: Value(mesa),
          cliente: Value(cliente),
          direccion: Value(direccion),
          valorDomicilio: Value(domicilio),
          personas: Value(personas),
          meseroId: andres,
          estado: Value(estado),
          porCobrar: Value(porCobrar),
          creada: creada,
          cerrada: Value(estado == EstadoOrden.abierta ? null : creada),
        ),
      );

  Future<int> comanda(
    int ordenId,
    int envio,
    DateTime creada, {
    DateTime? impresa,
    DateTime? lista,
  }) => db
      .into(db.comandas)
      .insert(
        ComandasCompanion.insert(
          ordenId: ordenId,
          envio: envio,
          creada: creada,
          impresa: Value(impresa),
          lista: Value(lista),
        ),
      );

  Future<void> item(
    int ordenId,
    String producto, {
    int cantidad = 1,
    int? comandaId,
    String notas = '[]',
  }) async {
    final p = productos[producto]!;
    await db
        .into(db.ordenItems)
        .insert(
          OrdenItemsCompanion.insert(
            ordenId: ordenId,
            productoId: p.id,
            nombre: p.nombre,
            precio: p.precio,
            cantidad: cantidad,
            notas: Value(notas),
            comandaId: Value(comandaId),
            creado: _a(18, 2),
          ),
        );
  }

  // Siete órdenes ya cobradas antes de las 7 (sus comandas están listas):
  // con las demás suman las 12 listas del Figma.
  for (var i = 0; i < 7; i++) {
    final hora = _a(18, 5 + i * 5);
    final o = await orden(
      134 + i,
      hora,
      mesa: 1 + i % 9,
      estado: EstadoOrden.cobrada,
    );
    final c = await comanda(
      o,
      1,
      hora,
      impresa: hora,
      lista: hora.add(const Duration(minutes: 12)),
    );
    await item(o, 'Picada personal', comandaId: c);
    await db
        .into(db.pagos)
        .insert(
          PagosCompanion.insert(
            ordenId: o,
            turnoId: turno,
            metodo: MetodoPago.efectivo,
            monto: 30000,
            recibido: const Value(30000),
            cambio: const Value(0),
            fecha: hora.add(const Duration(minutes: 30)),
            usuarioId: andres,
          ),
        );
  }

  // Mesa 3 (#0142): por cobrar, con dos productos nuevos sin enviar.
  final mesa3 = await orden(
    142,
    _a(18, 10),
    mesa: 3,
    personas: 2,
    porCobrar: true,
  );
  final c31 = await comanda(
    mesa3,
    1,
    _a(18, 14),
    impresa: _a(18, 14),
    lista: _a(18, 30),
  );
  await item(mesa3, 'Picada para 2', comandaId: c31);
  await item(mesa3, 'Águila', cantidad: 2, comandaId: c31);
  await item(
    mesa3,
    'Hamburguesa al barril',
    notas: '["Sin cebolla","Bien asada"]',
  );
  await item(mesa3, 'Coca-Cola 1,5 L');

  // Mesa 7 (#0143): la comanda no se imprimió.
  final mesa7 = await orden(143, _a(18, 23), mesa: 7);
  final c7 = await comanda(mesa7, 1, _a(19, 1));
  await item(mesa7, 'Picada 3–4 personas', comandaId: c7);
  await item(mesa7, 'Águila', cantidad: 4, comandaId: c7);
  await item(mesa7, 'Wrap');

  // Mesa 2 (#0144) y mesa 5 (#0148), con sus comandas ya listas.
  final mesa2 = await orden(144, _a(18, 37), mesa: 2);
  final c2 = await comanda(
    mesa2,
    1,
    _a(18, 40),
    impresa: _a(18, 40),
    lista: _a(18, 58),
  );
  await item(mesa2, 'Picada para 2', comandaId: c2);
  await item(mesa2, 'Coca-Cola 400 ml', comandaId: c2);
  await item(mesa2, 'Águila', comandaId: c2);

  // Para llevar de Carlos (#0145), en cocina.
  final carlos = await orden(
    145,
    _a(19, 8),
    tipo: TipoOrden.paraLlevar,
    cliente: 'Carlos Rodríguez',
  );
  final cc = await comanda(carlos, 1, _a(19, 9), impresa: _a(19, 12));
  await item(carlos, 'Picada personal', cantidad: 2, comandaId: cc);
  await item(carlos, 'Wrap', comandaId: cc, notas: '["Salsas aparte"]');

  // Un domicilio en camino (#0146) y otro para llevar (#0147), listos.
  final dom = await orden(
    146,
    _a(18, 50),
    tipo: TipoOrden.domicilio,
    cliente: 'Laura',
    direccion: 'Cra 10 # 15-22',
    domicilio: 3000,
  );
  final cd = await comanda(
    dom,
    1,
    _a(18, 52),
    impresa: _a(18, 52),
    lista: _a(19, 5),
  );
  await item(dom, 'Hamburguesa al barril', cantidad: 2, comandaId: cd);
  final llevar2 = await orden(
    147,
    _a(18, 55),
    tipo: TipoOrden.paraLlevar,
    cliente: 'Diana',
  );
  final cl = await comanda(
    llevar2,
    1,
    _a(18, 56),
    impresa: _a(18, 56),
    lista: _a(19, 6),
  );
  await item(llevar2, 'Wrap', cantidad: 2, comandaId: cl);

  final mesa5 = await orden(148, _a(19, 3), mesa: 5);
  final c5 = await comanda(
    mesa5,
    1,
    _a(19, 5),
    impresa: _a(19, 5),
    lista: _a(19, 14),
  );
  await item(mesa5, 'Picada personal', comandaId: c5);
}

/// Id de la orden de la mesa [mesa] (o de la orden con ese número).
Future<int> ordenDemo(Servicios s, {int? mesa, int? numero}) async {
  final q = s.db.select(s.db.ordenes)
    ..where(
      (o) => mesa != null
          ? o.mesa.equals(mesa) & o.estado.equalsValue(EstadoOrden.abierta)
          : o.numero.equals(numero!),
    );
  return (await q.getSingle()).id;
}

/// Manda a cocina lo nuevo de la mesa 3 a las 7:12:45 p. m., impreso, como
/// en 13 y 14 del Figma.
Future<int> enviarMesa3(Servicios s) async {
  final reloj = relojDe(s);
  final antes = reloj.momento;
  reloj.momento = _a(19, 12, 45);
  final id = await s.ordenes.enviarACocina(await ordenDemo(s, mesa: 3));
  await s.ordenes.marcarImpresa(id);
  reloj.momento = antes;
  return id;
}
