// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_datos.dart';

// ignore_for_file: type=lint
class $UsuariosTable extends Usuarios with TableInfo<$UsuariosTable, Usuario> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsuariosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 40,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<RolUsuario, String> rol =
      GeneratedColumn<String>(
        'rol',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<RolUsuario>($UsuariosTable.$converterrol);
  static const VerificationMeta _correoMeta = const VerificationMeta('correo');
  @override
  late final GeneratedColumn<String> correo = GeneratedColumn<String>(
    'correo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinHashMeta = const VerificationMeta(
    'pinHash',
  );
  @override
  late final GeneratedColumn<String> pinHash = GeneratedColumn<String>(
    'pin_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinSalMeta = const VerificationMeta('pinSal');
  @override
  late final GeneratedColumn<String> pinSal = GeneratedColumn<String>(
    'pin_sal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _intentosFallidosMeta = const VerificationMeta(
    'intentosFallidos',
  );
  @override
  late final GeneratedColumn<int> intentosFallidos = GeneratedColumn<int>(
    'intentos_fallidos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _bloqueadoHastaMeta = const VerificationMeta(
    'bloqueadoHasta',
  );
  @override
  late final GeneratedColumn<DateTime> bloqueadoHasta =
      GeneratedColumn<DateTime>(
        'bloqueado_hasta',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _creadoMeta = const VerificationMeta('creado');
  @override
  late final GeneratedColumn<DateTime> creado = GeneratedColumn<DateTime>(
    'creado',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombre,
    rol,
    correo,
    pinHash,
    pinSal,
    intentosFallidos,
    bloqueadoHasta,
    activo,
    creado,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'usuarios';
  @override
  VerificationContext validateIntegrity(
    Insertable<Usuario> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('correo')) {
      context.handle(
        _correoMeta,
        correo.isAcceptableOrUnknown(data['correo']!, _correoMeta),
      );
    }
    if (data.containsKey('pin_hash')) {
      context.handle(
        _pinHashMeta,
        pinHash.isAcceptableOrUnknown(data['pin_hash']!, _pinHashMeta),
      );
    }
    if (data.containsKey('pin_sal')) {
      context.handle(
        _pinSalMeta,
        pinSal.isAcceptableOrUnknown(data['pin_sal']!, _pinSalMeta),
      );
    }
    if (data.containsKey('intentos_fallidos')) {
      context.handle(
        _intentosFallidosMeta,
        intentosFallidos.isAcceptableOrUnknown(
          data['intentos_fallidos']!,
          _intentosFallidosMeta,
        ),
      );
    }
    if (data.containsKey('bloqueado_hasta')) {
      context.handle(
        _bloqueadoHastaMeta,
        bloqueadoHasta.isAcceptableOrUnknown(
          data['bloqueado_hasta']!,
          _bloqueadoHastaMeta,
        ),
      );
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    if (data.containsKey('creado')) {
      context.handle(
        _creadoMeta,
        creado.isAcceptableOrUnknown(data['creado']!, _creadoMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Usuario map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Usuario(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      rol: $UsuariosTable.$converterrol.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}rol'],
        )!,
      ),
      correo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}correo'],
      ),
      pinHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_hash'],
      ),
      pinSal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_sal'],
      ),
      intentosFallidos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intentos_fallidos'],
      )!,
      bloqueadoHasta: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}bloqueado_hasta'],
      ),
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
      creado: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado'],
      )!,
    );
  }

  @override
  $UsuariosTable createAlias(String alias) {
    return $UsuariosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<RolUsuario, String, String> $converterrol =
      const EnumNameConverter<RolUsuario>(RolUsuario.values);
}

class Usuario extends DataClass implements Insertable<Usuario> {
  final int id;
  final String nombre;
  final RolUsuario rol;

  /// Cuenta de Google del dueño.
  final String? correo;

  /// PIN de 4 dígitos, solo como hash con sal (nunca el número).
  final String? pinHash;
  final String? pinSal;
  final int intentosFallidos;
  final DateTime? bloqueadoHasta;
  final bool activo;
  final DateTime creado;
  const Usuario({
    required this.id,
    required this.nombre,
    required this.rol,
    this.correo,
    this.pinHash,
    this.pinSal,
    required this.intentosFallidos,
    this.bloqueadoHasta,
    required this.activo,
    required this.creado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    {
      map['rol'] = Variable<String>($UsuariosTable.$converterrol.toSql(rol));
    }
    if (!nullToAbsent || correo != null) {
      map['correo'] = Variable<String>(correo);
    }
    if (!nullToAbsent || pinHash != null) {
      map['pin_hash'] = Variable<String>(pinHash);
    }
    if (!nullToAbsent || pinSal != null) {
      map['pin_sal'] = Variable<String>(pinSal);
    }
    map['intentos_fallidos'] = Variable<int>(intentosFallidos);
    if (!nullToAbsent || bloqueadoHasta != null) {
      map['bloqueado_hasta'] = Variable<DateTime>(bloqueadoHasta);
    }
    map['activo'] = Variable<bool>(activo);
    map['creado'] = Variable<DateTime>(creado);
    return map;
  }

  UsuariosCompanion toCompanion(bool nullToAbsent) {
    return UsuariosCompanion(
      id: Value(id),
      nombre: Value(nombre),
      rol: Value(rol),
      correo: correo == null && nullToAbsent
          ? const Value.absent()
          : Value(correo),
      pinHash: pinHash == null && nullToAbsent
          ? const Value.absent()
          : Value(pinHash),
      pinSal: pinSal == null && nullToAbsent
          ? const Value.absent()
          : Value(pinSal),
      intentosFallidos: Value(intentosFallidos),
      bloqueadoHasta: bloqueadoHasta == null && nullToAbsent
          ? const Value.absent()
          : Value(bloqueadoHasta),
      activo: Value(activo),
      creado: Value(creado),
    );
  }

  factory Usuario.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Usuario(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      rol: $UsuariosTable.$converterrol.fromJson(
        serializer.fromJson<String>(json['rol']),
      ),
      correo: serializer.fromJson<String?>(json['correo']),
      pinHash: serializer.fromJson<String?>(json['pinHash']),
      pinSal: serializer.fromJson<String?>(json['pinSal']),
      intentosFallidos: serializer.fromJson<int>(json['intentosFallidos']),
      bloqueadoHasta: serializer.fromJson<DateTime?>(json['bloqueadoHasta']),
      activo: serializer.fromJson<bool>(json['activo']),
      creado: serializer.fromJson<DateTime>(json['creado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'rol': serializer.toJson<String>(
        $UsuariosTable.$converterrol.toJson(rol),
      ),
      'correo': serializer.toJson<String?>(correo),
      'pinHash': serializer.toJson<String?>(pinHash),
      'pinSal': serializer.toJson<String?>(pinSal),
      'intentosFallidos': serializer.toJson<int>(intentosFallidos),
      'bloqueadoHasta': serializer.toJson<DateTime?>(bloqueadoHasta),
      'activo': serializer.toJson<bool>(activo),
      'creado': serializer.toJson<DateTime>(creado),
    };
  }

  Usuario copyWith({
    int? id,
    String? nombre,
    RolUsuario? rol,
    Value<String?> correo = const Value.absent(),
    Value<String?> pinHash = const Value.absent(),
    Value<String?> pinSal = const Value.absent(),
    int? intentosFallidos,
    Value<DateTime?> bloqueadoHasta = const Value.absent(),
    bool? activo,
    DateTime? creado,
  }) => Usuario(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    rol: rol ?? this.rol,
    correo: correo.present ? correo.value : this.correo,
    pinHash: pinHash.present ? pinHash.value : this.pinHash,
    pinSal: pinSal.present ? pinSal.value : this.pinSal,
    intentosFallidos: intentosFallidos ?? this.intentosFallidos,
    bloqueadoHasta: bloqueadoHasta.present
        ? bloqueadoHasta.value
        : this.bloqueadoHasta,
    activo: activo ?? this.activo,
    creado: creado ?? this.creado,
  );
  Usuario copyWithCompanion(UsuariosCompanion data) {
    return Usuario(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      rol: data.rol.present ? data.rol.value : this.rol,
      correo: data.correo.present ? data.correo.value : this.correo,
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
      pinSal: data.pinSal.present ? data.pinSal.value : this.pinSal,
      intentosFallidos: data.intentosFallidos.present
          ? data.intentosFallidos.value
          : this.intentosFallidos,
      bloqueadoHasta: data.bloqueadoHasta.present
          ? data.bloqueadoHasta.value
          : this.bloqueadoHasta,
      activo: data.activo.present ? data.activo.value : this.activo,
      creado: data.creado.present ? data.creado.value : this.creado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Usuario(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('rol: $rol, ')
          ..write('correo: $correo, ')
          ..write('pinHash: $pinHash, ')
          ..write('pinSal: $pinSal, ')
          ..write('intentosFallidos: $intentosFallidos, ')
          ..write('bloqueadoHasta: $bloqueadoHasta, ')
          ..write('activo: $activo, ')
          ..write('creado: $creado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nombre,
    rol,
    correo,
    pinHash,
    pinSal,
    intentosFallidos,
    bloqueadoHasta,
    activo,
    creado,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Usuario &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.rol == this.rol &&
          other.correo == this.correo &&
          other.pinHash == this.pinHash &&
          other.pinSal == this.pinSal &&
          other.intentosFallidos == this.intentosFallidos &&
          other.bloqueadoHasta == this.bloqueadoHasta &&
          other.activo == this.activo &&
          other.creado == this.creado);
}

class UsuariosCompanion extends UpdateCompanion<Usuario> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<RolUsuario> rol;
  final Value<String?> correo;
  final Value<String?> pinHash;
  final Value<String?> pinSal;
  final Value<int> intentosFallidos;
  final Value<DateTime?> bloqueadoHasta;
  final Value<bool> activo;
  final Value<DateTime> creado;
  const UsuariosCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.rol = const Value.absent(),
    this.correo = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.pinSal = const Value.absent(),
    this.intentosFallidos = const Value.absent(),
    this.bloqueadoHasta = const Value.absent(),
    this.activo = const Value.absent(),
    this.creado = const Value.absent(),
  });
  UsuariosCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    required RolUsuario rol,
    this.correo = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.pinSal = const Value.absent(),
    this.intentosFallidos = const Value.absent(),
    this.bloqueadoHasta = const Value.absent(),
    this.activo = const Value.absent(),
    required DateTime creado,
  }) : nombre = Value(nombre),
       rol = Value(rol),
       creado = Value(creado);
  static Insertable<Usuario> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<String>? rol,
    Expression<String>? correo,
    Expression<String>? pinHash,
    Expression<String>? pinSal,
    Expression<int>? intentosFallidos,
    Expression<DateTime>? bloqueadoHasta,
    Expression<bool>? activo,
    Expression<DateTime>? creado,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (rol != null) 'rol': rol,
      if (correo != null) 'correo': correo,
      if (pinHash != null) 'pin_hash': pinHash,
      if (pinSal != null) 'pin_sal': pinSal,
      if (intentosFallidos != null) 'intentos_fallidos': intentosFallidos,
      if (bloqueadoHasta != null) 'bloqueado_hasta': bloqueadoHasta,
      if (activo != null) 'activo': activo,
      if (creado != null) 'creado': creado,
    });
  }

  UsuariosCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<RolUsuario>? rol,
    Value<String?>? correo,
    Value<String?>? pinHash,
    Value<String?>? pinSal,
    Value<int>? intentosFallidos,
    Value<DateTime?>? bloqueadoHasta,
    Value<bool>? activo,
    Value<DateTime>? creado,
  }) {
    return UsuariosCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      rol: rol ?? this.rol,
      correo: correo ?? this.correo,
      pinHash: pinHash ?? this.pinHash,
      pinSal: pinSal ?? this.pinSal,
      intentosFallidos: intentosFallidos ?? this.intentosFallidos,
      bloqueadoHasta: bloqueadoHasta ?? this.bloqueadoHasta,
      activo: activo ?? this.activo,
      creado: creado ?? this.creado,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (rol.present) {
      map['rol'] = Variable<String>(
        $UsuariosTable.$converterrol.toSql(rol.value),
      );
    }
    if (correo.present) {
      map['correo'] = Variable<String>(correo.value);
    }
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    if (pinSal.present) {
      map['pin_sal'] = Variable<String>(pinSal.value);
    }
    if (intentosFallidos.present) {
      map['intentos_fallidos'] = Variable<int>(intentosFallidos.value);
    }
    if (bloqueadoHasta.present) {
      map['bloqueado_hasta'] = Variable<DateTime>(bloqueadoHasta.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    if (creado.present) {
      map['creado'] = Variable<DateTime>(creado.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsuariosCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('rol: $rol, ')
          ..write('correo: $correo, ')
          ..write('pinHash: $pinHash, ')
          ..write('pinSal: $pinSal, ')
          ..write('intentosFallidos: $intentosFallidos, ')
          ..write('bloqueadoHasta: $bloqueadoHasta, ')
          ..write('activo: $activo, ')
          ..write('creado: $creado')
          ..write(')'))
        .toString();
  }
}

class $AjustesTable extends Ajustes with TableInfo<$AjustesTable, Ajuste> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AjustesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _claveMeta = const VerificationMeta('clave');
  @override
  late final GeneratedColumn<String> clave = GeneratedColumn<String>(
    'clave',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<String> valor = GeneratedColumn<String>(
    'valor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [clave, valor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ajustes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Ajuste> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('clave')) {
      context.handle(
        _claveMeta,
        clave.isAcceptableOrUnknown(data['clave']!, _claveMeta),
      );
    } else if (isInserting) {
      context.missing(_claveMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {clave};
  @override
  Ajuste map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Ajuste(
      clave: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clave'],
      )!,
      valor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}valor'],
      )!,
    );
  }

  @override
  $AjustesTable createAlias(String alias) {
    return $AjustesTable(attachedDatabase, alias);
  }
}

class Ajuste extends DataClass implements Insertable<Ajuste> {
  final String clave;
  final String valor;
  const Ajuste({required this.clave, required this.valor});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['clave'] = Variable<String>(clave);
    map['valor'] = Variable<String>(valor);
    return map;
  }

  AjustesCompanion toCompanion(bool nullToAbsent) {
    return AjustesCompanion(clave: Value(clave), valor: Value(valor));
  }

  factory Ajuste.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Ajuste(
      clave: serializer.fromJson<String>(json['clave']),
      valor: serializer.fromJson<String>(json['valor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'clave': serializer.toJson<String>(clave),
      'valor': serializer.toJson<String>(valor),
    };
  }

  Ajuste copyWith({String? clave, String? valor}) =>
      Ajuste(clave: clave ?? this.clave, valor: valor ?? this.valor);
  Ajuste copyWithCompanion(AjustesCompanion data) {
    return Ajuste(
      clave: data.clave.present ? data.clave.value : this.clave,
      valor: data.valor.present ? data.valor.value : this.valor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Ajuste(')
          ..write('clave: $clave, ')
          ..write('valor: $valor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(clave, valor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Ajuste &&
          other.clave == this.clave &&
          other.valor == this.valor);
}

class AjustesCompanion extends UpdateCompanion<Ajuste> {
  final Value<String> clave;
  final Value<String> valor;
  final Value<int> rowid;
  const AjustesCompanion({
    this.clave = const Value.absent(),
    this.valor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AjustesCompanion.insert({
    required String clave,
    required String valor,
    this.rowid = const Value.absent(),
  }) : clave = Value(clave),
       valor = Value(valor);
  static Insertable<Ajuste> custom({
    Expression<String>? clave,
    Expression<String>? valor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (clave != null) 'clave': clave,
      if (valor != null) 'valor': valor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AjustesCompanion copyWith({
    Value<String>? clave,
    Value<String>? valor,
    Value<int>? rowid,
  }) {
    return AjustesCompanion(
      clave: clave ?? this.clave,
      valor: valor ?? this.valor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (clave.present) {
      map['clave'] = Variable<String>(clave.value);
    }
    if (valor.present) {
      map['valor'] = Variable<String>(valor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AjustesCompanion(')
          ..write('clave: $clave, ')
          ..write('valor: $valor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoriasTable extends Categorias
    with TableInfo<$CategoriasTable, Categoria> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
    'orden',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nombre, orden];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categorias';
  @override
  VerificationContext validateIntegrity(
    Insertable<Categoria> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('orden')) {
      context.handle(
        _ordenMeta,
        orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta),
      );
    } else if (isInserting) {
      context.missing(_ordenMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Categoria map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Categoria(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      orden: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden'],
      )!,
    );
  }

  @override
  $CategoriasTable createAlias(String alias) {
    return $CategoriasTable(attachedDatabase, alias);
  }
}

class Categoria extends DataClass implements Insertable<Categoria> {
  final int id;
  final String nombre;
  final int orden;
  const Categoria({
    required this.id,
    required this.nombre,
    required this.orden,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    map['orden'] = Variable<int>(orden);
    return map;
  }

  CategoriasCompanion toCompanion(bool nullToAbsent) {
    return CategoriasCompanion(
      id: Value(id),
      nombre: Value(nombre),
      orden: Value(orden),
    );
  }

  factory Categoria.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Categoria(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      orden: serializer.fromJson<int>(json['orden']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'orden': serializer.toJson<int>(orden),
    };
  }

  Categoria copyWith({int? id, String? nombre, int? orden}) => Categoria(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    orden: orden ?? this.orden,
  );
  Categoria copyWithCompanion(CategoriasCompanion data) {
    return Categoria(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      orden: data.orden.present ? data.orden.value : this.orden,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Categoria(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('orden: $orden')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nombre, orden);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Categoria &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.orden == this.orden);
}

class CategoriasCompanion extends UpdateCompanion<Categoria> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<int> orden;
  const CategoriasCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.orden = const Value.absent(),
  });
  CategoriasCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    required int orden,
  }) : nombre = Value(nombre),
       orden = Value(orden);
  static Insertable<Categoria> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<int>? orden,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (orden != null) 'orden': orden,
    });
  }

  CategoriasCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<int>? orden,
  }) {
    return CategoriasCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      orden: orden ?? this.orden,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriasCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('orden: $orden')
          ..write(')'))
        .toString();
  }
}

class $ProductosTable extends Productos
    with TableInfo<$ProductosTable, Producto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _categoriaIdMeta = const VerificationMeta(
    'categoriaId',
  );
  @override
  late final GeneratedColumn<int> categoriaId = GeneratedColumn<int>(
    'categoria_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categorias (id)',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _precioMeta = const VerificationMeta('precio');
  @override
  late final GeneratedColumn<int> precio = GeneratedColumn<int>(
    'precio',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _disponibleMeta = const VerificationMeta(
    'disponible',
  );
  @override
  late final GeneratedColumn<bool> disponible = GeneratedColumn<bool>(
    'disponible',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("disponible" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
    'orden',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoriaId,
    nombre,
    precio,
    disponible,
    orden,
    activo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'productos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Producto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('categoria_id')) {
      context.handle(
        _categoriaIdMeta,
        categoriaId.isAcceptableOrUnknown(
          data['categoria_id']!,
          _categoriaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_categoriaIdMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('precio')) {
      context.handle(
        _precioMeta,
        precio.isAcceptableOrUnknown(data['precio']!, _precioMeta),
      );
    } else if (isInserting) {
      context.missing(_precioMeta);
    }
    if (data.containsKey('disponible')) {
      context.handle(
        _disponibleMeta,
        disponible.isAcceptableOrUnknown(data['disponible']!, _disponibleMeta),
      );
    }
    if (data.containsKey('orden')) {
      context.handle(
        _ordenMeta,
        orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta),
      );
    } else if (isInserting) {
      context.missing(_ordenMeta);
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Producto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Producto(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      categoriaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}categoria_id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      precio: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}precio'],
      )!,
      disponible: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}disponible'],
      )!,
      orden: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden'],
      )!,
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
    );
  }

  @override
  $ProductosTable createAlias(String alias) {
    return $ProductosTable(attachedDatabase, alias);
  }
}

class Producto extends DataClass implements Insertable<Producto> {
  final int id;
  final int categoriaId;
  final String nombre;

  /// Precio en pesos.
  final int precio;

  /// Apagado = «Agotado · oculto en ventas».
  final bool disponible;
  final int orden;

  /// Un producto con ventas no se borra: se retira del menú.
  final bool activo;
  const Producto({
    required this.id,
    required this.categoriaId,
    required this.nombre,
    required this.precio,
    required this.disponible,
    required this.orden,
    required this.activo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['categoria_id'] = Variable<int>(categoriaId);
    map['nombre'] = Variable<String>(nombre);
    map['precio'] = Variable<int>(precio);
    map['disponible'] = Variable<bool>(disponible);
    map['orden'] = Variable<int>(orden);
    map['activo'] = Variable<bool>(activo);
    return map;
  }

  ProductosCompanion toCompanion(bool nullToAbsent) {
    return ProductosCompanion(
      id: Value(id),
      categoriaId: Value(categoriaId),
      nombre: Value(nombre),
      precio: Value(precio),
      disponible: Value(disponible),
      orden: Value(orden),
      activo: Value(activo),
    );
  }

  factory Producto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Producto(
      id: serializer.fromJson<int>(json['id']),
      categoriaId: serializer.fromJson<int>(json['categoriaId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      precio: serializer.fromJson<int>(json['precio']),
      disponible: serializer.fromJson<bool>(json['disponible']),
      orden: serializer.fromJson<int>(json['orden']),
      activo: serializer.fromJson<bool>(json['activo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'categoriaId': serializer.toJson<int>(categoriaId),
      'nombre': serializer.toJson<String>(nombre),
      'precio': serializer.toJson<int>(precio),
      'disponible': serializer.toJson<bool>(disponible),
      'orden': serializer.toJson<int>(orden),
      'activo': serializer.toJson<bool>(activo),
    };
  }

  Producto copyWith({
    int? id,
    int? categoriaId,
    String? nombre,
    int? precio,
    bool? disponible,
    int? orden,
    bool? activo,
  }) => Producto(
    id: id ?? this.id,
    categoriaId: categoriaId ?? this.categoriaId,
    nombre: nombre ?? this.nombre,
    precio: precio ?? this.precio,
    disponible: disponible ?? this.disponible,
    orden: orden ?? this.orden,
    activo: activo ?? this.activo,
  );
  Producto copyWithCompanion(ProductosCompanion data) {
    return Producto(
      id: data.id.present ? data.id.value : this.id,
      categoriaId: data.categoriaId.present
          ? data.categoriaId.value
          : this.categoriaId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      precio: data.precio.present ? data.precio.value : this.precio,
      disponible: data.disponible.present
          ? data.disponible.value
          : this.disponible,
      orden: data.orden.present ? data.orden.value : this.orden,
      activo: data.activo.present ? data.activo.value : this.activo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Producto(')
          ..write('id: $id, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('nombre: $nombre, ')
          ..write('precio: $precio, ')
          ..write('disponible: $disponible, ')
          ..write('orden: $orden, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, categoriaId, nombre, precio, disponible, orden, activo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Producto &&
          other.id == this.id &&
          other.categoriaId == this.categoriaId &&
          other.nombre == this.nombre &&
          other.precio == this.precio &&
          other.disponible == this.disponible &&
          other.orden == this.orden &&
          other.activo == this.activo);
}

class ProductosCompanion extends UpdateCompanion<Producto> {
  final Value<int> id;
  final Value<int> categoriaId;
  final Value<String> nombre;
  final Value<int> precio;
  final Value<bool> disponible;
  final Value<int> orden;
  final Value<bool> activo;
  const ProductosCompanion({
    this.id = const Value.absent(),
    this.categoriaId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.precio = const Value.absent(),
    this.disponible = const Value.absent(),
    this.orden = const Value.absent(),
    this.activo = const Value.absent(),
  });
  ProductosCompanion.insert({
    this.id = const Value.absent(),
    required int categoriaId,
    required String nombre,
    required int precio,
    this.disponible = const Value.absent(),
    required int orden,
    this.activo = const Value.absent(),
  }) : categoriaId = Value(categoriaId),
       nombre = Value(nombre),
       precio = Value(precio),
       orden = Value(orden);
  static Insertable<Producto> custom({
    Expression<int>? id,
    Expression<int>? categoriaId,
    Expression<String>? nombre,
    Expression<int>? precio,
    Expression<bool>? disponible,
    Expression<int>? orden,
    Expression<bool>? activo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoriaId != null) 'categoria_id': categoriaId,
      if (nombre != null) 'nombre': nombre,
      if (precio != null) 'precio': precio,
      if (disponible != null) 'disponible': disponible,
      if (orden != null) 'orden': orden,
      if (activo != null) 'activo': activo,
    });
  }

  ProductosCompanion copyWith({
    Value<int>? id,
    Value<int>? categoriaId,
    Value<String>? nombre,
    Value<int>? precio,
    Value<bool>? disponible,
    Value<int>? orden,
    Value<bool>? activo,
  }) {
    return ProductosCompanion(
      id: id ?? this.id,
      categoriaId: categoriaId ?? this.categoriaId,
      nombre: nombre ?? this.nombre,
      precio: precio ?? this.precio,
      disponible: disponible ?? this.disponible,
      orden: orden ?? this.orden,
      activo: activo ?? this.activo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (categoriaId.present) {
      map['categoria_id'] = Variable<int>(categoriaId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (precio.present) {
      map['precio'] = Variable<int>(precio.value);
    }
    if (disponible.present) {
      map['disponible'] = Variable<bool>(disponible.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductosCompanion(')
          ..write('id: $id, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('nombre: $nombre, ')
          ..write('precio: $precio, ')
          ..write('disponible: $disponible, ')
          ..write('orden: $orden, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }
}

class $InsumosTable extends Insumos with TableInfo<$InsumosTable, Insumo> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InsumosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TipoInsumo, String> tipo =
      GeneratedColumn<String>(
        'tipo',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TipoInsumo>($InsumosTable.$convertertipo);
  static const VerificationMeta _unidadMeta = const VerificationMeta('unidad');
  @override
  late final GeneratedColumn<String> unidad = GeneratedColumn<String>(
    'unidad',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stockMeta = const VerificationMeta('stock');
  @override
  late final GeneratedColumn<double> stock = GeneratedColumn<double>(
    'stock',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _minimoMeta = const VerificationMeta('minimo');
  @override
  late final GeneratedColumn<double> minimo = GeneratedColumn<double>(
    'minimo',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _costoMeta = const VerificationMeta('costo');
  @override
  late final GeneratedColumn<int> costo = GeneratedColumn<int>(
    'costo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombre,
    tipo,
    unidad,
    stock,
    minimo,
    costo,
    activo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'insumos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Insumo> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('unidad')) {
      context.handle(
        _unidadMeta,
        unidad.isAcceptableOrUnknown(data['unidad']!, _unidadMeta),
      );
    } else if (isInserting) {
      context.missing(_unidadMeta);
    }
    if (data.containsKey('stock')) {
      context.handle(
        _stockMeta,
        stock.isAcceptableOrUnknown(data['stock']!, _stockMeta),
      );
    }
    if (data.containsKey('minimo')) {
      context.handle(
        _minimoMeta,
        minimo.isAcceptableOrUnknown(data['minimo']!, _minimoMeta),
      );
    }
    if (data.containsKey('costo')) {
      context.handle(
        _costoMeta,
        costo.isAcceptableOrUnknown(data['costo']!, _costoMeta),
      );
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Insumo map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Insumo(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      tipo: $InsumosTable.$convertertipo.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tipo'],
        )!,
      ),
      unidad: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unidad'],
      )!,
      stock: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stock'],
      )!,
      minimo: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}minimo'],
      )!,
      costo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}costo'],
      )!,
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
    );
  }

  @override
  $InsumosTable createAlias(String alias) {
    return $InsumosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoInsumo, String, String> $convertertipo =
      const EnumNameConverter<TipoInsumo>(TipoInsumo.values);
}

class Insumo extends DataClass implements Insertable<Insumo> {
  final int id;
  final String nombre;
  final TipoInsumo tipo;

  /// `und` o `kg`.
  final String unidad;
  final double stock;
  final double minimo;

  /// Último costo por unidad, en pesos.
  final int costo;
  final bool activo;
  const Insumo({
    required this.id,
    required this.nombre,
    required this.tipo,
    required this.unidad,
    required this.stock,
    required this.minimo,
    required this.costo,
    required this.activo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    {
      map['tipo'] = Variable<String>($InsumosTable.$convertertipo.toSql(tipo));
    }
    map['unidad'] = Variable<String>(unidad);
    map['stock'] = Variable<double>(stock);
    map['minimo'] = Variable<double>(minimo);
    map['costo'] = Variable<int>(costo);
    map['activo'] = Variable<bool>(activo);
    return map;
  }

  InsumosCompanion toCompanion(bool nullToAbsent) {
    return InsumosCompanion(
      id: Value(id),
      nombre: Value(nombre),
      tipo: Value(tipo),
      unidad: Value(unidad),
      stock: Value(stock),
      minimo: Value(minimo),
      costo: Value(costo),
      activo: Value(activo),
    );
  }

  factory Insumo.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Insumo(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      tipo: $InsumosTable.$convertertipo.fromJson(
        serializer.fromJson<String>(json['tipo']),
      ),
      unidad: serializer.fromJson<String>(json['unidad']),
      stock: serializer.fromJson<double>(json['stock']),
      minimo: serializer.fromJson<double>(json['minimo']),
      costo: serializer.fromJson<int>(json['costo']),
      activo: serializer.fromJson<bool>(json['activo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'tipo': serializer.toJson<String>(
        $InsumosTable.$convertertipo.toJson(tipo),
      ),
      'unidad': serializer.toJson<String>(unidad),
      'stock': serializer.toJson<double>(stock),
      'minimo': serializer.toJson<double>(minimo),
      'costo': serializer.toJson<int>(costo),
      'activo': serializer.toJson<bool>(activo),
    };
  }

  Insumo copyWith({
    int? id,
    String? nombre,
    TipoInsumo? tipo,
    String? unidad,
    double? stock,
    double? minimo,
    int? costo,
    bool? activo,
  }) => Insumo(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    tipo: tipo ?? this.tipo,
    unidad: unidad ?? this.unidad,
    stock: stock ?? this.stock,
    minimo: minimo ?? this.minimo,
    costo: costo ?? this.costo,
    activo: activo ?? this.activo,
  );
  Insumo copyWithCompanion(InsumosCompanion data) {
    return Insumo(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      unidad: data.unidad.present ? data.unidad.value : this.unidad,
      stock: data.stock.present ? data.stock.value : this.stock,
      minimo: data.minimo.present ? data.minimo.value : this.minimo,
      costo: data.costo.present ? data.costo.value : this.costo,
      activo: data.activo.present ? data.activo.value : this.activo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Insumo(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('unidad: $unidad, ')
          ..write('stock: $stock, ')
          ..write('minimo: $minimo, ')
          ..write('costo: $costo, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nombre, tipo, unidad, stock, minimo, costo, activo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Insumo &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.tipo == this.tipo &&
          other.unidad == this.unidad &&
          other.stock == this.stock &&
          other.minimo == this.minimo &&
          other.costo == this.costo &&
          other.activo == this.activo);
}

class InsumosCompanion extends UpdateCompanion<Insumo> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<TipoInsumo> tipo;
  final Value<String> unidad;
  final Value<double> stock;
  final Value<double> minimo;
  final Value<int> costo;
  final Value<bool> activo;
  const InsumosCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.tipo = const Value.absent(),
    this.unidad = const Value.absent(),
    this.stock = const Value.absent(),
    this.minimo = const Value.absent(),
    this.costo = const Value.absent(),
    this.activo = const Value.absent(),
  });
  InsumosCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    required TipoInsumo tipo,
    required String unidad,
    this.stock = const Value.absent(),
    this.minimo = const Value.absent(),
    this.costo = const Value.absent(),
    this.activo = const Value.absent(),
  }) : nombre = Value(nombre),
       tipo = Value(tipo),
       unidad = Value(unidad);
  static Insertable<Insumo> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<String>? tipo,
    Expression<String>? unidad,
    Expression<double>? stock,
    Expression<double>? minimo,
    Expression<int>? costo,
    Expression<bool>? activo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (tipo != null) 'tipo': tipo,
      if (unidad != null) 'unidad': unidad,
      if (stock != null) 'stock': stock,
      if (minimo != null) 'minimo': minimo,
      if (costo != null) 'costo': costo,
      if (activo != null) 'activo': activo,
    });
  }

  InsumosCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<TipoInsumo>? tipo,
    Value<String>? unidad,
    Value<double>? stock,
    Value<double>? minimo,
    Value<int>? costo,
    Value<bool>? activo,
  }) {
    return InsumosCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      tipo: tipo ?? this.tipo,
      unidad: unidad ?? this.unidad,
      stock: stock ?? this.stock,
      minimo: minimo ?? this.minimo,
      costo: costo ?? this.costo,
      activo: activo ?? this.activo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(
        $InsumosTable.$convertertipo.toSql(tipo.value),
      );
    }
    if (unidad.present) {
      map['unidad'] = Variable<String>(unidad.value);
    }
    if (stock.present) {
      map['stock'] = Variable<double>(stock.value);
    }
    if (minimo.present) {
      map['minimo'] = Variable<double>(minimo.value);
    }
    if (costo.present) {
      map['costo'] = Variable<int>(costo.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InsumosCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('unidad: $unidad, ')
          ..write('stock: $stock, ')
          ..write('minimo: $minimo, ')
          ..write('costo: $costo, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }
}

class $RecetasTable extends Recetas with TableInfo<$RecetasTable, LineaReceta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecetasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _productoIdMeta = const VerificationMeta(
    'productoId',
  );
  @override
  late final GeneratedColumn<int> productoId = GeneratedColumn<int>(
    'producto_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES productos (id)',
    ),
  );
  static const VerificationMeta _insumoIdMeta = const VerificationMeta(
    'insumoId',
  );
  @override
  late final GeneratedColumn<int> insumoId = GeneratedColumn<int>(
    'insumo_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES insumos (id)',
    ),
  );
  static const VerificationMeta _cantidadMeta = const VerificationMeta(
    'cantidad',
  );
  @override
  late final GeneratedColumn<double> cantidad = GeneratedColumn<double>(
    'cantidad',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [productoId, insumoId, cantidad];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recetas';
  @override
  VerificationContext validateIntegrity(
    Insertable<LineaReceta> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('producto_id')) {
      context.handle(
        _productoIdMeta,
        productoId.isAcceptableOrUnknown(data['producto_id']!, _productoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productoIdMeta);
    }
    if (data.containsKey('insumo_id')) {
      context.handle(
        _insumoIdMeta,
        insumoId.isAcceptableOrUnknown(data['insumo_id']!, _insumoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_insumoIdMeta);
    }
    if (data.containsKey('cantidad')) {
      context.handle(
        _cantidadMeta,
        cantidad.isAcceptableOrUnknown(data['cantidad']!, _cantidadMeta),
      );
    } else if (isInserting) {
      context.missing(_cantidadMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {productoId, insumoId};
  @override
  LineaReceta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LineaReceta(
      productoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}producto_id'],
      )!,
      insumoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}insumo_id'],
      )!,
      cantidad: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cantidad'],
      )!,
    );
  }

  @override
  $RecetasTable createAlias(String alias) {
    return $RecetasTable(attachedDatabase, alias);
  }
}

class LineaReceta extends DataClass implements Insertable<LineaReceta> {
  final int productoId;
  final int insumoId;
  final double cantidad;
  const LineaReceta({
    required this.productoId,
    required this.insumoId,
    required this.cantidad,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['producto_id'] = Variable<int>(productoId);
    map['insumo_id'] = Variable<int>(insumoId);
    map['cantidad'] = Variable<double>(cantidad);
    return map;
  }

  RecetasCompanion toCompanion(bool nullToAbsent) {
    return RecetasCompanion(
      productoId: Value(productoId),
      insumoId: Value(insumoId),
      cantidad: Value(cantidad),
    );
  }

  factory LineaReceta.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LineaReceta(
      productoId: serializer.fromJson<int>(json['productoId']),
      insumoId: serializer.fromJson<int>(json['insumoId']),
      cantidad: serializer.fromJson<double>(json['cantidad']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'productoId': serializer.toJson<int>(productoId),
      'insumoId': serializer.toJson<int>(insumoId),
      'cantidad': serializer.toJson<double>(cantidad),
    };
  }

  LineaReceta copyWith({int? productoId, int? insumoId, double? cantidad}) =>
      LineaReceta(
        productoId: productoId ?? this.productoId,
        insumoId: insumoId ?? this.insumoId,
        cantidad: cantidad ?? this.cantidad,
      );
  LineaReceta copyWithCompanion(RecetasCompanion data) {
    return LineaReceta(
      productoId: data.productoId.present
          ? data.productoId.value
          : this.productoId,
      insumoId: data.insumoId.present ? data.insumoId.value : this.insumoId,
      cantidad: data.cantidad.present ? data.cantidad.value : this.cantidad,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LineaReceta(')
          ..write('productoId: $productoId, ')
          ..write('insumoId: $insumoId, ')
          ..write('cantidad: $cantidad')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(productoId, insumoId, cantidad);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LineaReceta &&
          other.productoId == this.productoId &&
          other.insumoId == this.insumoId &&
          other.cantidad == this.cantidad);
}

class RecetasCompanion extends UpdateCompanion<LineaReceta> {
  final Value<int> productoId;
  final Value<int> insumoId;
  final Value<double> cantidad;
  final Value<int> rowid;
  const RecetasCompanion({
    this.productoId = const Value.absent(),
    this.insumoId = const Value.absent(),
    this.cantidad = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecetasCompanion.insert({
    required int productoId,
    required int insumoId,
    required double cantidad,
    this.rowid = const Value.absent(),
  }) : productoId = Value(productoId),
       insumoId = Value(insumoId),
       cantidad = Value(cantidad);
  static Insertable<LineaReceta> custom({
    Expression<int>? productoId,
    Expression<int>? insumoId,
    Expression<double>? cantidad,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (productoId != null) 'producto_id': productoId,
      if (insumoId != null) 'insumo_id': insumoId,
      if (cantidad != null) 'cantidad': cantidad,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecetasCompanion copyWith({
    Value<int>? productoId,
    Value<int>? insumoId,
    Value<double>? cantidad,
    Value<int>? rowid,
  }) {
    return RecetasCompanion(
      productoId: productoId ?? this.productoId,
      insumoId: insumoId ?? this.insumoId,
      cantidad: cantidad ?? this.cantidad,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (productoId.present) {
      map['producto_id'] = Variable<int>(productoId.value);
    }
    if (insumoId.present) {
      map['insumo_id'] = Variable<int>(insumoId.value);
    }
    if (cantidad.present) {
      map['cantidad'] = Variable<double>(cantidad.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecetasCompanion(')
          ..write('productoId: $productoId, ')
          ..write('insumoId: $insumoId, ')
          ..write('cantidad: $cantidad, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EntradasTable extends Entradas with TableInfo<$EntradasTable, Entrada> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EntradasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _proveedorMeta = const VerificationMeta(
    'proveedor',
  );
  @override
  late final GeneratedColumn<String> proveedor = GeneratedColumn<String>(
    'proveedor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<int> total = GeneratedColumn<int>(
    'total',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fotoRutaMeta = const VerificationMeta(
    'fotoRuta',
  );
  @override
  late final GeneratedColumn<String> fotoRuta = GeneratedColumn<String>(
    'foto_ruta',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usuarioIdMeta = const VerificationMeta(
    'usuarioId',
  );
  @override
  late final GeneratedColumn<int> usuarioId = GeneratedColumn<int>(
    'usuario_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    proveedor,
    total,
    fotoRuta,
    fecha,
    usuarioId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'entradas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Entrada> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('proveedor')) {
      context.handle(
        _proveedorMeta,
        proveedor.isAcceptableOrUnknown(data['proveedor']!, _proveedorMeta),
      );
    } else if (isInserting) {
      context.missing(_proveedorMeta);
    }
    if (data.containsKey('total')) {
      context.handle(
        _totalMeta,
        total.isAcceptableOrUnknown(data['total']!, _totalMeta),
      );
    } else if (isInserting) {
      context.missing(_totalMeta);
    }
    if (data.containsKey('foto_ruta')) {
      context.handle(
        _fotoRutaMeta,
        fotoRuta.isAcceptableOrUnknown(data['foto_ruta']!, _fotoRutaMeta),
      );
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    if (data.containsKey('usuario_id')) {
      context.handle(
        _usuarioIdMeta,
        usuarioId.isAcceptableOrUnknown(data['usuario_id']!, _usuarioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_usuarioIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Entrada map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Entrada(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      proveedor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}proveedor'],
      )!,
      total: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total'],
      )!,
      fotoRuta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foto_ruta'],
      ),
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
      usuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}usuario_id'],
      )!,
    );
  }

  @override
  $EntradasTable createAlias(String alias) {
    return $EntradasTable(attachedDatabase, alias);
  }
}

class Entrada extends DataClass implements Insertable<Entrada> {
  final int id;
  final String proveedor;
  final int total;
  final String? fotoRuta;
  final DateTime fecha;
  final int usuarioId;
  const Entrada({
    required this.id,
    required this.proveedor,
    required this.total,
    this.fotoRuta,
    required this.fecha,
    required this.usuarioId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['proveedor'] = Variable<String>(proveedor);
    map['total'] = Variable<int>(total);
    if (!nullToAbsent || fotoRuta != null) {
      map['foto_ruta'] = Variable<String>(fotoRuta);
    }
    map['fecha'] = Variable<DateTime>(fecha);
    map['usuario_id'] = Variable<int>(usuarioId);
    return map;
  }

  EntradasCompanion toCompanion(bool nullToAbsent) {
    return EntradasCompanion(
      id: Value(id),
      proveedor: Value(proveedor),
      total: Value(total),
      fotoRuta: fotoRuta == null && nullToAbsent
          ? const Value.absent()
          : Value(fotoRuta),
      fecha: Value(fecha),
      usuarioId: Value(usuarioId),
    );
  }

  factory Entrada.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Entrada(
      id: serializer.fromJson<int>(json['id']),
      proveedor: serializer.fromJson<String>(json['proveedor']),
      total: serializer.fromJson<int>(json['total']),
      fotoRuta: serializer.fromJson<String?>(json['fotoRuta']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
      usuarioId: serializer.fromJson<int>(json['usuarioId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'proveedor': serializer.toJson<String>(proveedor),
      'total': serializer.toJson<int>(total),
      'fotoRuta': serializer.toJson<String?>(fotoRuta),
      'fecha': serializer.toJson<DateTime>(fecha),
      'usuarioId': serializer.toJson<int>(usuarioId),
    };
  }

  Entrada copyWith({
    int? id,
    String? proveedor,
    int? total,
    Value<String?> fotoRuta = const Value.absent(),
    DateTime? fecha,
    int? usuarioId,
  }) => Entrada(
    id: id ?? this.id,
    proveedor: proveedor ?? this.proveedor,
    total: total ?? this.total,
    fotoRuta: fotoRuta.present ? fotoRuta.value : this.fotoRuta,
    fecha: fecha ?? this.fecha,
    usuarioId: usuarioId ?? this.usuarioId,
  );
  Entrada copyWithCompanion(EntradasCompanion data) {
    return Entrada(
      id: data.id.present ? data.id.value : this.id,
      proveedor: data.proveedor.present ? data.proveedor.value : this.proveedor,
      total: data.total.present ? data.total.value : this.total,
      fotoRuta: data.fotoRuta.present ? data.fotoRuta.value : this.fotoRuta,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      usuarioId: data.usuarioId.present ? data.usuarioId.value : this.usuarioId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Entrada(')
          ..write('id: $id, ')
          ..write('proveedor: $proveedor, ')
          ..write('total: $total, ')
          ..write('fotoRuta: $fotoRuta, ')
          ..write('fecha: $fecha, ')
          ..write('usuarioId: $usuarioId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, proveedor, total, fotoRuta, fecha, usuarioId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Entrada &&
          other.id == this.id &&
          other.proveedor == this.proveedor &&
          other.total == this.total &&
          other.fotoRuta == this.fotoRuta &&
          other.fecha == this.fecha &&
          other.usuarioId == this.usuarioId);
}

class EntradasCompanion extends UpdateCompanion<Entrada> {
  final Value<int> id;
  final Value<String> proveedor;
  final Value<int> total;
  final Value<String?> fotoRuta;
  final Value<DateTime> fecha;
  final Value<int> usuarioId;
  const EntradasCompanion({
    this.id = const Value.absent(),
    this.proveedor = const Value.absent(),
    this.total = const Value.absent(),
    this.fotoRuta = const Value.absent(),
    this.fecha = const Value.absent(),
    this.usuarioId = const Value.absent(),
  });
  EntradasCompanion.insert({
    this.id = const Value.absent(),
    required String proveedor,
    required int total,
    this.fotoRuta = const Value.absent(),
    required DateTime fecha,
    required int usuarioId,
  }) : proveedor = Value(proveedor),
       total = Value(total),
       fecha = Value(fecha),
       usuarioId = Value(usuarioId);
  static Insertable<Entrada> custom({
    Expression<int>? id,
    Expression<String>? proveedor,
    Expression<int>? total,
    Expression<String>? fotoRuta,
    Expression<DateTime>? fecha,
    Expression<int>? usuarioId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (proveedor != null) 'proveedor': proveedor,
      if (total != null) 'total': total,
      if (fotoRuta != null) 'foto_ruta': fotoRuta,
      if (fecha != null) 'fecha': fecha,
      if (usuarioId != null) 'usuario_id': usuarioId,
    });
  }

  EntradasCompanion copyWith({
    Value<int>? id,
    Value<String>? proveedor,
    Value<int>? total,
    Value<String?>? fotoRuta,
    Value<DateTime>? fecha,
    Value<int>? usuarioId,
  }) {
    return EntradasCompanion(
      id: id ?? this.id,
      proveedor: proveedor ?? this.proveedor,
      total: total ?? this.total,
      fotoRuta: fotoRuta ?? this.fotoRuta,
      fecha: fecha ?? this.fecha,
      usuarioId: usuarioId ?? this.usuarioId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (proveedor.present) {
      map['proveedor'] = Variable<String>(proveedor.value);
    }
    if (total.present) {
      map['total'] = Variable<int>(total.value);
    }
    if (fotoRuta.present) {
      map['foto_ruta'] = Variable<String>(fotoRuta.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (usuarioId.present) {
      map['usuario_id'] = Variable<int>(usuarioId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EntradasCompanion(')
          ..write('id: $id, ')
          ..write('proveedor: $proveedor, ')
          ..write('total: $total, ')
          ..write('fotoRuta: $fotoRuta, ')
          ..write('fecha: $fecha, ')
          ..write('usuarioId: $usuarioId')
          ..write(')'))
        .toString();
  }
}

class $TurnosTable extends Turnos with TableInfo<$TurnosTable, Turno> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TurnosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _numeroMeta = const VerificationMeta('numero');
  @override
  late final GeneratedColumn<int> numero = GeneratedColumn<int>(
    'numero',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aperturaMeta = const VerificationMeta(
    'apertura',
  );
  @override
  late final GeneratedColumn<DateTime> apertura = GeneratedColumn<DateTime>(
    'apertura',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cierreMeta = const VerificationMeta('cierre');
  @override
  late final GeneratedColumn<DateTime> cierre = GeneratedColumn<DateTime>(
    'cierre',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _baseMeta = const VerificationMeta('base');
  @override
  late final GeneratedColumn<int> base = GeneratedColumn<int>(
    'base',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contadoMeta = const VerificationMeta(
    'contado',
  );
  @override
  late final GeneratedColumn<int> contado = GeneratedColumn<int>(
    'contado',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _conteoMeta = const VerificationMeta('conteo');
  @override
  late final GeneratedColumn<String> conteo = GeneratedColumn<String>(
    'conteo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _monedasMeta = const VerificationMeta(
    'monedas',
  );
  @override
  late final GeneratedColumn<int> monedas = GeneratedColumn<int>(
    'monedas',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notaMeta = const VerificationMeta('nota');
  @override
  late final GeneratedColumn<String> nota = GeneratedColumn<String>(
    'nota',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _respaldoMeta = const VerificationMeta(
    'respaldo',
  );
  @override
  late final GeneratedColumn<String> respaldo = GeneratedColumn<String>(
    'respaldo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cerradoPorMeta = const VerificationMeta(
    'cerradoPor',
  );
  @override
  late final GeneratedColumn<int> cerradoPor = GeneratedColumn<int>(
    'cerrado_por',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    numero,
    apertura,
    cierre,
    base,
    contado,
    conteo,
    monedas,
    nota,
    respaldo,
    cerradoPor,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'turnos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Turno> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('numero')) {
      context.handle(
        _numeroMeta,
        numero.isAcceptableOrUnknown(data['numero']!, _numeroMeta),
      );
    } else if (isInserting) {
      context.missing(_numeroMeta);
    }
    if (data.containsKey('apertura')) {
      context.handle(
        _aperturaMeta,
        apertura.isAcceptableOrUnknown(data['apertura']!, _aperturaMeta),
      );
    } else if (isInserting) {
      context.missing(_aperturaMeta);
    }
    if (data.containsKey('cierre')) {
      context.handle(
        _cierreMeta,
        cierre.isAcceptableOrUnknown(data['cierre']!, _cierreMeta),
      );
    }
    if (data.containsKey('base')) {
      context.handle(
        _baseMeta,
        base.isAcceptableOrUnknown(data['base']!, _baseMeta),
      );
    }
    if (data.containsKey('contado')) {
      context.handle(
        _contadoMeta,
        contado.isAcceptableOrUnknown(data['contado']!, _contadoMeta),
      );
    }
    if (data.containsKey('conteo')) {
      context.handle(
        _conteoMeta,
        conteo.isAcceptableOrUnknown(data['conteo']!, _conteoMeta),
      );
    }
    if (data.containsKey('monedas')) {
      context.handle(
        _monedasMeta,
        monedas.isAcceptableOrUnknown(data['monedas']!, _monedasMeta),
      );
    }
    if (data.containsKey('nota')) {
      context.handle(
        _notaMeta,
        nota.isAcceptableOrUnknown(data['nota']!, _notaMeta),
      );
    }
    if (data.containsKey('respaldo')) {
      context.handle(
        _respaldoMeta,
        respaldo.isAcceptableOrUnknown(data['respaldo']!, _respaldoMeta),
      );
    }
    if (data.containsKey('cerrado_por')) {
      context.handle(
        _cerradoPorMeta,
        cerradoPor.isAcceptableOrUnknown(data['cerrado_por']!, _cerradoPorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Turno map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Turno(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      numero: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}numero'],
      )!,
      apertura: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}apertura'],
      )!,
      cierre: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}cierre'],
      ),
      base: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base'],
      ),
      contado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}contado'],
      ),
      conteo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}conteo'],
      ),
      monedas: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monedas'],
      ),
      nota: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nota'],
      ),
      respaldo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}respaldo'],
      ),
      cerradoPor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cerrado_por'],
      ),
    );
  }

  @override
  $TurnosTable createAlias(String alias) {
    return $TurnosTable(attachedDatabase, alias);
  }
}

class Turno extends DataClass implements Insertable<Turno> {
  final int id;

  /// N.º de cierre, correlativo.
  final int numero;
  final DateTime apertura;
  final DateTime? cierre;

  /// Base de caja: se registra una sola vez por turno.
  final int? base;
  final int? contado;

  /// Conteo de billetes como JSON `{"100000": 5, ...}` y lo de monedas.
  final String? conteo;
  final int? monedas;
  final String? nota;

  /// `ok 12:04 a.m.` o el motivo del fallo del respaldo del cierre.
  final String? respaldo;
  final int? cerradoPor;
  const Turno({
    required this.id,
    required this.numero,
    required this.apertura,
    this.cierre,
    this.base,
    this.contado,
    this.conteo,
    this.monedas,
    this.nota,
    this.respaldo,
    this.cerradoPor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['numero'] = Variable<int>(numero);
    map['apertura'] = Variable<DateTime>(apertura);
    if (!nullToAbsent || cierre != null) {
      map['cierre'] = Variable<DateTime>(cierre);
    }
    if (!nullToAbsent || base != null) {
      map['base'] = Variable<int>(base);
    }
    if (!nullToAbsent || contado != null) {
      map['contado'] = Variable<int>(contado);
    }
    if (!nullToAbsent || conteo != null) {
      map['conteo'] = Variable<String>(conteo);
    }
    if (!nullToAbsent || monedas != null) {
      map['monedas'] = Variable<int>(monedas);
    }
    if (!nullToAbsent || nota != null) {
      map['nota'] = Variable<String>(nota);
    }
    if (!nullToAbsent || respaldo != null) {
      map['respaldo'] = Variable<String>(respaldo);
    }
    if (!nullToAbsent || cerradoPor != null) {
      map['cerrado_por'] = Variable<int>(cerradoPor);
    }
    return map;
  }

  TurnosCompanion toCompanion(bool nullToAbsent) {
    return TurnosCompanion(
      id: Value(id),
      numero: Value(numero),
      apertura: Value(apertura),
      cierre: cierre == null && nullToAbsent
          ? const Value.absent()
          : Value(cierre),
      base: base == null && nullToAbsent ? const Value.absent() : Value(base),
      contado: contado == null && nullToAbsent
          ? const Value.absent()
          : Value(contado),
      conteo: conteo == null && nullToAbsent
          ? const Value.absent()
          : Value(conteo),
      monedas: monedas == null && nullToAbsent
          ? const Value.absent()
          : Value(monedas),
      nota: nota == null && nullToAbsent ? const Value.absent() : Value(nota),
      respaldo: respaldo == null && nullToAbsent
          ? const Value.absent()
          : Value(respaldo),
      cerradoPor: cerradoPor == null && nullToAbsent
          ? const Value.absent()
          : Value(cerradoPor),
    );
  }

  factory Turno.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Turno(
      id: serializer.fromJson<int>(json['id']),
      numero: serializer.fromJson<int>(json['numero']),
      apertura: serializer.fromJson<DateTime>(json['apertura']),
      cierre: serializer.fromJson<DateTime?>(json['cierre']),
      base: serializer.fromJson<int?>(json['base']),
      contado: serializer.fromJson<int?>(json['contado']),
      conteo: serializer.fromJson<String?>(json['conteo']),
      monedas: serializer.fromJson<int?>(json['monedas']),
      nota: serializer.fromJson<String?>(json['nota']),
      respaldo: serializer.fromJson<String?>(json['respaldo']),
      cerradoPor: serializer.fromJson<int?>(json['cerradoPor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'numero': serializer.toJson<int>(numero),
      'apertura': serializer.toJson<DateTime>(apertura),
      'cierre': serializer.toJson<DateTime?>(cierre),
      'base': serializer.toJson<int?>(base),
      'contado': serializer.toJson<int?>(contado),
      'conteo': serializer.toJson<String?>(conteo),
      'monedas': serializer.toJson<int?>(monedas),
      'nota': serializer.toJson<String?>(nota),
      'respaldo': serializer.toJson<String?>(respaldo),
      'cerradoPor': serializer.toJson<int?>(cerradoPor),
    };
  }

  Turno copyWith({
    int? id,
    int? numero,
    DateTime? apertura,
    Value<DateTime?> cierre = const Value.absent(),
    Value<int?> base = const Value.absent(),
    Value<int?> contado = const Value.absent(),
    Value<String?> conteo = const Value.absent(),
    Value<int?> monedas = const Value.absent(),
    Value<String?> nota = const Value.absent(),
    Value<String?> respaldo = const Value.absent(),
    Value<int?> cerradoPor = const Value.absent(),
  }) => Turno(
    id: id ?? this.id,
    numero: numero ?? this.numero,
    apertura: apertura ?? this.apertura,
    cierre: cierre.present ? cierre.value : this.cierre,
    base: base.present ? base.value : this.base,
    contado: contado.present ? contado.value : this.contado,
    conteo: conteo.present ? conteo.value : this.conteo,
    monedas: monedas.present ? monedas.value : this.monedas,
    nota: nota.present ? nota.value : this.nota,
    respaldo: respaldo.present ? respaldo.value : this.respaldo,
    cerradoPor: cerradoPor.present ? cerradoPor.value : this.cerradoPor,
  );
  Turno copyWithCompanion(TurnosCompanion data) {
    return Turno(
      id: data.id.present ? data.id.value : this.id,
      numero: data.numero.present ? data.numero.value : this.numero,
      apertura: data.apertura.present ? data.apertura.value : this.apertura,
      cierre: data.cierre.present ? data.cierre.value : this.cierre,
      base: data.base.present ? data.base.value : this.base,
      contado: data.contado.present ? data.contado.value : this.contado,
      conteo: data.conteo.present ? data.conteo.value : this.conteo,
      monedas: data.monedas.present ? data.monedas.value : this.monedas,
      nota: data.nota.present ? data.nota.value : this.nota,
      respaldo: data.respaldo.present ? data.respaldo.value : this.respaldo,
      cerradoPor: data.cerradoPor.present
          ? data.cerradoPor.value
          : this.cerradoPor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Turno(')
          ..write('id: $id, ')
          ..write('numero: $numero, ')
          ..write('apertura: $apertura, ')
          ..write('cierre: $cierre, ')
          ..write('base: $base, ')
          ..write('contado: $contado, ')
          ..write('conteo: $conteo, ')
          ..write('monedas: $monedas, ')
          ..write('nota: $nota, ')
          ..write('respaldo: $respaldo, ')
          ..write('cerradoPor: $cerradoPor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    numero,
    apertura,
    cierre,
    base,
    contado,
    conteo,
    monedas,
    nota,
    respaldo,
    cerradoPor,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Turno &&
          other.id == this.id &&
          other.numero == this.numero &&
          other.apertura == this.apertura &&
          other.cierre == this.cierre &&
          other.base == this.base &&
          other.contado == this.contado &&
          other.conteo == this.conteo &&
          other.monedas == this.monedas &&
          other.nota == this.nota &&
          other.respaldo == this.respaldo &&
          other.cerradoPor == this.cerradoPor);
}

class TurnosCompanion extends UpdateCompanion<Turno> {
  final Value<int> id;
  final Value<int> numero;
  final Value<DateTime> apertura;
  final Value<DateTime?> cierre;
  final Value<int?> base;
  final Value<int?> contado;
  final Value<String?> conteo;
  final Value<int?> monedas;
  final Value<String?> nota;
  final Value<String?> respaldo;
  final Value<int?> cerradoPor;
  const TurnosCompanion({
    this.id = const Value.absent(),
    this.numero = const Value.absent(),
    this.apertura = const Value.absent(),
    this.cierre = const Value.absent(),
    this.base = const Value.absent(),
    this.contado = const Value.absent(),
    this.conteo = const Value.absent(),
    this.monedas = const Value.absent(),
    this.nota = const Value.absent(),
    this.respaldo = const Value.absent(),
    this.cerradoPor = const Value.absent(),
  });
  TurnosCompanion.insert({
    this.id = const Value.absent(),
    required int numero,
    required DateTime apertura,
    this.cierre = const Value.absent(),
    this.base = const Value.absent(),
    this.contado = const Value.absent(),
    this.conteo = const Value.absent(),
    this.monedas = const Value.absent(),
    this.nota = const Value.absent(),
    this.respaldo = const Value.absent(),
    this.cerradoPor = const Value.absent(),
  }) : numero = Value(numero),
       apertura = Value(apertura);
  static Insertable<Turno> custom({
    Expression<int>? id,
    Expression<int>? numero,
    Expression<DateTime>? apertura,
    Expression<DateTime>? cierre,
    Expression<int>? base,
    Expression<int>? contado,
    Expression<String>? conteo,
    Expression<int>? monedas,
    Expression<String>? nota,
    Expression<String>? respaldo,
    Expression<int>? cerradoPor,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (numero != null) 'numero': numero,
      if (apertura != null) 'apertura': apertura,
      if (cierre != null) 'cierre': cierre,
      if (base != null) 'base': base,
      if (contado != null) 'contado': contado,
      if (conteo != null) 'conteo': conteo,
      if (monedas != null) 'monedas': monedas,
      if (nota != null) 'nota': nota,
      if (respaldo != null) 'respaldo': respaldo,
      if (cerradoPor != null) 'cerrado_por': cerradoPor,
    });
  }

  TurnosCompanion copyWith({
    Value<int>? id,
    Value<int>? numero,
    Value<DateTime>? apertura,
    Value<DateTime?>? cierre,
    Value<int?>? base,
    Value<int?>? contado,
    Value<String?>? conteo,
    Value<int?>? monedas,
    Value<String?>? nota,
    Value<String?>? respaldo,
    Value<int?>? cerradoPor,
  }) {
    return TurnosCompanion(
      id: id ?? this.id,
      numero: numero ?? this.numero,
      apertura: apertura ?? this.apertura,
      cierre: cierre ?? this.cierre,
      base: base ?? this.base,
      contado: contado ?? this.contado,
      conteo: conteo ?? this.conteo,
      monedas: monedas ?? this.monedas,
      nota: nota ?? this.nota,
      respaldo: respaldo ?? this.respaldo,
      cerradoPor: cerradoPor ?? this.cerradoPor,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (numero.present) {
      map['numero'] = Variable<int>(numero.value);
    }
    if (apertura.present) {
      map['apertura'] = Variable<DateTime>(apertura.value);
    }
    if (cierre.present) {
      map['cierre'] = Variable<DateTime>(cierre.value);
    }
    if (base.present) {
      map['base'] = Variable<int>(base.value);
    }
    if (contado.present) {
      map['contado'] = Variable<int>(contado.value);
    }
    if (conteo.present) {
      map['conteo'] = Variable<String>(conteo.value);
    }
    if (monedas.present) {
      map['monedas'] = Variable<int>(monedas.value);
    }
    if (nota.present) {
      map['nota'] = Variable<String>(nota.value);
    }
    if (respaldo.present) {
      map['respaldo'] = Variable<String>(respaldo.value);
    }
    if (cerradoPor.present) {
      map['cerrado_por'] = Variable<int>(cerradoPor.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TurnosCompanion(')
          ..write('id: $id, ')
          ..write('numero: $numero, ')
          ..write('apertura: $apertura, ')
          ..write('cierre: $cierre, ')
          ..write('base: $base, ')
          ..write('contado: $contado, ')
          ..write('conteo: $conteo, ')
          ..write('monedas: $monedas, ')
          ..write('nota: $nota, ')
          ..write('respaldo: $respaldo, ')
          ..write('cerradoPor: $cerradoPor')
          ..write(')'))
        .toString();
  }
}

class $OrdenesTable extends Ordenes with TableInfo<$OrdenesTable, OrdenFila> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrdenesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _numeroMeta = const VerificationMeta('numero');
  @override
  late final GeneratedColumn<int> numero = GeneratedColumn<int>(
    'numero',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _turnoIdMeta = const VerificationMeta(
    'turnoId',
  );
  @override
  late final GeneratedColumn<int> turnoId = GeneratedColumn<int>(
    'turno_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES turnos (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<TipoOrden, String> tipo =
      GeneratedColumn<String>(
        'tipo',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TipoOrden>($OrdenesTable.$convertertipo);
  static const VerificationMeta _mesaMeta = const VerificationMeta('mesa');
  @override
  late final GeneratedColumn<int> mesa = GeneratedColumn<int>(
    'mesa',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clienteMeta = const VerificationMeta(
    'cliente',
  );
  @override
  late final GeneratedColumn<String> cliente = GeneratedColumn<String>(
    'cliente',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _telefonoMeta = const VerificationMeta(
    'telefono',
  );
  @override
  late final GeneratedColumn<String> telefono = GeneratedColumn<String>(
    'telefono',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _direccionMeta = const VerificationMeta(
    'direccion',
  );
  @override
  late final GeneratedColumn<String> direccion = GeneratedColumn<String>(
    'direccion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _valorDomicilioMeta = const VerificationMeta(
    'valorDomicilio',
  );
  @override
  late final GeneratedColumn<int> valorDomicilio = GeneratedColumn<int>(
    'valor_domicilio',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _propinaMeta = const VerificationMeta(
    'propina',
  );
  @override
  late final GeneratedColumn<int> propina = GeneratedColumn<int>(
    'propina',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _personasMeta = const VerificationMeta(
    'personas',
  );
  @override
  late final GeneratedColumn<int> personas = GeneratedColumn<int>(
    'personas',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _meseroIdMeta = const VerificationMeta(
    'meseroId',
  );
  @override
  late final GeneratedColumn<int> meseroId = GeneratedColumn<int>(
    'mesero_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<EstadoOrden, String> estado =
      GeneratedColumn<String>(
        'estado',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('abierta'),
      ).withConverter<EstadoOrden>($OrdenesTable.$converterestado);
  static const VerificationMeta _porCobrarMeta = const VerificationMeta(
    'porCobrar',
  );
  @override
  late final GeneratedColumn<bool> porCobrar = GeneratedColumn<bool>(
    'por_cobrar',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("por_cobrar" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _creadaMeta = const VerificationMeta('creada');
  @override
  late final GeneratedColumn<DateTime> creada = GeneratedColumn<DateTime>(
    'creada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cerradaMeta = const VerificationMeta(
    'cerrada',
  );
  @override
  late final GeneratedColumn<DateTime> cerrada = GeneratedColumn<DateTime>(
    'cerrada',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    numero,
    turnoId,
    tipo,
    mesa,
    cliente,
    telefono,
    direccion,
    valorDomicilio,
    propina,
    personas,
    meseroId,
    estado,
    porCobrar,
    creada,
    cerrada,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ordenes';
  @override
  VerificationContext validateIntegrity(
    Insertable<OrdenFila> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('numero')) {
      context.handle(
        _numeroMeta,
        numero.isAcceptableOrUnknown(data['numero']!, _numeroMeta),
      );
    } else if (isInserting) {
      context.missing(_numeroMeta);
    }
    if (data.containsKey('turno_id')) {
      context.handle(
        _turnoIdMeta,
        turnoId.isAcceptableOrUnknown(data['turno_id']!, _turnoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_turnoIdMeta);
    }
    if (data.containsKey('mesa')) {
      context.handle(
        _mesaMeta,
        mesa.isAcceptableOrUnknown(data['mesa']!, _mesaMeta),
      );
    }
    if (data.containsKey('cliente')) {
      context.handle(
        _clienteMeta,
        cliente.isAcceptableOrUnknown(data['cliente']!, _clienteMeta),
      );
    }
    if (data.containsKey('telefono')) {
      context.handle(
        _telefonoMeta,
        telefono.isAcceptableOrUnknown(data['telefono']!, _telefonoMeta),
      );
    }
    if (data.containsKey('direccion')) {
      context.handle(
        _direccionMeta,
        direccion.isAcceptableOrUnknown(data['direccion']!, _direccionMeta),
      );
    }
    if (data.containsKey('valor_domicilio')) {
      context.handle(
        _valorDomicilioMeta,
        valorDomicilio.isAcceptableOrUnknown(
          data['valor_domicilio']!,
          _valorDomicilioMeta,
        ),
      );
    }
    if (data.containsKey('propina')) {
      context.handle(
        _propinaMeta,
        propina.isAcceptableOrUnknown(data['propina']!, _propinaMeta),
      );
    }
    if (data.containsKey('personas')) {
      context.handle(
        _personasMeta,
        personas.isAcceptableOrUnknown(data['personas']!, _personasMeta),
      );
    }
    if (data.containsKey('mesero_id')) {
      context.handle(
        _meseroIdMeta,
        meseroId.isAcceptableOrUnknown(data['mesero_id']!, _meseroIdMeta),
      );
    } else if (isInserting) {
      context.missing(_meseroIdMeta);
    }
    if (data.containsKey('por_cobrar')) {
      context.handle(
        _porCobrarMeta,
        porCobrar.isAcceptableOrUnknown(data['por_cobrar']!, _porCobrarMeta),
      );
    }
    if (data.containsKey('creada')) {
      context.handle(
        _creadaMeta,
        creada.isAcceptableOrUnknown(data['creada']!, _creadaMeta),
      );
    } else if (isInserting) {
      context.missing(_creadaMeta);
    }
    if (data.containsKey('cerrada')) {
      context.handle(
        _cerradaMeta,
        cerrada.isAcceptableOrUnknown(data['cerrada']!, _cerradaMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OrdenFila map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OrdenFila(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      numero: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}numero'],
      )!,
      turnoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}turno_id'],
      )!,
      tipo: $OrdenesTable.$convertertipo.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tipo'],
        )!,
      ),
      mesa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mesa'],
      ),
      cliente: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cliente'],
      ),
      telefono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telefono'],
      ),
      direccion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}direccion'],
      ),
      valorDomicilio: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}valor_domicilio'],
      )!,
      propina: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}propina'],
      )!,
      personas: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}personas'],
      ),
      meseroId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mesero_id'],
      )!,
      estado: $OrdenesTable.$converterestado.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}estado'],
        )!,
      ),
      porCobrar: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}por_cobrar'],
      )!,
      creada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creada'],
      )!,
      cerrada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}cerrada'],
      ),
    );
  }

  @override
  $OrdenesTable createAlias(String alias) {
    return $OrdenesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoOrden, String, String> $convertertipo =
      const EnumNameConverter<TipoOrden>(TipoOrden.values);
  static JsonTypeConverter2<EstadoOrden, String, String> $converterestado =
      const EnumNameConverter<EstadoOrden>(EstadoOrden.values);
}

class OrdenFila extends DataClass implements Insertable<OrdenFila> {
  final int id;

  /// Consecutivo visible: `#0142`.
  final int numero;
  final int turnoId;
  final TipoOrden tipo;
  final int? mesa;
  final String? cliente;
  final String? telefono;
  final String? direccion;
  final int valorDomicilio;
  final int propina;
  final int? personas;
  final int meseroId;
  final EstadoOrden estado;

  /// El cliente pidió la cuenta: la mesa sale «Por cobrar».
  final bool porCobrar;
  final DateTime creada;
  final DateTime? cerrada;
  const OrdenFila({
    required this.id,
    required this.numero,
    required this.turnoId,
    required this.tipo,
    this.mesa,
    this.cliente,
    this.telefono,
    this.direccion,
    required this.valorDomicilio,
    required this.propina,
    this.personas,
    required this.meseroId,
    required this.estado,
    required this.porCobrar,
    required this.creada,
    this.cerrada,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['numero'] = Variable<int>(numero);
    map['turno_id'] = Variable<int>(turnoId);
    {
      map['tipo'] = Variable<String>($OrdenesTable.$convertertipo.toSql(tipo));
    }
    if (!nullToAbsent || mesa != null) {
      map['mesa'] = Variable<int>(mesa);
    }
    if (!nullToAbsent || cliente != null) {
      map['cliente'] = Variable<String>(cliente);
    }
    if (!nullToAbsent || telefono != null) {
      map['telefono'] = Variable<String>(telefono);
    }
    if (!nullToAbsent || direccion != null) {
      map['direccion'] = Variable<String>(direccion);
    }
    map['valor_domicilio'] = Variable<int>(valorDomicilio);
    map['propina'] = Variable<int>(propina);
    if (!nullToAbsent || personas != null) {
      map['personas'] = Variable<int>(personas);
    }
    map['mesero_id'] = Variable<int>(meseroId);
    {
      map['estado'] = Variable<String>(
        $OrdenesTable.$converterestado.toSql(estado),
      );
    }
    map['por_cobrar'] = Variable<bool>(porCobrar);
    map['creada'] = Variable<DateTime>(creada);
    if (!nullToAbsent || cerrada != null) {
      map['cerrada'] = Variable<DateTime>(cerrada);
    }
    return map;
  }

  OrdenesCompanion toCompanion(bool nullToAbsent) {
    return OrdenesCompanion(
      id: Value(id),
      numero: Value(numero),
      turnoId: Value(turnoId),
      tipo: Value(tipo),
      mesa: mesa == null && nullToAbsent ? const Value.absent() : Value(mesa),
      cliente: cliente == null && nullToAbsent
          ? const Value.absent()
          : Value(cliente),
      telefono: telefono == null && nullToAbsent
          ? const Value.absent()
          : Value(telefono),
      direccion: direccion == null && nullToAbsent
          ? const Value.absent()
          : Value(direccion),
      valorDomicilio: Value(valorDomicilio),
      propina: Value(propina),
      personas: personas == null && nullToAbsent
          ? const Value.absent()
          : Value(personas),
      meseroId: Value(meseroId),
      estado: Value(estado),
      porCobrar: Value(porCobrar),
      creada: Value(creada),
      cerrada: cerrada == null && nullToAbsent
          ? const Value.absent()
          : Value(cerrada),
    );
  }

  factory OrdenFila.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OrdenFila(
      id: serializer.fromJson<int>(json['id']),
      numero: serializer.fromJson<int>(json['numero']),
      turnoId: serializer.fromJson<int>(json['turnoId']),
      tipo: $OrdenesTable.$convertertipo.fromJson(
        serializer.fromJson<String>(json['tipo']),
      ),
      mesa: serializer.fromJson<int?>(json['mesa']),
      cliente: serializer.fromJson<String?>(json['cliente']),
      telefono: serializer.fromJson<String?>(json['telefono']),
      direccion: serializer.fromJson<String?>(json['direccion']),
      valorDomicilio: serializer.fromJson<int>(json['valorDomicilio']),
      propina: serializer.fromJson<int>(json['propina']),
      personas: serializer.fromJson<int?>(json['personas']),
      meseroId: serializer.fromJson<int>(json['meseroId']),
      estado: $OrdenesTable.$converterestado.fromJson(
        serializer.fromJson<String>(json['estado']),
      ),
      porCobrar: serializer.fromJson<bool>(json['porCobrar']),
      creada: serializer.fromJson<DateTime>(json['creada']),
      cerrada: serializer.fromJson<DateTime?>(json['cerrada']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'numero': serializer.toJson<int>(numero),
      'turnoId': serializer.toJson<int>(turnoId),
      'tipo': serializer.toJson<String>(
        $OrdenesTable.$convertertipo.toJson(tipo),
      ),
      'mesa': serializer.toJson<int?>(mesa),
      'cliente': serializer.toJson<String?>(cliente),
      'telefono': serializer.toJson<String?>(telefono),
      'direccion': serializer.toJson<String?>(direccion),
      'valorDomicilio': serializer.toJson<int>(valorDomicilio),
      'propina': serializer.toJson<int>(propina),
      'personas': serializer.toJson<int?>(personas),
      'meseroId': serializer.toJson<int>(meseroId),
      'estado': serializer.toJson<String>(
        $OrdenesTable.$converterestado.toJson(estado),
      ),
      'porCobrar': serializer.toJson<bool>(porCobrar),
      'creada': serializer.toJson<DateTime>(creada),
      'cerrada': serializer.toJson<DateTime?>(cerrada),
    };
  }

  OrdenFila copyWith({
    int? id,
    int? numero,
    int? turnoId,
    TipoOrden? tipo,
    Value<int?> mesa = const Value.absent(),
    Value<String?> cliente = const Value.absent(),
    Value<String?> telefono = const Value.absent(),
    Value<String?> direccion = const Value.absent(),
    int? valorDomicilio,
    int? propina,
    Value<int?> personas = const Value.absent(),
    int? meseroId,
    EstadoOrden? estado,
    bool? porCobrar,
    DateTime? creada,
    Value<DateTime?> cerrada = const Value.absent(),
  }) => OrdenFila(
    id: id ?? this.id,
    numero: numero ?? this.numero,
    turnoId: turnoId ?? this.turnoId,
    tipo: tipo ?? this.tipo,
    mesa: mesa.present ? mesa.value : this.mesa,
    cliente: cliente.present ? cliente.value : this.cliente,
    telefono: telefono.present ? telefono.value : this.telefono,
    direccion: direccion.present ? direccion.value : this.direccion,
    valorDomicilio: valorDomicilio ?? this.valorDomicilio,
    propina: propina ?? this.propina,
    personas: personas.present ? personas.value : this.personas,
    meseroId: meseroId ?? this.meseroId,
    estado: estado ?? this.estado,
    porCobrar: porCobrar ?? this.porCobrar,
    creada: creada ?? this.creada,
    cerrada: cerrada.present ? cerrada.value : this.cerrada,
  );
  OrdenFila copyWithCompanion(OrdenesCompanion data) {
    return OrdenFila(
      id: data.id.present ? data.id.value : this.id,
      numero: data.numero.present ? data.numero.value : this.numero,
      turnoId: data.turnoId.present ? data.turnoId.value : this.turnoId,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      mesa: data.mesa.present ? data.mesa.value : this.mesa,
      cliente: data.cliente.present ? data.cliente.value : this.cliente,
      telefono: data.telefono.present ? data.telefono.value : this.telefono,
      direccion: data.direccion.present ? data.direccion.value : this.direccion,
      valorDomicilio: data.valorDomicilio.present
          ? data.valorDomicilio.value
          : this.valorDomicilio,
      propina: data.propina.present ? data.propina.value : this.propina,
      personas: data.personas.present ? data.personas.value : this.personas,
      meseroId: data.meseroId.present ? data.meseroId.value : this.meseroId,
      estado: data.estado.present ? data.estado.value : this.estado,
      porCobrar: data.porCobrar.present ? data.porCobrar.value : this.porCobrar,
      creada: data.creada.present ? data.creada.value : this.creada,
      cerrada: data.cerrada.present ? data.cerrada.value : this.cerrada,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OrdenFila(')
          ..write('id: $id, ')
          ..write('numero: $numero, ')
          ..write('turnoId: $turnoId, ')
          ..write('tipo: $tipo, ')
          ..write('mesa: $mesa, ')
          ..write('cliente: $cliente, ')
          ..write('telefono: $telefono, ')
          ..write('direccion: $direccion, ')
          ..write('valorDomicilio: $valorDomicilio, ')
          ..write('propina: $propina, ')
          ..write('personas: $personas, ')
          ..write('meseroId: $meseroId, ')
          ..write('estado: $estado, ')
          ..write('porCobrar: $porCobrar, ')
          ..write('creada: $creada, ')
          ..write('cerrada: $cerrada')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    numero,
    turnoId,
    tipo,
    mesa,
    cliente,
    telefono,
    direccion,
    valorDomicilio,
    propina,
    personas,
    meseroId,
    estado,
    porCobrar,
    creada,
    cerrada,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrdenFila &&
          other.id == this.id &&
          other.numero == this.numero &&
          other.turnoId == this.turnoId &&
          other.tipo == this.tipo &&
          other.mesa == this.mesa &&
          other.cliente == this.cliente &&
          other.telefono == this.telefono &&
          other.direccion == this.direccion &&
          other.valorDomicilio == this.valorDomicilio &&
          other.propina == this.propina &&
          other.personas == this.personas &&
          other.meseroId == this.meseroId &&
          other.estado == this.estado &&
          other.porCobrar == this.porCobrar &&
          other.creada == this.creada &&
          other.cerrada == this.cerrada);
}

class OrdenesCompanion extends UpdateCompanion<OrdenFila> {
  final Value<int> id;
  final Value<int> numero;
  final Value<int> turnoId;
  final Value<TipoOrden> tipo;
  final Value<int?> mesa;
  final Value<String?> cliente;
  final Value<String?> telefono;
  final Value<String?> direccion;
  final Value<int> valorDomicilio;
  final Value<int> propina;
  final Value<int?> personas;
  final Value<int> meseroId;
  final Value<EstadoOrden> estado;
  final Value<bool> porCobrar;
  final Value<DateTime> creada;
  final Value<DateTime?> cerrada;
  const OrdenesCompanion({
    this.id = const Value.absent(),
    this.numero = const Value.absent(),
    this.turnoId = const Value.absent(),
    this.tipo = const Value.absent(),
    this.mesa = const Value.absent(),
    this.cliente = const Value.absent(),
    this.telefono = const Value.absent(),
    this.direccion = const Value.absent(),
    this.valorDomicilio = const Value.absent(),
    this.propina = const Value.absent(),
    this.personas = const Value.absent(),
    this.meseroId = const Value.absent(),
    this.estado = const Value.absent(),
    this.porCobrar = const Value.absent(),
    this.creada = const Value.absent(),
    this.cerrada = const Value.absent(),
  });
  OrdenesCompanion.insert({
    this.id = const Value.absent(),
    required int numero,
    required int turnoId,
    required TipoOrden tipo,
    this.mesa = const Value.absent(),
    this.cliente = const Value.absent(),
    this.telefono = const Value.absent(),
    this.direccion = const Value.absent(),
    this.valorDomicilio = const Value.absent(),
    this.propina = const Value.absent(),
    this.personas = const Value.absent(),
    required int meseroId,
    this.estado = const Value.absent(),
    this.porCobrar = const Value.absent(),
    required DateTime creada,
    this.cerrada = const Value.absent(),
  }) : numero = Value(numero),
       turnoId = Value(turnoId),
       tipo = Value(tipo),
       meseroId = Value(meseroId),
       creada = Value(creada);
  static Insertable<OrdenFila> custom({
    Expression<int>? id,
    Expression<int>? numero,
    Expression<int>? turnoId,
    Expression<String>? tipo,
    Expression<int>? mesa,
    Expression<String>? cliente,
    Expression<String>? telefono,
    Expression<String>? direccion,
    Expression<int>? valorDomicilio,
    Expression<int>? propina,
    Expression<int>? personas,
    Expression<int>? meseroId,
    Expression<String>? estado,
    Expression<bool>? porCobrar,
    Expression<DateTime>? creada,
    Expression<DateTime>? cerrada,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (numero != null) 'numero': numero,
      if (turnoId != null) 'turno_id': turnoId,
      if (tipo != null) 'tipo': tipo,
      if (mesa != null) 'mesa': mesa,
      if (cliente != null) 'cliente': cliente,
      if (telefono != null) 'telefono': telefono,
      if (direccion != null) 'direccion': direccion,
      if (valorDomicilio != null) 'valor_domicilio': valorDomicilio,
      if (propina != null) 'propina': propina,
      if (personas != null) 'personas': personas,
      if (meseroId != null) 'mesero_id': meseroId,
      if (estado != null) 'estado': estado,
      if (porCobrar != null) 'por_cobrar': porCobrar,
      if (creada != null) 'creada': creada,
      if (cerrada != null) 'cerrada': cerrada,
    });
  }

  OrdenesCompanion copyWith({
    Value<int>? id,
    Value<int>? numero,
    Value<int>? turnoId,
    Value<TipoOrden>? tipo,
    Value<int?>? mesa,
    Value<String?>? cliente,
    Value<String?>? telefono,
    Value<String?>? direccion,
    Value<int>? valorDomicilio,
    Value<int>? propina,
    Value<int?>? personas,
    Value<int>? meseroId,
    Value<EstadoOrden>? estado,
    Value<bool>? porCobrar,
    Value<DateTime>? creada,
    Value<DateTime?>? cerrada,
  }) {
    return OrdenesCompanion(
      id: id ?? this.id,
      numero: numero ?? this.numero,
      turnoId: turnoId ?? this.turnoId,
      tipo: tipo ?? this.tipo,
      mesa: mesa ?? this.mesa,
      cliente: cliente ?? this.cliente,
      telefono: telefono ?? this.telefono,
      direccion: direccion ?? this.direccion,
      valorDomicilio: valorDomicilio ?? this.valorDomicilio,
      propina: propina ?? this.propina,
      personas: personas ?? this.personas,
      meseroId: meseroId ?? this.meseroId,
      estado: estado ?? this.estado,
      porCobrar: porCobrar ?? this.porCobrar,
      creada: creada ?? this.creada,
      cerrada: cerrada ?? this.cerrada,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (numero.present) {
      map['numero'] = Variable<int>(numero.value);
    }
    if (turnoId.present) {
      map['turno_id'] = Variable<int>(turnoId.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(
        $OrdenesTable.$convertertipo.toSql(tipo.value),
      );
    }
    if (mesa.present) {
      map['mesa'] = Variable<int>(mesa.value);
    }
    if (cliente.present) {
      map['cliente'] = Variable<String>(cliente.value);
    }
    if (telefono.present) {
      map['telefono'] = Variable<String>(telefono.value);
    }
    if (direccion.present) {
      map['direccion'] = Variable<String>(direccion.value);
    }
    if (valorDomicilio.present) {
      map['valor_domicilio'] = Variable<int>(valorDomicilio.value);
    }
    if (propina.present) {
      map['propina'] = Variable<int>(propina.value);
    }
    if (personas.present) {
      map['personas'] = Variable<int>(personas.value);
    }
    if (meseroId.present) {
      map['mesero_id'] = Variable<int>(meseroId.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(
        $OrdenesTable.$converterestado.toSql(estado.value),
      );
    }
    if (porCobrar.present) {
      map['por_cobrar'] = Variable<bool>(porCobrar.value);
    }
    if (creada.present) {
      map['creada'] = Variable<DateTime>(creada.value);
    }
    if (cerrada.present) {
      map['cerrada'] = Variable<DateTime>(cerrada.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrdenesCompanion(')
          ..write('id: $id, ')
          ..write('numero: $numero, ')
          ..write('turnoId: $turnoId, ')
          ..write('tipo: $tipo, ')
          ..write('mesa: $mesa, ')
          ..write('cliente: $cliente, ')
          ..write('telefono: $telefono, ')
          ..write('direccion: $direccion, ')
          ..write('valorDomicilio: $valorDomicilio, ')
          ..write('propina: $propina, ')
          ..write('personas: $personas, ')
          ..write('meseroId: $meseroId, ')
          ..write('estado: $estado, ')
          ..write('porCobrar: $porCobrar, ')
          ..write('creada: $creada, ')
          ..write('cerrada: $cerrada')
          ..write(')'))
        .toString();
  }
}

class $ComandasTable extends Comandas
    with TableInfo<$ComandasTable, ComandaFila> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ComandasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _ordenIdMeta = const VerificationMeta(
    'ordenId',
  );
  @override
  late final GeneratedColumn<int> ordenId = GeneratedColumn<int>(
    'orden_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ordenes (id)',
    ),
  );
  static const VerificationMeta _envioMeta = const VerificationMeta('envio');
  @override
  late final GeneratedColumn<int> envio = GeneratedColumn<int>(
    'envio',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadaMeta = const VerificationMeta('creada');
  @override
  late final GeneratedColumn<DateTime> creada = GeneratedColumn<DateTime>(
    'creada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _impresaMeta = const VerificationMeta(
    'impresa',
  );
  @override
  late final GeneratedColumn<DateTime> impresa = GeneratedColumn<DateTime>(
    'impresa',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _errorMeta = const VerificationMeta('error');
  @override
  late final GeneratedColumn<String> error = GeneratedColumn<String>(
    'error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _listaMeta = const VerificationMeta('lista');
  @override
  late final GeneratedColumn<DateTime> lista = GeneratedColumn<DateTime>(
    'lista',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ordenId,
    envio,
    creada,
    impresa,
    error,
    lista,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'comandas';
  @override
  VerificationContext validateIntegrity(
    Insertable<ComandaFila> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('orden_id')) {
      context.handle(
        _ordenIdMeta,
        ordenId.isAcceptableOrUnknown(data['orden_id']!, _ordenIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ordenIdMeta);
    }
    if (data.containsKey('envio')) {
      context.handle(
        _envioMeta,
        envio.isAcceptableOrUnknown(data['envio']!, _envioMeta),
      );
    } else if (isInserting) {
      context.missing(_envioMeta);
    }
    if (data.containsKey('creada')) {
      context.handle(
        _creadaMeta,
        creada.isAcceptableOrUnknown(data['creada']!, _creadaMeta),
      );
    } else if (isInserting) {
      context.missing(_creadaMeta);
    }
    if (data.containsKey('impresa')) {
      context.handle(
        _impresaMeta,
        impresa.isAcceptableOrUnknown(data['impresa']!, _impresaMeta),
      );
    }
    if (data.containsKey('error')) {
      context.handle(
        _errorMeta,
        error.isAcceptableOrUnknown(data['error']!, _errorMeta),
      );
    }
    if (data.containsKey('lista')) {
      context.handle(
        _listaMeta,
        lista.isAcceptableOrUnknown(data['lista']!, _listaMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ComandaFila map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ComandaFila(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ordenId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden_id'],
      )!,
      envio: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}envio'],
      )!,
      creada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creada'],
      )!,
      impresa: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}impresa'],
      ),
      error: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error'],
      ),
      lista: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}lista'],
      ),
    );
  }

  @override
  $ComandasTable createAlias(String alias) {
    return $ComandasTable(attachedDatabase, alias);
  }
}

class ComandaFila extends DataClass implements Insertable<ComandaFila> {
  final int id;
  final int ordenId;

  /// Envío 1, 2, … dentro de la orden.
  final int envio;
  final DateTime creada;
  final DateTime? impresa;
  final String? error;
  final DateTime? lista;
  const ComandaFila({
    required this.id,
    required this.ordenId,
    required this.envio,
    required this.creada,
    this.impresa,
    this.error,
    this.lista,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['orden_id'] = Variable<int>(ordenId);
    map['envio'] = Variable<int>(envio);
    map['creada'] = Variable<DateTime>(creada);
    if (!nullToAbsent || impresa != null) {
      map['impresa'] = Variable<DateTime>(impresa);
    }
    if (!nullToAbsent || error != null) {
      map['error'] = Variable<String>(error);
    }
    if (!nullToAbsent || lista != null) {
      map['lista'] = Variable<DateTime>(lista);
    }
    return map;
  }

  ComandasCompanion toCompanion(bool nullToAbsent) {
    return ComandasCompanion(
      id: Value(id),
      ordenId: Value(ordenId),
      envio: Value(envio),
      creada: Value(creada),
      impresa: impresa == null && nullToAbsent
          ? const Value.absent()
          : Value(impresa),
      error: error == null && nullToAbsent
          ? const Value.absent()
          : Value(error),
      lista: lista == null && nullToAbsent
          ? const Value.absent()
          : Value(lista),
    );
  }

  factory ComandaFila.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ComandaFila(
      id: serializer.fromJson<int>(json['id']),
      ordenId: serializer.fromJson<int>(json['ordenId']),
      envio: serializer.fromJson<int>(json['envio']),
      creada: serializer.fromJson<DateTime>(json['creada']),
      impresa: serializer.fromJson<DateTime?>(json['impresa']),
      error: serializer.fromJson<String?>(json['error']),
      lista: serializer.fromJson<DateTime?>(json['lista']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ordenId': serializer.toJson<int>(ordenId),
      'envio': serializer.toJson<int>(envio),
      'creada': serializer.toJson<DateTime>(creada),
      'impresa': serializer.toJson<DateTime?>(impresa),
      'error': serializer.toJson<String?>(error),
      'lista': serializer.toJson<DateTime?>(lista),
    };
  }

  ComandaFila copyWith({
    int? id,
    int? ordenId,
    int? envio,
    DateTime? creada,
    Value<DateTime?> impresa = const Value.absent(),
    Value<String?> error = const Value.absent(),
    Value<DateTime?> lista = const Value.absent(),
  }) => ComandaFila(
    id: id ?? this.id,
    ordenId: ordenId ?? this.ordenId,
    envio: envio ?? this.envio,
    creada: creada ?? this.creada,
    impresa: impresa.present ? impresa.value : this.impresa,
    error: error.present ? error.value : this.error,
    lista: lista.present ? lista.value : this.lista,
  );
  ComandaFila copyWithCompanion(ComandasCompanion data) {
    return ComandaFila(
      id: data.id.present ? data.id.value : this.id,
      ordenId: data.ordenId.present ? data.ordenId.value : this.ordenId,
      envio: data.envio.present ? data.envio.value : this.envio,
      creada: data.creada.present ? data.creada.value : this.creada,
      impresa: data.impresa.present ? data.impresa.value : this.impresa,
      error: data.error.present ? data.error.value : this.error,
      lista: data.lista.present ? data.lista.value : this.lista,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ComandaFila(')
          ..write('id: $id, ')
          ..write('ordenId: $ordenId, ')
          ..write('envio: $envio, ')
          ..write('creada: $creada, ')
          ..write('impresa: $impresa, ')
          ..write('error: $error, ')
          ..write('lista: $lista')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, ordenId, envio, creada, impresa, error, lista);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ComandaFila &&
          other.id == this.id &&
          other.ordenId == this.ordenId &&
          other.envio == this.envio &&
          other.creada == this.creada &&
          other.impresa == this.impresa &&
          other.error == this.error &&
          other.lista == this.lista);
}

class ComandasCompanion extends UpdateCompanion<ComandaFila> {
  final Value<int> id;
  final Value<int> ordenId;
  final Value<int> envio;
  final Value<DateTime> creada;
  final Value<DateTime?> impresa;
  final Value<String?> error;
  final Value<DateTime?> lista;
  const ComandasCompanion({
    this.id = const Value.absent(),
    this.ordenId = const Value.absent(),
    this.envio = const Value.absent(),
    this.creada = const Value.absent(),
    this.impresa = const Value.absent(),
    this.error = const Value.absent(),
    this.lista = const Value.absent(),
  });
  ComandasCompanion.insert({
    this.id = const Value.absent(),
    required int ordenId,
    required int envio,
    required DateTime creada,
    this.impresa = const Value.absent(),
    this.error = const Value.absent(),
    this.lista = const Value.absent(),
  }) : ordenId = Value(ordenId),
       envio = Value(envio),
       creada = Value(creada);
  static Insertable<ComandaFila> custom({
    Expression<int>? id,
    Expression<int>? ordenId,
    Expression<int>? envio,
    Expression<DateTime>? creada,
    Expression<DateTime>? impresa,
    Expression<String>? error,
    Expression<DateTime>? lista,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ordenId != null) 'orden_id': ordenId,
      if (envio != null) 'envio': envio,
      if (creada != null) 'creada': creada,
      if (impresa != null) 'impresa': impresa,
      if (error != null) 'error': error,
      if (lista != null) 'lista': lista,
    });
  }

  ComandasCompanion copyWith({
    Value<int>? id,
    Value<int>? ordenId,
    Value<int>? envio,
    Value<DateTime>? creada,
    Value<DateTime?>? impresa,
    Value<String?>? error,
    Value<DateTime?>? lista,
  }) {
    return ComandasCompanion(
      id: id ?? this.id,
      ordenId: ordenId ?? this.ordenId,
      envio: envio ?? this.envio,
      creada: creada ?? this.creada,
      impresa: impresa ?? this.impresa,
      error: error ?? this.error,
      lista: lista ?? this.lista,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ordenId.present) {
      map['orden_id'] = Variable<int>(ordenId.value);
    }
    if (envio.present) {
      map['envio'] = Variable<int>(envio.value);
    }
    if (creada.present) {
      map['creada'] = Variable<DateTime>(creada.value);
    }
    if (impresa.present) {
      map['impresa'] = Variable<DateTime>(impresa.value);
    }
    if (error.present) {
      map['error'] = Variable<String>(error.value);
    }
    if (lista.present) {
      map['lista'] = Variable<DateTime>(lista.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ComandasCompanion(')
          ..write('id: $id, ')
          ..write('ordenId: $ordenId, ')
          ..write('envio: $envio, ')
          ..write('creada: $creada, ')
          ..write('impresa: $impresa, ')
          ..write('error: $error, ')
          ..write('lista: $lista')
          ..write(')'))
        .toString();
  }
}

class $OrdenItemsTable extends OrdenItems
    with TableInfo<$OrdenItemsTable, ItemFila> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrdenItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _ordenIdMeta = const VerificationMeta(
    'ordenId',
  );
  @override
  late final GeneratedColumn<int> ordenId = GeneratedColumn<int>(
    'orden_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ordenes (id)',
    ),
  );
  static const VerificationMeta _productoIdMeta = const VerificationMeta(
    'productoId',
  );
  @override
  late final GeneratedColumn<int> productoId = GeneratedColumn<int>(
    'producto_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES productos (id)',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _precioMeta = const VerificationMeta('precio');
  @override
  late final GeneratedColumn<int> precio = GeneratedColumn<int>(
    'precio',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cantidadMeta = const VerificationMeta(
    'cantidad',
  );
  @override
  late final GeneratedColumn<int> cantidad = GeneratedColumn<int>(
    'cantidad',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notasMeta = const VerificationMeta('notas');
  @override
  late final GeneratedColumn<String> notas = GeneratedColumn<String>(
    'notas',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _comandaIdMeta = const VerificationMeta(
    'comandaId',
  );
  @override
  late final GeneratedColumn<int> comandaId = GeneratedColumn<int>(
    'comanda_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES comandas (id)',
    ),
  );
  static const VerificationMeta _creadoMeta = const VerificationMeta('creado');
  @override
  late final GeneratedColumn<DateTime> creado = GeneratedColumn<DateTime>(
    'creado',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ordenId,
    productoId,
    nombre,
    precio,
    cantidad,
    notas,
    comandaId,
    creado,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'orden_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemFila> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('orden_id')) {
      context.handle(
        _ordenIdMeta,
        ordenId.isAcceptableOrUnknown(data['orden_id']!, _ordenIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ordenIdMeta);
    }
    if (data.containsKey('producto_id')) {
      context.handle(
        _productoIdMeta,
        productoId.isAcceptableOrUnknown(data['producto_id']!, _productoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productoIdMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('precio')) {
      context.handle(
        _precioMeta,
        precio.isAcceptableOrUnknown(data['precio']!, _precioMeta),
      );
    } else if (isInserting) {
      context.missing(_precioMeta);
    }
    if (data.containsKey('cantidad')) {
      context.handle(
        _cantidadMeta,
        cantidad.isAcceptableOrUnknown(data['cantidad']!, _cantidadMeta),
      );
    } else if (isInserting) {
      context.missing(_cantidadMeta);
    }
    if (data.containsKey('notas')) {
      context.handle(
        _notasMeta,
        notas.isAcceptableOrUnknown(data['notas']!, _notasMeta),
      );
    }
    if (data.containsKey('comanda_id')) {
      context.handle(
        _comandaIdMeta,
        comandaId.isAcceptableOrUnknown(data['comanda_id']!, _comandaIdMeta),
      );
    }
    if (data.containsKey('creado')) {
      context.handle(
        _creadoMeta,
        creado.isAcceptableOrUnknown(data['creado']!, _creadoMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItemFila map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemFila(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ordenId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden_id'],
      )!,
      productoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}producto_id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      precio: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}precio'],
      )!,
      cantidad: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cantidad'],
      )!,
      notas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notas'],
      )!,
      comandaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}comanda_id'],
      ),
      creado: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado'],
      )!,
    );
  }

  @override
  $OrdenItemsTable createAlias(String alias) {
    return $OrdenItemsTable(attachedDatabase, alias);
  }
}

class ItemFila extends DataClass implements Insertable<ItemFila> {
  final int id;
  final int ordenId;
  final int productoId;

  /// Nombre y precio del momento de la venta (un cambio de precio no
  /// altera ventas pasadas).
  final String nombre;
  final int precio;
  final int cantidad;

  /// Notas para cocina como JSON `["Sin cebolla", ...]`.
  final String notas;

  /// `null` mientras no se envía a cocina.
  final int? comandaId;
  final DateTime creado;
  const ItemFila({
    required this.id,
    required this.ordenId,
    required this.productoId,
    required this.nombre,
    required this.precio,
    required this.cantidad,
    required this.notas,
    this.comandaId,
    required this.creado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['orden_id'] = Variable<int>(ordenId);
    map['producto_id'] = Variable<int>(productoId);
    map['nombre'] = Variable<String>(nombre);
    map['precio'] = Variable<int>(precio);
    map['cantidad'] = Variable<int>(cantidad);
    map['notas'] = Variable<String>(notas);
    if (!nullToAbsent || comandaId != null) {
      map['comanda_id'] = Variable<int>(comandaId);
    }
    map['creado'] = Variable<DateTime>(creado);
    return map;
  }

  OrdenItemsCompanion toCompanion(bool nullToAbsent) {
    return OrdenItemsCompanion(
      id: Value(id),
      ordenId: Value(ordenId),
      productoId: Value(productoId),
      nombre: Value(nombre),
      precio: Value(precio),
      cantidad: Value(cantidad),
      notas: Value(notas),
      comandaId: comandaId == null && nullToAbsent
          ? const Value.absent()
          : Value(comandaId),
      creado: Value(creado),
    );
  }

  factory ItemFila.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemFila(
      id: serializer.fromJson<int>(json['id']),
      ordenId: serializer.fromJson<int>(json['ordenId']),
      productoId: serializer.fromJson<int>(json['productoId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      precio: serializer.fromJson<int>(json['precio']),
      cantidad: serializer.fromJson<int>(json['cantidad']),
      notas: serializer.fromJson<String>(json['notas']),
      comandaId: serializer.fromJson<int?>(json['comandaId']),
      creado: serializer.fromJson<DateTime>(json['creado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ordenId': serializer.toJson<int>(ordenId),
      'productoId': serializer.toJson<int>(productoId),
      'nombre': serializer.toJson<String>(nombre),
      'precio': serializer.toJson<int>(precio),
      'cantidad': serializer.toJson<int>(cantidad),
      'notas': serializer.toJson<String>(notas),
      'comandaId': serializer.toJson<int?>(comandaId),
      'creado': serializer.toJson<DateTime>(creado),
    };
  }

  ItemFila copyWith({
    int? id,
    int? ordenId,
    int? productoId,
    String? nombre,
    int? precio,
    int? cantidad,
    String? notas,
    Value<int?> comandaId = const Value.absent(),
    DateTime? creado,
  }) => ItemFila(
    id: id ?? this.id,
    ordenId: ordenId ?? this.ordenId,
    productoId: productoId ?? this.productoId,
    nombre: nombre ?? this.nombre,
    precio: precio ?? this.precio,
    cantidad: cantidad ?? this.cantidad,
    notas: notas ?? this.notas,
    comandaId: comandaId.present ? comandaId.value : this.comandaId,
    creado: creado ?? this.creado,
  );
  ItemFila copyWithCompanion(OrdenItemsCompanion data) {
    return ItemFila(
      id: data.id.present ? data.id.value : this.id,
      ordenId: data.ordenId.present ? data.ordenId.value : this.ordenId,
      productoId: data.productoId.present
          ? data.productoId.value
          : this.productoId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      precio: data.precio.present ? data.precio.value : this.precio,
      cantidad: data.cantidad.present ? data.cantidad.value : this.cantidad,
      notas: data.notas.present ? data.notas.value : this.notas,
      comandaId: data.comandaId.present ? data.comandaId.value : this.comandaId,
      creado: data.creado.present ? data.creado.value : this.creado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemFila(')
          ..write('id: $id, ')
          ..write('ordenId: $ordenId, ')
          ..write('productoId: $productoId, ')
          ..write('nombre: $nombre, ')
          ..write('precio: $precio, ')
          ..write('cantidad: $cantidad, ')
          ..write('notas: $notas, ')
          ..write('comandaId: $comandaId, ')
          ..write('creado: $creado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ordenId,
    productoId,
    nombre,
    precio,
    cantidad,
    notas,
    comandaId,
    creado,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemFila &&
          other.id == this.id &&
          other.ordenId == this.ordenId &&
          other.productoId == this.productoId &&
          other.nombre == this.nombre &&
          other.precio == this.precio &&
          other.cantidad == this.cantidad &&
          other.notas == this.notas &&
          other.comandaId == this.comandaId &&
          other.creado == this.creado);
}

class OrdenItemsCompanion extends UpdateCompanion<ItemFila> {
  final Value<int> id;
  final Value<int> ordenId;
  final Value<int> productoId;
  final Value<String> nombre;
  final Value<int> precio;
  final Value<int> cantidad;
  final Value<String> notas;
  final Value<int?> comandaId;
  final Value<DateTime> creado;
  const OrdenItemsCompanion({
    this.id = const Value.absent(),
    this.ordenId = const Value.absent(),
    this.productoId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.precio = const Value.absent(),
    this.cantidad = const Value.absent(),
    this.notas = const Value.absent(),
    this.comandaId = const Value.absent(),
    this.creado = const Value.absent(),
  });
  OrdenItemsCompanion.insert({
    this.id = const Value.absent(),
    required int ordenId,
    required int productoId,
    required String nombre,
    required int precio,
    required int cantidad,
    this.notas = const Value.absent(),
    this.comandaId = const Value.absent(),
    required DateTime creado,
  }) : ordenId = Value(ordenId),
       productoId = Value(productoId),
       nombre = Value(nombre),
       precio = Value(precio),
       cantidad = Value(cantidad),
       creado = Value(creado);
  static Insertable<ItemFila> custom({
    Expression<int>? id,
    Expression<int>? ordenId,
    Expression<int>? productoId,
    Expression<String>? nombre,
    Expression<int>? precio,
    Expression<int>? cantidad,
    Expression<String>? notas,
    Expression<int>? comandaId,
    Expression<DateTime>? creado,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ordenId != null) 'orden_id': ordenId,
      if (productoId != null) 'producto_id': productoId,
      if (nombre != null) 'nombre': nombre,
      if (precio != null) 'precio': precio,
      if (cantidad != null) 'cantidad': cantidad,
      if (notas != null) 'notas': notas,
      if (comandaId != null) 'comanda_id': comandaId,
      if (creado != null) 'creado': creado,
    });
  }

  OrdenItemsCompanion copyWith({
    Value<int>? id,
    Value<int>? ordenId,
    Value<int>? productoId,
    Value<String>? nombre,
    Value<int>? precio,
    Value<int>? cantidad,
    Value<String>? notas,
    Value<int?>? comandaId,
    Value<DateTime>? creado,
  }) {
    return OrdenItemsCompanion(
      id: id ?? this.id,
      ordenId: ordenId ?? this.ordenId,
      productoId: productoId ?? this.productoId,
      nombre: nombre ?? this.nombre,
      precio: precio ?? this.precio,
      cantidad: cantidad ?? this.cantidad,
      notas: notas ?? this.notas,
      comandaId: comandaId ?? this.comandaId,
      creado: creado ?? this.creado,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ordenId.present) {
      map['orden_id'] = Variable<int>(ordenId.value);
    }
    if (productoId.present) {
      map['producto_id'] = Variable<int>(productoId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (precio.present) {
      map['precio'] = Variable<int>(precio.value);
    }
    if (cantidad.present) {
      map['cantidad'] = Variable<int>(cantidad.value);
    }
    if (notas.present) {
      map['notas'] = Variable<String>(notas.value);
    }
    if (comandaId.present) {
      map['comanda_id'] = Variable<int>(comandaId.value);
    }
    if (creado.present) {
      map['creado'] = Variable<DateTime>(creado.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrdenItemsCompanion(')
          ..write('id: $id, ')
          ..write('ordenId: $ordenId, ')
          ..write('productoId: $productoId, ')
          ..write('nombre: $nombre, ')
          ..write('precio: $precio, ')
          ..write('cantidad: $cantidad, ')
          ..write('notas: $notas, ')
          ..write('comandaId: $comandaId, ')
          ..write('creado: $creado')
          ..write(')'))
        .toString();
  }
}

class $MovimientosTable extends Movimientos
    with TableInfo<$MovimientosTable, Movimiento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MovimientosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _insumoIdMeta = const VerificationMeta(
    'insumoId',
  );
  @override
  late final GeneratedColumn<int> insumoId = GeneratedColumn<int>(
    'insumo_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES insumos (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<TipoMovimiento, String> tipo =
      GeneratedColumn<String>(
        'tipo',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TipoMovimiento>($MovimientosTable.$convertertipo);
  static const VerificationMeta _cantidadMeta = const VerificationMeta(
    'cantidad',
  );
  @override
  late final GeneratedColumn<double> cantidad = GeneratedColumn<double>(
    'cantidad',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _costoUnitarioMeta = const VerificationMeta(
    'costoUnitario',
  );
  @override
  late final GeneratedColumn<int> costoUnitario = GeneratedColumn<int>(
    'costo_unitario',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _entradaIdMeta = const VerificationMeta(
    'entradaId',
  );
  @override
  late final GeneratedColumn<int> entradaId = GeneratedColumn<int>(
    'entrada_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES entradas (id)',
    ),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES orden_items (id)',
    ),
  );
  static const VerificationMeta _notaMeta = const VerificationMeta('nota');
  @override
  late final GeneratedColumn<String> nota = GeneratedColumn<String>(
    'nota',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    insumoId,
    tipo,
    cantidad,
    costoUnitario,
    entradaId,
    itemId,
    nota,
    fecha,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movimientos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Movimiento> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('insumo_id')) {
      context.handle(
        _insumoIdMeta,
        insumoId.isAcceptableOrUnknown(data['insumo_id']!, _insumoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_insumoIdMeta);
    }
    if (data.containsKey('cantidad')) {
      context.handle(
        _cantidadMeta,
        cantidad.isAcceptableOrUnknown(data['cantidad']!, _cantidadMeta),
      );
    } else if (isInserting) {
      context.missing(_cantidadMeta);
    }
    if (data.containsKey('costo_unitario')) {
      context.handle(
        _costoUnitarioMeta,
        costoUnitario.isAcceptableOrUnknown(
          data['costo_unitario']!,
          _costoUnitarioMeta,
        ),
      );
    }
    if (data.containsKey('entrada_id')) {
      context.handle(
        _entradaIdMeta,
        entradaId.isAcceptableOrUnknown(data['entrada_id']!, _entradaIdMeta),
      );
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    }
    if (data.containsKey('nota')) {
      context.handle(
        _notaMeta,
        nota.isAcceptableOrUnknown(data['nota']!, _notaMeta),
      );
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Movimiento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Movimiento(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      insumoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}insumo_id'],
      )!,
      tipo: $MovimientosTable.$convertertipo.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tipo'],
        )!,
      ),
      cantidad: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cantidad'],
      )!,
      costoUnitario: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}costo_unitario'],
      ),
      entradaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}entrada_id'],
      ),
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}item_id'],
      ),
      nota: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nota'],
      ),
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
    );
  }

  @override
  $MovimientosTable createAlias(String alias) {
    return $MovimientosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoMovimiento, String, String> $convertertipo =
      const EnumNameConverter<TipoMovimiento>(TipoMovimiento.values);
}

class Movimiento extends DataClass implements Insertable<Movimiento> {
  final int id;
  final int insumoId;
  final TipoMovimiento tipo;

  /// Positivo suma al stock, negativo descuenta.
  final double cantidad;
  final int? costoUnitario;
  final int? entradaId;
  final int? itemId;
  final String? nota;
  final DateTime fecha;
  const Movimiento({
    required this.id,
    required this.insumoId,
    required this.tipo,
    required this.cantidad,
    this.costoUnitario,
    this.entradaId,
    this.itemId,
    this.nota,
    required this.fecha,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['insumo_id'] = Variable<int>(insumoId);
    {
      map['tipo'] = Variable<String>(
        $MovimientosTable.$convertertipo.toSql(tipo),
      );
    }
    map['cantidad'] = Variable<double>(cantidad);
    if (!nullToAbsent || costoUnitario != null) {
      map['costo_unitario'] = Variable<int>(costoUnitario);
    }
    if (!nullToAbsent || entradaId != null) {
      map['entrada_id'] = Variable<int>(entradaId);
    }
    if (!nullToAbsent || itemId != null) {
      map['item_id'] = Variable<int>(itemId);
    }
    if (!nullToAbsent || nota != null) {
      map['nota'] = Variable<String>(nota);
    }
    map['fecha'] = Variable<DateTime>(fecha);
    return map;
  }

  MovimientosCompanion toCompanion(bool nullToAbsent) {
    return MovimientosCompanion(
      id: Value(id),
      insumoId: Value(insumoId),
      tipo: Value(tipo),
      cantidad: Value(cantidad),
      costoUnitario: costoUnitario == null && nullToAbsent
          ? const Value.absent()
          : Value(costoUnitario),
      entradaId: entradaId == null && nullToAbsent
          ? const Value.absent()
          : Value(entradaId),
      itemId: itemId == null && nullToAbsent
          ? const Value.absent()
          : Value(itemId),
      nota: nota == null && nullToAbsent ? const Value.absent() : Value(nota),
      fecha: Value(fecha),
    );
  }

  factory Movimiento.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Movimiento(
      id: serializer.fromJson<int>(json['id']),
      insumoId: serializer.fromJson<int>(json['insumoId']),
      tipo: $MovimientosTable.$convertertipo.fromJson(
        serializer.fromJson<String>(json['tipo']),
      ),
      cantidad: serializer.fromJson<double>(json['cantidad']),
      costoUnitario: serializer.fromJson<int?>(json['costoUnitario']),
      entradaId: serializer.fromJson<int?>(json['entradaId']),
      itemId: serializer.fromJson<int?>(json['itemId']),
      nota: serializer.fromJson<String?>(json['nota']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'insumoId': serializer.toJson<int>(insumoId),
      'tipo': serializer.toJson<String>(
        $MovimientosTable.$convertertipo.toJson(tipo),
      ),
      'cantidad': serializer.toJson<double>(cantidad),
      'costoUnitario': serializer.toJson<int?>(costoUnitario),
      'entradaId': serializer.toJson<int?>(entradaId),
      'itemId': serializer.toJson<int?>(itemId),
      'nota': serializer.toJson<String?>(nota),
      'fecha': serializer.toJson<DateTime>(fecha),
    };
  }

  Movimiento copyWith({
    int? id,
    int? insumoId,
    TipoMovimiento? tipo,
    double? cantidad,
    Value<int?> costoUnitario = const Value.absent(),
    Value<int?> entradaId = const Value.absent(),
    Value<int?> itemId = const Value.absent(),
    Value<String?> nota = const Value.absent(),
    DateTime? fecha,
  }) => Movimiento(
    id: id ?? this.id,
    insumoId: insumoId ?? this.insumoId,
    tipo: tipo ?? this.tipo,
    cantidad: cantidad ?? this.cantidad,
    costoUnitario: costoUnitario.present
        ? costoUnitario.value
        : this.costoUnitario,
    entradaId: entradaId.present ? entradaId.value : this.entradaId,
    itemId: itemId.present ? itemId.value : this.itemId,
    nota: nota.present ? nota.value : this.nota,
    fecha: fecha ?? this.fecha,
  );
  Movimiento copyWithCompanion(MovimientosCompanion data) {
    return Movimiento(
      id: data.id.present ? data.id.value : this.id,
      insumoId: data.insumoId.present ? data.insumoId.value : this.insumoId,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      cantidad: data.cantidad.present ? data.cantidad.value : this.cantidad,
      costoUnitario: data.costoUnitario.present
          ? data.costoUnitario.value
          : this.costoUnitario,
      entradaId: data.entradaId.present ? data.entradaId.value : this.entradaId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      nota: data.nota.present ? data.nota.value : this.nota,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Movimiento(')
          ..write('id: $id, ')
          ..write('insumoId: $insumoId, ')
          ..write('tipo: $tipo, ')
          ..write('cantidad: $cantidad, ')
          ..write('costoUnitario: $costoUnitario, ')
          ..write('entradaId: $entradaId, ')
          ..write('itemId: $itemId, ')
          ..write('nota: $nota, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    insumoId,
    tipo,
    cantidad,
    costoUnitario,
    entradaId,
    itemId,
    nota,
    fecha,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Movimiento &&
          other.id == this.id &&
          other.insumoId == this.insumoId &&
          other.tipo == this.tipo &&
          other.cantidad == this.cantidad &&
          other.costoUnitario == this.costoUnitario &&
          other.entradaId == this.entradaId &&
          other.itemId == this.itemId &&
          other.nota == this.nota &&
          other.fecha == this.fecha);
}

class MovimientosCompanion extends UpdateCompanion<Movimiento> {
  final Value<int> id;
  final Value<int> insumoId;
  final Value<TipoMovimiento> tipo;
  final Value<double> cantidad;
  final Value<int?> costoUnitario;
  final Value<int?> entradaId;
  final Value<int?> itemId;
  final Value<String?> nota;
  final Value<DateTime> fecha;
  const MovimientosCompanion({
    this.id = const Value.absent(),
    this.insumoId = const Value.absent(),
    this.tipo = const Value.absent(),
    this.cantidad = const Value.absent(),
    this.costoUnitario = const Value.absent(),
    this.entradaId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.nota = const Value.absent(),
    this.fecha = const Value.absent(),
  });
  MovimientosCompanion.insert({
    this.id = const Value.absent(),
    required int insumoId,
    required TipoMovimiento tipo,
    required double cantidad,
    this.costoUnitario = const Value.absent(),
    this.entradaId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.nota = const Value.absent(),
    required DateTime fecha,
  }) : insumoId = Value(insumoId),
       tipo = Value(tipo),
       cantidad = Value(cantidad),
       fecha = Value(fecha);
  static Insertable<Movimiento> custom({
    Expression<int>? id,
    Expression<int>? insumoId,
    Expression<String>? tipo,
    Expression<double>? cantidad,
    Expression<int>? costoUnitario,
    Expression<int>? entradaId,
    Expression<int>? itemId,
    Expression<String>? nota,
    Expression<DateTime>? fecha,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (insumoId != null) 'insumo_id': insumoId,
      if (tipo != null) 'tipo': tipo,
      if (cantidad != null) 'cantidad': cantidad,
      if (costoUnitario != null) 'costo_unitario': costoUnitario,
      if (entradaId != null) 'entrada_id': entradaId,
      if (itemId != null) 'item_id': itemId,
      if (nota != null) 'nota': nota,
      if (fecha != null) 'fecha': fecha,
    });
  }

  MovimientosCompanion copyWith({
    Value<int>? id,
    Value<int>? insumoId,
    Value<TipoMovimiento>? tipo,
    Value<double>? cantidad,
    Value<int?>? costoUnitario,
    Value<int?>? entradaId,
    Value<int?>? itemId,
    Value<String?>? nota,
    Value<DateTime>? fecha,
  }) {
    return MovimientosCompanion(
      id: id ?? this.id,
      insumoId: insumoId ?? this.insumoId,
      tipo: tipo ?? this.tipo,
      cantidad: cantidad ?? this.cantidad,
      costoUnitario: costoUnitario ?? this.costoUnitario,
      entradaId: entradaId ?? this.entradaId,
      itemId: itemId ?? this.itemId,
      nota: nota ?? this.nota,
      fecha: fecha ?? this.fecha,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (insumoId.present) {
      map['insumo_id'] = Variable<int>(insumoId.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(
        $MovimientosTable.$convertertipo.toSql(tipo.value),
      );
    }
    if (cantidad.present) {
      map['cantidad'] = Variable<double>(cantidad.value);
    }
    if (costoUnitario.present) {
      map['costo_unitario'] = Variable<int>(costoUnitario.value);
    }
    if (entradaId.present) {
      map['entrada_id'] = Variable<int>(entradaId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (nota.present) {
      map['nota'] = Variable<String>(nota.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MovimientosCompanion(')
          ..write('id: $id, ')
          ..write('insumoId: $insumoId, ')
          ..write('tipo: $tipo, ')
          ..write('cantidad: $cantidad, ')
          ..write('costoUnitario: $costoUnitario, ')
          ..write('entradaId: $entradaId, ')
          ..write('itemId: $itemId, ')
          ..write('nota: $nota, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }
}

class $AnulacionesTable extends Anulaciones
    with TableInfo<$AnulacionesTable, Anulacion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnulacionesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES orden_items (id)',
    ),
  );
  static const VerificationMeta _cantidadMeta = const VerificationMeta(
    'cantidad',
  );
  @override
  late final GeneratedColumn<int> cantidad = GeneratedColumn<int>(
    'cantidad',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _motivoMeta = const VerificationMeta('motivo');
  @override
  late final GeneratedColumn<String> motivo = GeneratedColumn<String>(
    'motivo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usuarioIdMeta = const VerificationMeta(
    'usuarioId',
  );
  @override
  late final GeneratedColumn<int> usuarioId = GeneratedColumn<int>(
    'usuario_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    cantidad,
    motivo,
    fecha,
    usuarioId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'anulaciones';
  @override
  VerificationContext validateIntegrity(
    Insertable<Anulacion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('cantidad')) {
      context.handle(
        _cantidadMeta,
        cantidad.isAcceptableOrUnknown(data['cantidad']!, _cantidadMeta),
      );
    } else if (isInserting) {
      context.missing(_cantidadMeta);
    }
    if (data.containsKey('motivo')) {
      context.handle(
        _motivoMeta,
        motivo.isAcceptableOrUnknown(data['motivo']!, _motivoMeta),
      );
    } else if (isInserting) {
      context.missing(_motivoMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    if (data.containsKey('usuario_id')) {
      context.handle(
        _usuarioIdMeta,
        usuarioId.isAcceptableOrUnknown(data['usuario_id']!, _usuarioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_usuarioIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Anulacion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Anulacion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}item_id'],
      )!,
      cantidad: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cantidad'],
      )!,
      motivo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motivo'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
      usuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}usuario_id'],
      )!,
    );
  }

  @override
  $AnulacionesTable createAlias(String alias) {
    return $AnulacionesTable(attachedDatabase, alias);
  }
}

class Anulacion extends DataClass implements Insertable<Anulacion> {
  final int id;
  final int itemId;
  final int cantidad;
  final String motivo;
  final DateTime fecha;
  final int usuarioId;
  const Anulacion({
    required this.id,
    required this.itemId,
    required this.cantidad,
    required this.motivo,
    required this.fecha,
    required this.usuarioId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['item_id'] = Variable<int>(itemId);
    map['cantidad'] = Variable<int>(cantidad);
    map['motivo'] = Variable<String>(motivo);
    map['fecha'] = Variable<DateTime>(fecha);
    map['usuario_id'] = Variable<int>(usuarioId);
    return map;
  }

  AnulacionesCompanion toCompanion(bool nullToAbsent) {
    return AnulacionesCompanion(
      id: Value(id),
      itemId: Value(itemId),
      cantidad: Value(cantidad),
      motivo: Value(motivo),
      fecha: Value(fecha),
      usuarioId: Value(usuarioId),
    );
  }

  factory Anulacion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Anulacion(
      id: serializer.fromJson<int>(json['id']),
      itemId: serializer.fromJson<int>(json['itemId']),
      cantidad: serializer.fromJson<int>(json['cantidad']),
      motivo: serializer.fromJson<String>(json['motivo']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
      usuarioId: serializer.fromJson<int>(json['usuarioId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'itemId': serializer.toJson<int>(itemId),
      'cantidad': serializer.toJson<int>(cantidad),
      'motivo': serializer.toJson<String>(motivo),
      'fecha': serializer.toJson<DateTime>(fecha),
      'usuarioId': serializer.toJson<int>(usuarioId),
    };
  }

  Anulacion copyWith({
    int? id,
    int? itemId,
    int? cantidad,
    String? motivo,
    DateTime? fecha,
    int? usuarioId,
  }) => Anulacion(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    cantidad: cantidad ?? this.cantidad,
    motivo: motivo ?? this.motivo,
    fecha: fecha ?? this.fecha,
    usuarioId: usuarioId ?? this.usuarioId,
  );
  Anulacion copyWithCompanion(AnulacionesCompanion data) {
    return Anulacion(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      cantidad: data.cantidad.present ? data.cantidad.value : this.cantidad,
      motivo: data.motivo.present ? data.motivo.value : this.motivo,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      usuarioId: data.usuarioId.present ? data.usuarioId.value : this.usuarioId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Anulacion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('cantidad: $cantidad, ')
          ..write('motivo: $motivo, ')
          ..write('fecha: $fecha, ')
          ..write('usuarioId: $usuarioId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, itemId, cantidad, motivo, fecha, usuarioId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Anulacion &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.cantidad == this.cantidad &&
          other.motivo == this.motivo &&
          other.fecha == this.fecha &&
          other.usuarioId == this.usuarioId);
}

class AnulacionesCompanion extends UpdateCompanion<Anulacion> {
  final Value<int> id;
  final Value<int> itemId;
  final Value<int> cantidad;
  final Value<String> motivo;
  final Value<DateTime> fecha;
  final Value<int> usuarioId;
  const AnulacionesCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.cantidad = const Value.absent(),
    this.motivo = const Value.absent(),
    this.fecha = const Value.absent(),
    this.usuarioId = const Value.absent(),
  });
  AnulacionesCompanion.insert({
    this.id = const Value.absent(),
    required int itemId,
    required int cantidad,
    required String motivo,
    required DateTime fecha,
    required int usuarioId,
  }) : itemId = Value(itemId),
       cantidad = Value(cantidad),
       motivo = Value(motivo),
       fecha = Value(fecha),
       usuarioId = Value(usuarioId);
  static Insertable<Anulacion> custom({
    Expression<int>? id,
    Expression<int>? itemId,
    Expression<int>? cantidad,
    Expression<String>? motivo,
    Expression<DateTime>? fecha,
    Expression<int>? usuarioId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (cantidad != null) 'cantidad': cantidad,
      if (motivo != null) 'motivo': motivo,
      if (fecha != null) 'fecha': fecha,
      if (usuarioId != null) 'usuario_id': usuarioId,
    });
  }

  AnulacionesCompanion copyWith({
    Value<int>? id,
    Value<int>? itemId,
    Value<int>? cantidad,
    Value<String>? motivo,
    Value<DateTime>? fecha,
    Value<int>? usuarioId,
  }) {
    return AnulacionesCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      cantidad: cantidad ?? this.cantidad,
      motivo: motivo ?? this.motivo,
      fecha: fecha ?? this.fecha,
      usuarioId: usuarioId ?? this.usuarioId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (cantidad.present) {
      map['cantidad'] = Variable<int>(cantidad.value);
    }
    if (motivo.present) {
      map['motivo'] = Variable<String>(motivo.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (usuarioId.present) {
      map['usuario_id'] = Variable<int>(usuarioId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnulacionesCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('cantidad: $cantidad, ')
          ..write('motivo: $motivo, ')
          ..write('fecha: $fecha, ')
          ..write('usuarioId: $usuarioId')
          ..write(')'))
        .toString();
  }
}

class $PagosTable extends Pagos with TableInfo<$PagosTable, Pago> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PagosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _ordenIdMeta = const VerificationMeta(
    'ordenId',
  );
  @override
  late final GeneratedColumn<int> ordenId = GeneratedColumn<int>(
    'orden_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ordenes (id)',
    ),
  );
  static const VerificationMeta _turnoIdMeta = const VerificationMeta(
    'turnoId',
  );
  @override
  late final GeneratedColumn<int> turnoId = GeneratedColumn<int>(
    'turno_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES turnos (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<MetodoPago, String> metodo =
      GeneratedColumn<String>(
        'metodo',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<MetodoPago>($PagosTable.$convertermetodo);
  static const VerificationMeta _montoMeta = const VerificationMeta('monto');
  @override
  late final GeneratedColumn<int> monto = GeneratedColumn<int>(
    'monto',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recibidoMeta = const VerificationMeta(
    'recibido',
  );
  @override
  late final GeneratedColumn<int> recibido = GeneratedColumn<int>(
    'recibido',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cambioMeta = const VerificationMeta('cambio');
  @override
  late final GeneratedColumn<int> cambio = GeneratedColumn<int>(
    'cambio',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referenciaMeta = const VerificationMeta(
    'referencia',
  );
  @override
  late final GeneratedColumn<String> referencia = GeneratedColumn<String>(
    'referencia',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fotoRutaMeta = const VerificationMeta(
    'fotoRuta',
  );
  @override
  late final GeneratedColumn<String> fotoRuta = GeneratedColumn<String>(
    'foto_ruta',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usuarioIdMeta = const VerificationMeta(
    'usuarioId',
  );
  @override
  late final GeneratedColumn<int> usuarioId = GeneratedColumn<int>(
    'usuario_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ordenId,
    turnoId,
    metodo,
    monto,
    recibido,
    cambio,
    referencia,
    fotoRuta,
    fecha,
    usuarioId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pagos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Pago> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('orden_id')) {
      context.handle(
        _ordenIdMeta,
        ordenId.isAcceptableOrUnknown(data['orden_id']!, _ordenIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ordenIdMeta);
    }
    if (data.containsKey('turno_id')) {
      context.handle(
        _turnoIdMeta,
        turnoId.isAcceptableOrUnknown(data['turno_id']!, _turnoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_turnoIdMeta);
    }
    if (data.containsKey('monto')) {
      context.handle(
        _montoMeta,
        monto.isAcceptableOrUnknown(data['monto']!, _montoMeta),
      );
    } else if (isInserting) {
      context.missing(_montoMeta);
    }
    if (data.containsKey('recibido')) {
      context.handle(
        _recibidoMeta,
        recibido.isAcceptableOrUnknown(data['recibido']!, _recibidoMeta),
      );
    }
    if (data.containsKey('cambio')) {
      context.handle(
        _cambioMeta,
        cambio.isAcceptableOrUnknown(data['cambio']!, _cambioMeta),
      );
    }
    if (data.containsKey('referencia')) {
      context.handle(
        _referenciaMeta,
        referencia.isAcceptableOrUnknown(data['referencia']!, _referenciaMeta),
      );
    }
    if (data.containsKey('foto_ruta')) {
      context.handle(
        _fotoRutaMeta,
        fotoRuta.isAcceptableOrUnknown(data['foto_ruta']!, _fotoRutaMeta),
      );
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    if (data.containsKey('usuario_id')) {
      context.handle(
        _usuarioIdMeta,
        usuarioId.isAcceptableOrUnknown(data['usuario_id']!, _usuarioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_usuarioIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Pago map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Pago(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ordenId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden_id'],
      )!,
      turnoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}turno_id'],
      )!,
      metodo: $PagosTable.$convertermetodo.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}metodo'],
        )!,
      ),
      monto: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto'],
      )!,
      recibido: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recibido'],
      ),
      cambio: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cambio'],
      ),
      referencia: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}referencia'],
      ),
      fotoRuta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foto_ruta'],
      ),
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
      usuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}usuario_id'],
      )!,
    );
  }

  @override
  $PagosTable createAlias(String alias) {
    return $PagosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<MetodoPago, String, String> $convertermetodo =
      const EnumNameConverter<MetodoPago>(MetodoPago.values);
}

class Pago extends DataClass implements Insertable<Pago> {
  final int id;
  final int ordenId;
  final int turnoId;
  final MetodoPago metodo;

  /// Lo que se abona a la cuenta.
  final int monto;

  /// Efectivo: lo que entregó el cliente y el cambio.
  final int? recibido;
  final int? cambio;
  final String? referencia;
  final String? fotoRuta;
  final DateTime fecha;
  final int usuarioId;
  const Pago({
    required this.id,
    required this.ordenId,
    required this.turnoId,
    required this.metodo,
    required this.monto,
    this.recibido,
    this.cambio,
    this.referencia,
    this.fotoRuta,
    required this.fecha,
    required this.usuarioId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['orden_id'] = Variable<int>(ordenId);
    map['turno_id'] = Variable<int>(turnoId);
    {
      map['metodo'] = Variable<String>(
        $PagosTable.$convertermetodo.toSql(metodo),
      );
    }
    map['monto'] = Variable<int>(monto);
    if (!nullToAbsent || recibido != null) {
      map['recibido'] = Variable<int>(recibido);
    }
    if (!nullToAbsent || cambio != null) {
      map['cambio'] = Variable<int>(cambio);
    }
    if (!nullToAbsent || referencia != null) {
      map['referencia'] = Variable<String>(referencia);
    }
    if (!nullToAbsent || fotoRuta != null) {
      map['foto_ruta'] = Variable<String>(fotoRuta);
    }
    map['fecha'] = Variable<DateTime>(fecha);
    map['usuario_id'] = Variable<int>(usuarioId);
    return map;
  }

  PagosCompanion toCompanion(bool nullToAbsent) {
    return PagosCompanion(
      id: Value(id),
      ordenId: Value(ordenId),
      turnoId: Value(turnoId),
      metodo: Value(metodo),
      monto: Value(monto),
      recibido: recibido == null && nullToAbsent
          ? const Value.absent()
          : Value(recibido),
      cambio: cambio == null && nullToAbsent
          ? const Value.absent()
          : Value(cambio),
      referencia: referencia == null && nullToAbsent
          ? const Value.absent()
          : Value(referencia),
      fotoRuta: fotoRuta == null && nullToAbsent
          ? const Value.absent()
          : Value(fotoRuta),
      fecha: Value(fecha),
      usuarioId: Value(usuarioId),
    );
  }

  factory Pago.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Pago(
      id: serializer.fromJson<int>(json['id']),
      ordenId: serializer.fromJson<int>(json['ordenId']),
      turnoId: serializer.fromJson<int>(json['turnoId']),
      metodo: $PagosTable.$convertermetodo.fromJson(
        serializer.fromJson<String>(json['metodo']),
      ),
      monto: serializer.fromJson<int>(json['monto']),
      recibido: serializer.fromJson<int?>(json['recibido']),
      cambio: serializer.fromJson<int?>(json['cambio']),
      referencia: serializer.fromJson<String?>(json['referencia']),
      fotoRuta: serializer.fromJson<String?>(json['fotoRuta']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
      usuarioId: serializer.fromJson<int>(json['usuarioId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ordenId': serializer.toJson<int>(ordenId),
      'turnoId': serializer.toJson<int>(turnoId),
      'metodo': serializer.toJson<String>(
        $PagosTable.$convertermetodo.toJson(metodo),
      ),
      'monto': serializer.toJson<int>(monto),
      'recibido': serializer.toJson<int?>(recibido),
      'cambio': serializer.toJson<int?>(cambio),
      'referencia': serializer.toJson<String?>(referencia),
      'fotoRuta': serializer.toJson<String?>(fotoRuta),
      'fecha': serializer.toJson<DateTime>(fecha),
      'usuarioId': serializer.toJson<int>(usuarioId),
    };
  }

  Pago copyWith({
    int? id,
    int? ordenId,
    int? turnoId,
    MetodoPago? metodo,
    int? monto,
    Value<int?> recibido = const Value.absent(),
    Value<int?> cambio = const Value.absent(),
    Value<String?> referencia = const Value.absent(),
    Value<String?> fotoRuta = const Value.absent(),
    DateTime? fecha,
    int? usuarioId,
  }) => Pago(
    id: id ?? this.id,
    ordenId: ordenId ?? this.ordenId,
    turnoId: turnoId ?? this.turnoId,
    metodo: metodo ?? this.metodo,
    monto: monto ?? this.monto,
    recibido: recibido.present ? recibido.value : this.recibido,
    cambio: cambio.present ? cambio.value : this.cambio,
    referencia: referencia.present ? referencia.value : this.referencia,
    fotoRuta: fotoRuta.present ? fotoRuta.value : this.fotoRuta,
    fecha: fecha ?? this.fecha,
    usuarioId: usuarioId ?? this.usuarioId,
  );
  Pago copyWithCompanion(PagosCompanion data) {
    return Pago(
      id: data.id.present ? data.id.value : this.id,
      ordenId: data.ordenId.present ? data.ordenId.value : this.ordenId,
      turnoId: data.turnoId.present ? data.turnoId.value : this.turnoId,
      metodo: data.metodo.present ? data.metodo.value : this.metodo,
      monto: data.monto.present ? data.monto.value : this.monto,
      recibido: data.recibido.present ? data.recibido.value : this.recibido,
      cambio: data.cambio.present ? data.cambio.value : this.cambio,
      referencia: data.referencia.present
          ? data.referencia.value
          : this.referencia,
      fotoRuta: data.fotoRuta.present ? data.fotoRuta.value : this.fotoRuta,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      usuarioId: data.usuarioId.present ? data.usuarioId.value : this.usuarioId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Pago(')
          ..write('id: $id, ')
          ..write('ordenId: $ordenId, ')
          ..write('turnoId: $turnoId, ')
          ..write('metodo: $metodo, ')
          ..write('monto: $monto, ')
          ..write('recibido: $recibido, ')
          ..write('cambio: $cambio, ')
          ..write('referencia: $referencia, ')
          ..write('fotoRuta: $fotoRuta, ')
          ..write('fecha: $fecha, ')
          ..write('usuarioId: $usuarioId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ordenId,
    turnoId,
    metodo,
    monto,
    recibido,
    cambio,
    referencia,
    fotoRuta,
    fecha,
    usuarioId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Pago &&
          other.id == this.id &&
          other.ordenId == this.ordenId &&
          other.turnoId == this.turnoId &&
          other.metodo == this.metodo &&
          other.monto == this.monto &&
          other.recibido == this.recibido &&
          other.cambio == this.cambio &&
          other.referencia == this.referencia &&
          other.fotoRuta == this.fotoRuta &&
          other.fecha == this.fecha &&
          other.usuarioId == this.usuarioId);
}

class PagosCompanion extends UpdateCompanion<Pago> {
  final Value<int> id;
  final Value<int> ordenId;
  final Value<int> turnoId;
  final Value<MetodoPago> metodo;
  final Value<int> monto;
  final Value<int?> recibido;
  final Value<int?> cambio;
  final Value<String?> referencia;
  final Value<String?> fotoRuta;
  final Value<DateTime> fecha;
  final Value<int> usuarioId;
  const PagosCompanion({
    this.id = const Value.absent(),
    this.ordenId = const Value.absent(),
    this.turnoId = const Value.absent(),
    this.metodo = const Value.absent(),
    this.monto = const Value.absent(),
    this.recibido = const Value.absent(),
    this.cambio = const Value.absent(),
    this.referencia = const Value.absent(),
    this.fotoRuta = const Value.absent(),
    this.fecha = const Value.absent(),
    this.usuarioId = const Value.absent(),
  });
  PagosCompanion.insert({
    this.id = const Value.absent(),
    required int ordenId,
    required int turnoId,
    required MetodoPago metodo,
    required int monto,
    this.recibido = const Value.absent(),
    this.cambio = const Value.absent(),
    this.referencia = const Value.absent(),
    this.fotoRuta = const Value.absent(),
    required DateTime fecha,
    required int usuarioId,
  }) : ordenId = Value(ordenId),
       turnoId = Value(turnoId),
       metodo = Value(metodo),
       monto = Value(monto),
       fecha = Value(fecha),
       usuarioId = Value(usuarioId);
  static Insertable<Pago> custom({
    Expression<int>? id,
    Expression<int>? ordenId,
    Expression<int>? turnoId,
    Expression<String>? metodo,
    Expression<int>? monto,
    Expression<int>? recibido,
    Expression<int>? cambio,
    Expression<String>? referencia,
    Expression<String>? fotoRuta,
    Expression<DateTime>? fecha,
    Expression<int>? usuarioId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ordenId != null) 'orden_id': ordenId,
      if (turnoId != null) 'turno_id': turnoId,
      if (metodo != null) 'metodo': metodo,
      if (monto != null) 'monto': monto,
      if (recibido != null) 'recibido': recibido,
      if (cambio != null) 'cambio': cambio,
      if (referencia != null) 'referencia': referencia,
      if (fotoRuta != null) 'foto_ruta': fotoRuta,
      if (fecha != null) 'fecha': fecha,
      if (usuarioId != null) 'usuario_id': usuarioId,
    });
  }

  PagosCompanion copyWith({
    Value<int>? id,
    Value<int>? ordenId,
    Value<int>? turnoId,
    Value<MetodoPago>? metodo,
    Value<int>? monto,
    Value<int?>? recibido,
    Value<int?>? cambio,
    Value<String?>? referencia,
    Value<String?>? fotoRuta,
    Value<DateTime>? fecha,
    Value<int>? usuarioId,
  }) {
    return PagosCompanion(
      id: id ?? this.id,
      ordenId: ordenId ?? this.ordenId,
      turnoId: turnoId ?? this.turnoId,
      metodo: metodo ?? this.metodo,
      monto: monto ?? this.monto,
      recibido: recibido ?? this.recibido,
      cambio: cambio ?? this.cambio,
      referencia: referencia ?? this.referencia,
      fotoRuta: fotoRuta ?? this.fotoRuta,
      fecha: fecha ?? this.fecha,
      usuarioId: usuarioId ?? this.usuarioId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ordenId.present) {
      map['orden_id'] = Variable<int>(ordenId.value);
    }
    if (turnoId.present) {
      map['turno_id'] = Variable<int>(turnoId.value);
    }
    if (metodo.present) {
      map['metodo'] = Variable<String>(
        $PagosTable.$convertermetodo.toSql(metodo.value),
      );
    }
    if (monto.present) {
      map['monto'] = Variable<int>(monto.value);
    }
    if (recibido.present) {
      map['recibido'] = Variable<int>(recibido.value);
    }
    if (cambio.present) {
      map['cambio'] = Variable<int>(cambio.value);
    }
    if (referencia.present) {
      map['referencia'] = Variable<String>(referencia.value);
    }
    if (fotoRuta.present) {
      map['foto_ruta'] = Variable<String>(fotoRuta.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (usuarioId.present) {
      map['usuario_id'] = Variable<int>(usuarioId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PagosCompanion(')
          ..write('id: $id, ')
          ..write('ordenId: $ordenId, ')
          ..write('turnoId: $turnoId, ')
          ..write('metodo: $metodo, ')
          ..write('monto: $monto, ')
          ..write('recibido: $recibido, ')
          ..write('cambio: $cambio, ')
          ..write('referencia: $referencia, ')
          ..write('fotoRuta: $fotoRuta, ')
          ..write('fecha: $fecha, ')
          ..write('usuarioId: $usuarioId')
          ..write(')'))
        .toString();
  }
}

abstract class _$BaseDatos extends GeneratedDatabase {
  _$BaseDatos(QueryExecutor e) : super(e);
  $BaseDatosManager get managers => $BaseDatosManager(this);
  late final $UsuariosTable usuarios = $UsuariosTable(this);
  late final $AjustesTable ajustes = $AjustesTable(this);
  late final $CategoriasTable categorias = $CategoriasTable(this);
  late final $ProductosTable productos = $ProductosTable(this);
  late final $InsumosTable insumos = $InsumosTable(this);
  late final $RecetasTable recetas = $RecetasTable(this);
  late final $EntradasTable entradas = $EntradasTable(this);
  late final $TurnosTable turnos = $TurnosTable(this);
  late final $OrdenesTable ordenes = $OrdenesTable(this);
  late final $ComandasTable comandas = $ComandasTable(this);
  late final $OrdenItemsTable ordenItems = $OrdenItemsTable(this);
  late final $MovimientosTable movimientos = $MovimientosTable(this);
  late final $AnulacionesTable anulaciones = $AnulacionesTable(this);
  late final $PagosTable pagos = $PagosTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    usuarios,
    ajustes,
    categorias,
    productos,
    insumos,
    recetas,
    entradas,
    turnos,
    ordenes,
    comandas,
    ordenItems,
    movimientos,
    anulaciones,
    pagos,
  ];
}

typedef $$UsuariosTableCreateCompanionBuilder = UsuariosCompanion Function({
  Value<int> id,
  required String nombre,
  required RolUsuario rol,
  Value<String?> correo,
  Value<String?> pinHash,
  Value<String?> pinSal,
  Value<int> intentosFallidos,
  Value<DateTime?> bloqueadoHasta,
  Value<bool> activo,
  required DateTime creado,
});
typedef $$UsuariosTableUpdateCompanionBuilder = UsuariosCompanion Function({
  Value<int> id,
  Value<String> nombre,
  Value<RolUsuario> rol,
  Value<String?> correo,
  Value<String?> pinHash,
  Value<String?> pinSal,
  Value<int> intentosFallidos,
  Value<DateTime?> bloqueadoHasta,
  Value<bool> activo,
  Value<DateTime> creado,
});

final class $$UsuariosTableReferences
    extends BaseReferences<_$BaseDatos, $UsuariosTable, Usuario> {
  $$UsuariosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$EntradasTable, List<Entrada>> _entradasRefsTable(
    _$BaseDatos db,
  ) => MultiTypedResultKey.fromTable(
    db.entradas,
    aliasName: 'usuarios__id__entradas__usuario_id',
  );

  $$EntradasTableProcessedTableManager get entradasRefs {
    final manager = $$EntradasTableTableManager(
      $_db,
      $_db.entradas,
    ).filter((f) => f.usuarioId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_entradasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TurnosTable, List<Turno>> _turnosRefsTable(
    _$BaseDatos db,
  ) => MultiTypedResultKey.fromTable(
    db.turnos,
    aliasName: 'usuarios__id__turnos__cerrado_por',
  );

  $$TurnosTableProcessedTableManager get turnosRefs {
    final manager = $$TurnosTableTableManager(
      $_db,
      $_db.turnos,
    ).filter((f) => f.cerradoPor.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_turnosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$OrdenesTable, List<OrdenFila>> _ordenesRefsTable(
    _$BaseDatos db,
  ) => MultiTypedResultKey.fromTable(
    db.ordenes,
    aliasName: 'usuarios__id__ordenes__mesero_id',
  );

  $$OrdenesTableProcessedTableManager get ordenesRefs {
    final manager = $$OrdenesTableTableManager(
      $_db,
      $_db.ordenes,
    ).filter((f) => f.meseroId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_ordenesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AnulacionesTable, List<Anulacion>>
  _anulacionesRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.anulaciones,
    aliasName: 'usuarios__id__anulaciones__usuario_id',
  );

  $$AnulacionesTableProcessedTableManager get anulacionesRefs {
    final manager = $$AnulacionesTableTableManager(
      $_db,
      $_db.anulaciones,
    ).filter((f) => f.usuarioId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_anulacionesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PagosTable, List<Pago>> _pagosRefsTable(
    _$BaseDatos db,
  ) => MultiTypedResultKey.fromTable(
    db.pagos,
    aliasName: 'usuarios__id__pagos__usuario_id',
  );

  $$PagosTableProcessedTableManager get pagosRefs {
    final manager = $$PagosTableTableManager(
      $_db,
      $_db.pagos,
    ).filter((f) => f.usuarioId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_pagosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$UsuariosTableFilterComposer
    extends Composer<_$BaseDatos, $UsuariosTable> {
  $$UsuariosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<RolUsuario, RolUsuario, String> get rol =>
      $composableBuilder(
        column: $table.rol,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get correo => $composableBuilder(
    column: $table.correo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinSal => $composableBuilder(
    column: $table.pinSal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intentosFallidos => $composableBuilder(
    column: $table.intentosFallidos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get bloqueadoHasta => $composableBuilder(
    column: $table.bloqueadoHasta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creado => $composableBuilder(
    column: $table.creado,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> entradasRefs(
    Expression<bool> Function($$EntradasTableFilterComposer f) f,
  ) {
    final $$EntradasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.entradas,
      getReferencedColumn: (t) => t.usuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EntradasTableFilterComposer(
            $db: $db,
            $table: $db.entradas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> turnosRefs(
    Expression<bool> Function($$TurnosTableFilterComposer f) f,
  ) {
    final $$TurnosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.turnos,
      getReferencedColumn: (t) => t.cerradoPor,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TurnosTableFilterComposer(
            $db: $db,
            $table: $db.turnos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> ordenesRefs(
    Expression<bool> Function($$OrdenesTableFilterComposer f) f,
  ) {
    final $$OrdenesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ordenes,
      getReferencedColumn: (t) => t.meseroId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenesTableFilterComposer(
            $db: $db,
            $table: $db.ordenes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> anulacionesRefs(
    Expression<bool> Function($$AnulacionesTableFilterComposer f) f,
  ) {
    final $$AnulacionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anulaciones,
      getReferencedColumn: (t) => t.usuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnulacionesTableFilterComposer(
            $db: $db,
            $table: $db.anulaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pagosRefs(
    Expression<bool> Function($$PagosTableFilterComposer f) f,
  ) {
    final $$PagosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagos,
      getReferencedColumn: (t) => t.usuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagosTableFilterComposer(
            $db: $db,
            $table: $db.pagos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UsuariosTableOrderingComposer
    extends Composer<_$BaseDatos, $UsuariosTable> {
  $$UsuariosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rol => $composableBuilder(
    column: $table.rol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get correo => $composableBuilder(
    column: $table.correo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinSal => $composableBuilder(
    column: $table.pinSal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intentosFallidos => $composableBuilder(
    column: $table.intentosFallidos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get bloqueadoHasta => $composableBuilder(
    column: $table.bloqueadoHasta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creado => $composableBuilder(
    column: $table.creado,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsuariosTableAnnotationComposer
    extends Composer<_$BaseDatos, $UsuariosTable> {
  $$UsuariosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumnWithTypeConverter<RolUsuario, String> get rol =>
      $composableBuilder(column: $table.rol, builder: (column) => column);

  GeneratedColumn<String> get correo =>
      $composableBuilder(column: $table.correo, builder: (column) => column);

  GeneratedColumn<String> get pinHash =>
      $composableBuilder(column: $table.pinHash, builder: (column) => column);

  GeneratedColumn<String> get pinSal =>
      $composableBuilder(column: $table.pinSal, builder: (column) => column);

  GeneratedColumn<int> get intentosFallidos => $composableBuilder(
    column: $table.intentosFallidos,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get bloqueadoHasta => $composableBuilder(
    column: $table.bloqueadoHasta,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  GeneratedColumn<DateTime> get creado =>
      $composableBuilder(column: $table.creado, builder: (column) => column);

  Expression<T> entradasRefs<T extends Object>(
    Expression<T> Function($$EntradasTableAnnotationComposer a) f,
  ) {
    final $$EntradasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.entradas,
      getReferencedColumn: (t) => t.usuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EntradasTableAnnotationComposer(
            $db: $db,
            $table: $db.entradas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> turnosRefs<T extends Object>(
    Expression<T> Function($$TurnosTableAnnotationComposer a) f,
  ) {
    final $$TurnosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.turnos,
      getReferencedColumn: (t) => t.cerradoPor,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TurnosTableAnnotationComposer(
            $db: $db,
            $table: $db.turnos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> ordenesRefs<T extends Object>(
    Expression<T> Function($$OrdenesTableAnnotationComposer a) f,
  ) {
    final $$OrdenesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ordenes,
      getReferencedColumn: (t) => t.meseroId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenesTableAnnotationComposer(
            $db: $db,
            $table: $db.ordenes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> anulacionesRefs<T extends Object>(
    Expression<T> Function($$AnulacionesTableAnnotationComposer a) f,
  ) {
    final $$AnulacionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anulaciones,
      getReferencedColumn: (t) => t.usuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnulacionesTableAnnotationComposer(
            $db: $db,
            $table: $db.anulaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pagosRefs<T extends Object>(
    Expression<T> Function($$PagosTableAnnotationComposer a) f,
  ) {
    final $$PagosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagos,
      getReferencedColumn: (t) => t.usuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagosTableAnnotationComposer(
            $db: $db,
            $table: $db.pagos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UsuariosTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $UsuariosTable,
          Usuario,
          $$UsuariosTableFilterComposer,
          $$UsuariosTableOrderingComposer,
          $$UsuariosTableAnnotationComposer,
          $$UsuariosTableCreateCompanionBuilder,
          $$UsuariosTableUpdateCompanionBuilder,
          (Usuario, $$UsuariosTableReferences),
          Usuario,
          PrefetchHooks Function({
            bool entradasRefs,
            bool turnosRefs,
            bool ordenesRefs,
            bool anulacionesRefs,
            bool pagosRefs,
          })
        > {
  $$UsuariosTableTableManager(_$BaseDatos db, $UsuariosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsuariosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsuariosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsuariosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<RolUsuario> rol = const Value.absent(),
                Value<String?> correo = const Value.absent(),
                Value<String?> pinHash = const Value.absent(),
                Value<String?> pinSal = const Value.absent(),
                Value<int> intentosFallidos = const Value.absent(),
                Value<DateTime?> bloqueadoHasta = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<DateTime> creado = const Value.absent(),
              }) => UsuariosCompanion(
                id: id,
                nombre: nombre,
                rol: rol,
                correo: correo,
                pinHash: pinHash,
                pinSal: pinSal,
                intentosFallidos: intentosFallidos,
                bloqueadoHasta: bloqueadoHasta,
                activo: activo,
                creado: creado,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                required RolUsuario rol,
                Value<String?> correo = const Value.absent(),
                Value<String?> pinHash = const Value.absent(),
                Value<String?> pinSal = const Value.absent(),
                Value<int> intentosFallidos = const Value.absent(),
                Value<DateTime?> bloqueadoHasta = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                required DateTime creado,
              }) => UsuariosCompanion.insert(
                id: id,
                nombre: nombre,
                rol: rol,
                correo: correo,
                pinHash: pinHash,
                pinSal: pinSal,
                intentosFallidos: intentosFallidos,
                bloqueadoHasta: bloqueadoHasta,
                activo: activo,
                creado: creado,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UsuariosTable, Usuario>(table),
                  $$UsuariosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                entradasRefs = false,
                turnosRefs = false,
                ordenesRefs = false,
                anulacionesRefs = false,
                pagosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (entradasRefs) db.entradas,
                    if (turnosRefs) db.turnos,
                    if (ordenesRefs) db.ordenes,
                    if (anulacionesRefs) db.anulaciones,
                    if (pagosRefs) db.pagos,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (entradasRefs)
                        await $_getPrefetchedDataByColumns<
                          Usuario,
                          $UsuariosTable,
                          Entrada,
                          $EntradasTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsuariosTableReferences
                              ._entradasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsuariosTableReferences(
                                db,
                                table,
                                p0,
                              ).entradasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'usuario_id',
                          typedResults: items,
                        ),
                      if (turnosRefs)
                        await $_getPrefetchedDataByColumns<
                          Usuario,
                          $UsuariosTable,
                          Turno,
                          $TurnosTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsuariosTableReferences
                              ._turnosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsuariosTableReferences(
                                db,
                                table,
                                p0,
                              ).turnosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cerrado_por',
                          typedResults: items,
                        ),
                      if (ordenesRefs)
                        await $_getPrefetchedDataByColumns<
                          Usuario,
                          $UsuariosTable,
                          OrdenFila,
                          $OrdenesTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsuariosTableReferences
                              ._ordenesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsuariosTableReferences(
                                db,
                                table,
                                p0,
                              ).ordenesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mesero_id',
                          typedResults: items,
                        ),
                      if (anulacionesRefs)
                        await $_getPrefetchedDataByColumns<
                          Usuario,
                          $UsuariosTable,
                          Anulacion,
                          $AnulacionesTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsuariosTableReferences
                              ._anulacionesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsuariosTableReferences(
                                db,
                                table,
                                p0,
                              ).anulacionesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'usuario_id',
                          typedResults: items,
                        ),
                      if (pagosRefs)
                        await $_getPrefetchedDataByColumns<
                          Usuario,
                          $UsuariosTable,
                          Pago,
                          $PagosTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsuariosTableReferences
                              ._pagosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsuariosTableReferences(
                                db,
                                table,
                                p0,
                              ).pagosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'usuario_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$UsuariosTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $UsuariosTable,
      Usuario,
      $$UsuariosTableFilterComposer,
      $$UsuariosTableOrderingComposer,
      $$UsuariosTableAnnotationComposer,
      $$UsuariosTableCreateCompanionBuilder,
      $$UsuariosTableUpdateCompanionBuilder,
      (Usuario, $$UsuariosTableReferences),
      Usuario,
      PrefetchHooks Function({
        bool entradasRefs,
        bool turnosRefs,
        bool ordenesRefs,
        bool anulacionesRefs,
        bool pagosRefs,
      })
    >;
typedef $$AjustesTableCreateCompanionBuilder = AjustesCompanion Function({
  required String clave,
  required String valor,
  Value<int> rowid,
});
typedef $$AjustesTableUpdateCompanionBuilder = AjustesCompanion Function({
  Value<String> clave,
  Value<String> valor,
  Value<int> rowid,
});

class $$AjustesTableFilterComposer
    extends Composer<_$BaseDatos, $AjustesTable> {
  $$AjustesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get clave => $composableBuilder(
    column: $table.clave,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AjustesTableOrderingComposer
    extends Composer<_$BaseDatos, $AjustesTable> {
  $$AjustesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get clave => $composableBuilder(
    column: $table.clave,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AjustesTableAnnotationComposer
    extends Composer<_$BaseDatos, $AjustesTable> {
  $$AjustesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get clave =>
      $composableBuilder(column: $table.clave, builder: (column) => column);

  GeneratedColumn<String> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);
}

class $$AjustesTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $AjustesTable,
          Ajuste,
          $$AjustesTableFilterComposer,
          $$AjustesTableOrderingComposer,
          $$AjustesTableAnnotationComposer,
          $$AjustesTableCreateCompanionBuilder,
          $$AjustesTableUpdateCompanionBuilder,
          (Ajuste, BaseReferences<_$BaseDatos, $AjustesTable, Ajuste>),
          Ajuste,
          PrefetchHooks Function()
        > {
  $$AjustesTableTableManager(_$BaseDatos db, $AjustesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AjustesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AjustesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AjustesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> clave = const Value.absent(),
            Value<String> valor = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => AjustesCompanion(clave: clave, valor: valor, rowid: rowid),
          createCompanionCallback:
              ({
                required String clave,
                required String valor,
                Value<int> rowid = const Value.absent(),
              }) => AjustesCompanion.insert(
                clave: clave,
                valor: valor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AjustesTable, Ajuste>(table),
                  BaseReferences<_$BaseDatos, $AjustesTable, Ajuste>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AjustesTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $AjustesTable,
      Ajuste,
      $$AjustesTableFilterComposer,
      $$AjustesTableOrderingComposer,
      $$AjustesTableAnnotationComposer,
      $$AjustesTableCreateCompanionBuilder,
      $$AjustesTableUpdateCompanionBuilder,
      (Ajuste, BaseReferences<_$BaseDatos, $AjustesTable, Ajuste>),
      Ajuste,
      PrefetchHooks Function()
    >;
typedef $$CategoriasTableCreateCompanionBuilder = CategoriasCompanion Function({
  Value<int> id,
  required String nombre,
  required int orden,
});
typedef $$CategoriasTableUpdateCompanionBuilder = CategoriasCompanion Function({
  Value<int> id,
  Value<String> nombre,
  Value<int> orden,
});

final class $$CategoriasTableReferences
    extends BaseReferences<_$BaseDatos, $CategoriasTable, Categoria> {
  $$CategoriasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ProductosTable, List<Producto>>
  _productosRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.productos,
    aliasName: 'categorias__id__productos__categoria_id',
  );

  $$ProductosTableProcessedTableManager get productosRefs {
    final manager = $$ProductosTableTableManager(
      $_db,
      $_db.productos,
    ).filter((f) => f.categoriaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_productosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriasTableFilterComposer
    extends Composer<_$BaseDatos, $CategoriasTable> {
  $$CategoriasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> productosRefs(
    Expression<bool> Function($$ProductosTableFilterComposer f) f,
  ) {
    final $$ProductosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productos,
      getReferencedColumn: (t) => t.categoriaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductosTableFilterComposer(
            $db: $db,
            $table: $db.productos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriasTableOrderingComposer
    extends Composer<_$BaseDatos, $CategoriasTable> {
  $$CategoriasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriasTableAnnotationComposer
    extends Composer<_$BaseDatos, $CategoriasTable> {
  $$CategoriasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);

  Expression<T> productosRefs<T extends Object>(
    Expression<T> Function($$ProductosTableAnnotationComposer a) f,
  ) {
    final $$ProductosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productos,
      getReferencedColumn: (t) => t.categoriaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductosTableAnnotationComposer(
            $db: $db,
            $table: $db.productos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriasTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $CategoriasTable,
          Categoria,
          $$CategoriasTableFilterComposer,
          $$CategoriasTableOrderingComposer,
          $$CategoriasTableAnnotationComposer,
          $$CategoriasTableCreateCompanionBuilder,
          $$CategoriasTableUpdateCompanionBuilder,
          (Categoria, $$CategoriasTableReferences),
          Categoria,
          PrefetchHooks Function({bool productosRefs})
        > {
  $$CategoriasTableTableManager(_$BaseDatos db, $CategoriasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> nombre = const Value.absent(),
            Value<int> orden = const Value.absent(),
          }) => CategoriasCompanion(id: id, nombre: nombre, orden: orden),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                required int orden,
              }) => CategoriasCompanion.insert(
                id: id,
                nombre: nombre,
                orden: orden,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CategoriasTable, Categoria>(table),
                  $$CategoriasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productosRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (productosRefs) db.productos],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (productosRefs)
                    await $_getPrefetchedDataByColumns<
                      Categoria,
                      $CategoriasTable,
                      Producto,
                      $ProductosTable
                    >(
                      currentTable: table,
                      referencedTable: $$CategoriasTableReferences
                          ._productosRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CategoriasTableReferences(
                            db,
                            table,
                            p0,
                          ).productosRefs,
                      currentColumn: 'id',
                      referencedColumn: 'categoria_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CategoriasTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $CategoriasTable,
      Categoria,
      $$CategoriasTableFilterComposer,
      $$CategoriasTableOrderingComposer,
      $$CategoriasTableAnnotationComposer,
      $$CategoriasTableCreateCompanionBuilder,
      $$CategoriasTableUpdateCompanionBuilder,
      (Categoria, $$CategoriasTableReferences),
      Categoria,
      PrefetchHooks Function({bool productosRefs})
    >;
typedef $$ProductosTableCreateCompanionBuilder = ProductosCompanion Function({
  Value<int> id,
  required int categoriaId,
  required String nombre,
  required int precio,
  Value<bool> disponible,
  required int orden,
  Value<bool> activo,
});
typedef $$ProductosTableUpdateCompanionBuilder = ProductosCompanion Function({
  Value<int> id,
  Value<int> categoriaId,
  Value<String> nombre,
  Value<int> precio,
  Value<bool> disponible,
  Value<int> orden,
  Value<bool> activo,
});

final class $$ProductosTableReferences
    extends BaseReferences<_$BaseDatos, $ProductosTable, Producto> {
  $$ProductosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CategoriasTable _categoriaIdTable(_$BaseDatos db) =>
      db.categorias.createAlias('productos__categoria_id__categorias__id');

  $$CategoriasTableProcessedTableManager get categoriaId {
    final $_column = $_itemColumn<int>('categoria_id')!;

    final manager = $$CategoriasTableTableManager(
      $_db,
      $_db.categorias,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoriaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$RecetasTable, List<LineaReceta>>
  _recetasRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.recetas,
    aliasName: 'productos__id__recetas__producto_id',
  );

  $$RecetasTableProcessedTableManager get recetasRefs {
    final manager = $$RecetasTableTableManager(
      $_db,
      $_db.recetas,
    ).filter((f) => f.productoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_recetasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$OrdenItemsTable, List<ItemFila>>
  _ordenItemsRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.ordenItems,
    aliasName: 'productos__id__orden_items__producto_id',
  );

  $$OrdenItemsTableProcessedTableManager get ordenItemsRefs {
    final manager = $$OrdenItemsTableTableManager(
      $_db,
      $_db.ordenItems,
    ).filter((f) => f.productoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_ordenItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProductosTableFilterComposer
    extends Composer<_$BaseDatos, $ProductosTable> {
  $$ProductosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get precio => $composableBuilder(
    column: $table.precio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get disponible => $composableBuilder(
    column: $table.disponible,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriasTableFilterComposer get categoriaId {
    final $$CategoriasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categorias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableFilterComposer(
            $db: $db,
            $table: $db.categorias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> recetasRefs(
    Expression<bool> Function($$RecetasTableFilterComposer f) f,
  ) {
    final $$RecetasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recetas,
      getReferencedColumn: (t) => t.productoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecetasTableFilterComposer(
            $db: $db,
            $table: $db.recetas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> ordenItemsRefs(
    Expression<bool> Function($$OrdenItemsTableFilterComposer f) f,
  ) {
    final $$OrdenItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ordenItems,
      getReferencedColumn: (t) => t.productoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenItemsTableFilterComposer(
            $db: $db,
            $table: $db.ordenItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductosTableOrderingComposer
    extends Composer<_$BaseDatos, $ProductosTable> {
  $$ProductosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get precio => $composableBuilder(
    column: $table.precio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get disponible => $composableBuilder(
    column: $table.disponible,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriasTableOrderingComposer get categoriaId {
    final $$CategoriasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categorias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableOrderingComposer(
            $db: $db,
            $table: $db.categorias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductosTableAnnotationComposer
    extends Composer<_$BaseDatos, $ProductosTable> {
  $$ProductosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<int> get precio =>
      $composableBuilder(column: $table.precio, builder: (column) => column);

  GeneratedColumn<bool> get disponible => $composableBuilder(
    column: $table.disponible,
    builder: (column) => column,
  );

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  $$CategoriasTableAnnotationComposer get categoriaId {
    final $$CategoriasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categorias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableAnnotationComposer(
            $db: $db,
            $table: $db.categorias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> recetasRefs<T extends Object>(
    Expression<T> Function($$RecetasTableAnnotationComposer a) f,
  ) {
    final $$RecetasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recetas,
      getReferencedColumn: (t) => t.productoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecetasTableAnnotationComposer(
            $db: $db,
            $table: $db.recetas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> ordenItemsRefs<T extends Object>(
    Expression<T> Function($$OrdenItemsTableAnnotationComposer a) f,
  ) {
    final $$OrdenItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ordenItems,
      getReferencedColumn: (t) => t.productoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.ordenItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductosTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $ProductosTable,
          Producto,
          $$ProductosTableFilterComposer,
          $$ProductosTableOrderingComposer,
          $$ProductosTableAnnotationComposer,
          $$ProductosTableCreateCompanionBuilder,
          $$ProductosTableUpdateCompanionBuilder,
          (Producto, $$ProductosTableReferences),
          Producto,
          PrefetchHooks Function({
            bool categoriaId,
            bool recetasRefs,
            bool ordenItemsRefs,
          })
        > {
  $$ProductosTableTableManager(_$BaseDatos db, $ProductosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> categoriaId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<int> precio = const Value.absent(),
                Value<bool> disponible = const Value.absent(),
                Value<int> orden = const Value.absent(),
                Value<bool> activo = const Value.absent(),
              }) => ProductosCompanion(
                id: id,
                categoriaId: categoriaId,
                nombre: nombre,
                precio: precio,
                disponible: disponible,
                orden: orden,
                activo: activo,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int categoriaId,
                required String nombre,
                required int precio,
                Value<bool> disponible = const Value.absent(),
                required int orden,
                Value<bool> activo = const Value.absent(),
              }) => ProductosCompanion.insert(
                id: id,
                categoriaId: categoriaId,
                nombre: nombre,
                precio: precio,
                disponible: disponible,
                orden: orden,
                activo: activo,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductosTable, Producto>(table),
                  $$ProductosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                categoriaId = false,
                recetasRefs = false,
                ordenItemsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (recetasRefs) db.recetas,
                    if (ordenItemsRefs) db.ordenItems,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (categoriaId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.categoriaId,
                            referencedTable: $$ProductosTableReferences
                                ._categoriaIdTable(db),
                            referencedColumn: $$ProductosTableReferences
                                ._categoriaIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (recetasRefs)
                        await $_getPrefetchedDataByColumns<
                          Producto,
                          $ProductosTable,
                          LineaReceta,
                          $RecetasTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductosTableReferences
                              ._recetasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductosTableReferences(
                                db,
                                table,
                                p0,
                              ).recetasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'producto_id',
                          typedResults: items,
                        ),
                      if (ordenItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Producto,
                          $ProductosTable,
                          ItemFila,
                          $OrdenItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductosTableReferences
                              ._ordenItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductosTableReferences(
                                db,
                                table,
                                p0,
                              ).ordenItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'producto_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProductosTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $ProductosTable,
      Producto,
      $$ProductosTableFilterComposer,
      $$ProductosTableOrderingComposer,
      $$ProductosTableAnnotationComposer,
      $$ProductosTableCreateCompanionBuilder,
      $$ProductosTableUpdateCompanionBuilder,
      (Producto, $$ProductosTableReferences),
      Producto,
      PrefetchHooks Function({
        bool categoriaId,
        bool recetasRefs,
        bool ordenItemsRefs,
      })
    >;
typedef $$InsumosTableCreateCompanionBuilder = InsumosCompanion Function({
  Value<int> id,
  required String nombre,
  required TipoInsumo tipo,
  required String unidad,
  Value<double> stock,
  Value<double> minimo,
  Value<int> costo,
  Value<bool> activo,
});
typedef $$InsumosTableUpdateCompanionBuilder = InsumosCompanion Function({
  Value<int> id,
  Value<String> nombre,
  Value<TipoInsumo> tipo,
  Value<String> unidad,
  Value<double> stock,
  Value<double> minimo,
  Value<int> costo,
  Value<bool> activo,
});

final class $$InsumosTableReferences
    extends BaseReferences<_$BaseDatos, $InsumosTable, Insumo> {
  $$InsumosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RecetasTable, List<LineaReceta>>
  _recetasRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.recetas,
    aliasName: 'insumos__id__recetas__insumo_id',
  );

  $$RecetasTableProcessedTableManager get recetasRefs {
    final manager = $$RecetasTableTableManager(
      $_db,
      $_db.recetas,
    ).filter((f) => f.insumoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_recetasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MovimientosTable, List<Movimiento>>
  _movimientosRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.movimientos,
    aliasName: 'insumos__id__movimientos__insumo_id',
  );

  $$MovimientosTableProcessedTableManager get movimientosRefs {
    final manager = $$MovimientosTableTableManager(
      $_db,
      $_db.movimientos,
    ).filter((f) => f.insumoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_movimientosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$InsumosTableFilterComposer
    extends Composer<_$BaseDatos, $InsumosTable> {
  $$InsumosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TipoInsumo, TipoInsumo, String> get tipo =>
      $composableBuilder(
        column: $table.tipo,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get unidad => $composableBuilder(
    column: $table.unidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get stock => $composableBuilder(
    column: $table.stock,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get minimo => $composableBuilder(
    column: $table.minimo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get costo => $composableBuilder(
    column: $table.costo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> recetasRefs(
    Expression<bool> Function($$RecetasTableFilterComposer f) f,
  ) {
    final $$RecetasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recetas,
      getReferencedColumn: (t) => t.insumoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecetasTableFilterComposer(
            $db: $db,
            $table: $db.recetas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> movimientosRefs(
    Expression<bool> Function($$MovimientosTableFilterComposer f) f,
  ) {
    final $$MovimientosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.movimientos,
      getReferencedColumn: (t) => t.insumoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MovimientosTableFilterComposer(
            $db: $db,
            $table: $db.movimientos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$InsumosTableOrderingComposer
    extends Composer<_$BaseDatos, $InsumosTable> {
  $$InsumosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unidad => $composableBuilder(
    column: $table.unidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get stock => $composableBuilder(
    column: $table.stock,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get minimo => $composableBuilder(
    column: $table.minimo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get costo => $composableBuilder(
    column: $table.costo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InsumosTableAnnotationComposer
    extends Composer<_$BaseDatos, $InsumosTable> {
  $$InsumosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoInsumo, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get unidad =>
      $composableBuilder(column: $table.unidad, builder: (column) => column);

  GeneratedColumn<double> get stock =>
      $composableBuilder(column: $table.stock, builder: (column) => column);

  GeneratedColumn<double> get minimo =>
      $composableBuilder(column: $table.minimo, builder: (column) => column);

  GeneratedColumn<int> get costo =>
      $composableBuilder(column: $table.costo, builder: (column) => column);

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  Expression<T> recetasRefs<T extends Object>(
    Expression<T> Function($$RecetasTableAnnotationComposer a) f,
  ) {
    final $$RecetasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recetas,
      getReferencedColumn: (t) => t.insumoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecetasTableAnnotationComposer(
            $db: $db,
            $table: $db.recetas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> movimientosRefs<T extends Object>(
    Expression<T> Function($$MovimientosTableAnnotationComposer a) f,
  ) {
    final $$MovimientosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.movimientos,
      getReferencedColumn: (t) => t.insumoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MovimientosTableAnnotationComposer(
            $db: $db,
            $table: $db.movimientos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$InsumosTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $InsumosTable,
          Insumo,
          $$InsumosTableFilterComposer,
          $$InsumosTableOrderingComposer,
          $$InsumosTableAnnotationComposer,
          $$InsumosTableCreateCompanionBuilder,
          $$InsumosTableUpdateCompanionBuilder,
          (Insumo, $$InsumosTableReferences),
          Insumo,
          PrefetchHooks Function({bool recetasRefs, bool movimientosRefs})
        > {
  $$InsumosTableTableManager(_$BaseDatos db, $InsumosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InsumosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InsumosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InsumosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<TipoInsumo> tipo = const Value.absent(),
                Value<String> unidad = const Value.absent(),
                Value<double> stock = const Value.absent(),
                Value<double> minimo = const Value.absent(),
                Value<int> costo = const Value.absent(),
                Value<bool> activo = const Value.absent(),
              }) => InsumosCompanion(
                id: id,
                nombre: nombre,
                tipo: tipo,
                unidad: unidad,
                stock: stock,
                minimo: minimo,
                costo: costo,
                activo: activo,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                required TipoInsumo tipo,
                required String unidad,
                Value<double> stock = const Value.absent(),
                Value<double> minimo = const Value.absent(),
                Value<int> costo = const Value.absent(),
                Value<bool> activo = const Value.absent(),
              }) => InsumosCompanion.insert(
                id: id,
                nombre: nombre,
                tipo: tipo,
                unidad: unidad,
                stock: stock,
                minimo: minimo,
                costo: costo,
                activo: activo,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InsumosTable, Insumo>(table),
                  $$InsumosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({recetasRefs = false, movimientosRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (recetasRefs) db.recetas,
                    if (movimientosRefs) db.movimientos,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (recetasRefs)
                        await $_getPrefetchedDataByColumns<
                          Insumo,
                          $InsumosTable,
                          LineaReceta,
                          $RecetasTable
                        >(
                          currentTable: table,
                          referencedTable: $$InsumosTableReferences
                              ._recetasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InsumosTableReferences(
                                db,
                                table,
                                p0,
                              ).recetasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'insumo_id',
                          typedResults: items,
                        ),
                      if (movimientosRefs)
                        await $_getPrefetchedDataByColumns<
                          Insumo,
                          $InsumosTable,
                          Movimiento,
                          $MovimientosTable
                        >(
                          currentTable: table,
                          referencedTable: $$InsumosTableReferences
                              ._movimientosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InsumosTableReferences(
                                db,
                                table,
                                p0,
                              ).movimientosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'insumo_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$InsumosTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $InsumosTable,
      Insumo,
      $$InsumosTableFilterComposer,
      $$InsumosTableOrderingComposer,
      $$InsumosTableAnnotationComposer,
      $$InsumosTableCreateCompanionBuilder,
      $$InsumosTableUpdateCompanionBuilder,
      (Insumo, $$InsumosTableReferences),
      Insumo,
      PrefetchHooks Function({bool recetasRefs, bool movimientosRefs})
    >;
typedef $$RecetasTableCreateCompanionBuilder = RecetasCompanion Function({
  required int productoId,
  required int insumoId,
  required double cantidad,
  Value<int> rowid,
});
typedef $$RecetasTableUpdateCompanionBuilder = RecetasCompanion Function({
  Value<int> productoId,
  Value<int> insumoId,
  Value<double> cantidad,
  Value<int> rowid,
});

final class $$RecetasTableReferences
    extends BaseReferences<_$BaseDatos, $RecetasTable, LineaReceta> {
  $$RecetasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProductosTable _productoIdTable(_$BaseDatos db) =>
      db.productos.createAlias('recetas__producto_id__productos__id');

  $$ProductosTableProcessedTableManager get productoId {
    final $_column = $_itemColumn<int>('producto_id')!;

    final manager = $$ProductosTableTableManager(
      $_db,
      $_db.productos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $InsumosTable _insumoIdTable(_$BaseDatos db) =>
      db.insumos.createAlias('recetas__insumo_id__insumos__id');

  $$InsumosTableProcessedTableManager get insumoId {
    final $_column = $_itemColumn<int>('insumo_id')!;

    final manager = $$InsumosTableTableManager(
      $_db,
      $_db.insumos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_insumoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecetasTableFilterComposer
    extends Composer<_$BaseDatos, $RecetasTable> {
  $$RecetasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<double> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnFilters(column),
  );

  $$ProductosTableFilterComposer get productoId {
    final $$ProductosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productoId,
      referencedTable: $db.productos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductosTableFilterComposer(
            $db: $db,
            $table: $db.productos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InsumosTableFilterComposer get insumoId {
    final $$InsumosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.insumoId,
      referencedTable: $db.insumos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InsumosTableFilterComposer(
            $db: $db,
            $table: $db.insumos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecetasTableOrderingComposer
    extends Composer<_$BaseDatos, $RecetasTable> {
  $$RecetasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<double> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProductosTableOrderingComposer get productoId {
    final $$ProductosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productoId,
      referencedTable: $db.productos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductosTableOrderingComposer(
            $db: $db,
            $table: $db.productos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InsumosTableOrderingComposer get insumoId {
    final $$InsumosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.insumoId,
      referencedTable: $db.insumos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InsumosTableOrderingComposer(
            $db: $db,
            $table: $db.insumos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecetasTableAnnotationComposer
    extends Composer<_$BaseDatos, $RecetasTable> {
  $$RecetasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<double> get cantidad =>
      $composableBuilder(column: $table.cantidad, builder: (column) => column);

  $$ProductosTableAnnotationComposer get productoId {
    final $$ProductosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productoId,
      referencedTable: $db.productos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductosTableAnnotationComposer(
            $db: $db,
            $table: $db.productos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InsumosTableAnnotationComposer get insumoId {
    final $$InsumosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.insumoId,
      referencedTable: $db.insumos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InsumosTableAnnotationComposer(
            $db: $db,
            $table: $db.insumos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecetasTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $RecetasTable,
          LineaReceta,
          $$RecetasTableFilterComposer,
          $$RecetasTableOrderingComposer,
          $$RecetasTableAnnotationComposer,
          $$RecetasTableCreateCompanionBuilder,
          $$RecetasTableUpdateCompanionBuilder,
          (LineaReceta, $$RecetasTableReferences),
          LineaReceta,
          PrefetchHooks Function({bool productoId, bool insumoId})
        > {
  $$RecetasTableTableManager(_$BaseDatos db, $RecetasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecetasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecetasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecetasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> productoId = const Value.absent(),
                Value<int> insumoId = const Value.absent(),
                Value<double> cantidad = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecetasCompanion(
                productoId: productoId,
                insumoId: insumoId,
                cantidad: cantidad,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int productoId,
                required int insumoId,
                required double cantidad,
                Value<int> rowid = const Value.absent(),
              }) => RecetasCompanion.insert(
                productoId: productoId,
                insumoId: insumoId,
                cantidad: cantidad,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecetasTable, LineaReceta>(table),
                  $$RecetasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productoId = false, insumoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (productoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.productoId,
                        referencedTable: $$RecetasTableReferences
                            ._productoIdTable(db),
                        referencedColumn: $$RecetasTableReferences
                            ._productoIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (insumoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.insumoId,
                        referencedTable: $$RecetasTableReferences
                            ._insumoIdTable(db),
                        referencedColumn: $$RecetasTableReferences
                            ._insumoIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RecetasTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $RecetasTable,
      LineaReceta,
      $$RecetasTableFilterComposer,
      $$RecetasTableOrderingComposer,
      $$RecetasTableAnnotationComposer,
      $$RecetasTableCreateCompanionBuilder,
      $$RecetasTableUpdateCompanionBuilder,
      (LineaReceta, $$RecetasTableReferences),
      LineaReceta,
      PrefetchHooks Function({bool productoId, bool insumoId})
    >;
typedef $$EntradasTableCreateCompanionBuilder = EntradasCompanion Function({
  Value<int> id,
  required String proveedor,
  required int total,
  Value<String?> fotoRuta,
  required DateTime fecha,
  required int usuarioId,
});
typedef $$EntradasTableUpdateCompanionBuilder = EntradasCompanion Function({
  Value<int> id,
  Value<String> proveedor,
  Value<int> total,
  Value<String?> fotoRuta,
  Value<DateTime> fecha,
  Value<int> usuarioId,
});

final class $$EntradasTableReferences
    extends BaseReferences<_$BaseDatos, $EntradasTable, Entrada> {
  $$EntradasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsuariosTable _usuarioIdTable(_$BaseDatos db) =>
      db.usuarios.createAlias('entradas__usuario_id__usuarios__id');

  $$UsuariosTableProcessedTableManager get usuarioId {
    final $_column = $_itemColumn<int>('usuario_id')!;

    final manager = $$UsuariosTableTableManager(
      $_db,
      $_db.usuarios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_usuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MovimientosTable, List<Movimiento>>
  _movimientosRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.movimientos,
    aliasName: 'entradas__id__movimientos__entrada_id',
  );

  $$MovimientosTableProcessedTableManager get movimientosRefs {
    final manager = $$MovimientosTableTableManager(
      $_db,
      $_db.movimientos,
    ).filter((f) => f.entradaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_movimientosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EntradasTableFilterComposer
    extends Composer<_$BaseDatos, $EntradasTable> {
  $$EntradasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get proveedor => $composableBuilder(
    column: $table.proveedor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fotoRuta => $composableBuilder(
    column: $table.fotoRuta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  $$UsuariosTableFilterComposer get usuarioId {
    final $$UsuariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableFilterComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> movimientosRefs(
    Expression<bool> Function($$MovimientosTableFilterComposer f) f,
  ) {
    final $$MovimientosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.movimientos,
      getReferencedColumn: (t) => t.entradaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MovimientosTableFilterComposer(
            $db: $db,
            $table: $db.movimientos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EntradasTableOrderingComposer
    extends Composer<_$BaseDatos, $EntradasTable> {
  $$EntradasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get proveedor => $composableBuilder(
    column: $table.proveedor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fotoRuta => $composableBuilder(
    column: $table.fotoRuta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsuariosTableOrderingComposer get usuarioId {
    final $$UsuariosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableOrderingComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EntradasTableAnnotationComposer
    extends Composer<_$BaseDatos, $EntradasTable> {
  $$EntradasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get proveedor =>
      $composableBuilder(column: $table.proveedor, builder: (column) => column);

  GeneratedColumn<int> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<String> get fotoRuta =>
      $composableBuilder(column: $table.fotoRuta, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  $$UsuariosTableAnnotationComposer get usuarioId {
    final $$UsuariosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableAnnotationComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> movimientosRefs<T extends Object>(
    Expression<T> Function($$MovimientosTableAnnotationComposer a) f,
  ) {
    final $$MovimientosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.movimientos,
      getReferencedColumn: (t) => t.entradaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MovimientosTableAnnotationComposer(
            $db: $db,
            $table: $db.movimientos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EntradasTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $EntradasTable,
          Entrada,
          $$EntradasTableFilterComposer,
          $$EntradasTableOrderingComposer,
          $$EntradasTableAnnotationComposer,
          $$EntradasTableCreateCompanionBuilder,
          $$EntradasTableUpdateCompanionBuilder,
          (Entrada, $$EntradasTableReferences),
          Entrada,
          PrefetchHooks Function({bool usuarioId, bool movimientosRefs})
        > {
  $$EntradasTableTableManager(_$BaseDatos db, $EntradasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EntradasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EntradasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EntradasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> proveedor = const Value.absent(),
                Value<int> total = const Value.absent(),
                Value<String?> fotoRuta = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<int> usuarioId = const Value.absent(),
              }) => EntradasCompanion(
                id: id,
                proveedor: proveedor,
                total: total,
                fotoRuta: fotoRuta,
                fecha: fecha,
                usuarioId: usuarioId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String proveedor,
                required int total,
                Value<String?> fotoRuta = const Value.absent(),
                required DateTime fecha,
                required int usuarioId,
              }) => EntradasCompanion.insert(
                id: id,
                proveedor: proveedor,
                total: total,
                fotoRuta: fotoRuta,
                fecha: fecha,
                usuarioId: usuarioId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EntradasTable, Entrada>(table),
                  $$EntradasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({usuarioId = false, movimientosRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (movimientosRefs) db.movimientos,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (usuarioId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.usuarioId,
                            referencedTable: $$EntradasTableReferences
                                ._usuarioIdTable(db),
                            referencedColumn: $$EntradasTableReferences
                                ._usuarioIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (movimientosRefs)
                        await $_getPrefetchedDataByColumns<
                          Entrada,
                          $EntradasTable,
                          Movimiento,
                          $MovimientosTable
                        >(
                          currentTable: table,
                          referencedTable: $$EntradasTableReferences
                              ._movimientosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EntradasTableReferences(
                                db,
                                table,
                                p0,
                              ).movimientosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'entrada_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$EntradasTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $EntradasTable,
      Entrada,
      $$EntradasTableFilterComposer,
      $$EntradasTableOrderingComposer,
      $$EntradasTableAnnotationComposer,
      $$EntradasTableCreateCompanionBuilder,
      $$EntradasTableUpdateCompanionBuilder,
      (Entrada, $$EntradasTableReferences),
      Entrada,
      PrefetchHooks Function({bool usuarioId, bool movimientosRefs})
    >;
typedef $$TurnosTableCreateCompanionBuilder = TurnosCompanion Function({
  Value<int> id,
  required int numero,
  required DateTime apertura,
  Value<DateTime?> cierre,
  Value<int?> base,
  Value<int?> contado,
  Value<String?> conteo,
  Value<int?> monedas,
  Value<String?> nota,
  Value<String?> respaldo,
  Value<int?> cerradoPor,
});
typedef $$TurnosTableUpdateCompanionBuilder = TurnosCompanion Function({
  Value<int> id,
  Value<int> numero,
  Value<DateTime> apertura,
  Value<DateTime?> cierre,
  Value<int?> base,
  Value<int?> contado,
  Value<String?> conteo,
  Value<int?> monedas,
  Value<String?> nota,
  Value<String?> respaldo,
  Value<int?> cerradoPor,
});

final class $$TurnosTableReferences
    extends BaseReferences<_$BaseDatos, $TurnosTable, Turno> {
  $$TurnosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsuariosTable _cerradoPorTable(_$BaseDatos db) =>
      db.usuarios.createAlias('turnos__cerrado_por__usuarios__id');

  $$UsuariosTableProcessedTableManager? get cerradoPor {
    final $_column = $_itemColumn<int>('cerrado_por');
    if ($_column == null) return null;
    final manager = $$UsuariosTableTableManager(
      $_db,
      $_db.usuarios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cerradoPorTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$OrdenesTable, List<OrdenFila>> _ordenesRefsTable(
    _$BaseDatos db,
  ) => MultiTypedResultKey.fromTable(
    db.ordenes,
    aliasName: 'turnos__id__ordenes__turno_id',
  );

  $$OrdenesTableProcessedTableManager get ordenesRefs {
    final manager = $$OrdenesTableTableManager(
      $_db,
      $_db.ordenes,
    ).filter((f) => f.turnoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_ordenesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PagosTable, List<Pago>> _pagosRefsTable(
    _$BaseDatos db,
  ) => MultiTypedResultKey.fromTable(
    db.pagos,
    aliasName: 'turnos__id__pagos__turno_id',
  );

  $$PagosTableProcessedTableManager get pagosRefs {
    final manager = $$PagosTableTableManager(
      $_db,
      $_db.pagos,
    ).filter((f) => f.turnoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_pagosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TurnosTableFilterComposer extends Composer<_$BaseDatos, $TurnosTable> {
  $$TurnosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numero => $composableBuilder(
    column: $table.numero,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get apertura => $composableBuilder(
    column: $table.apertura,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get cierre => $composableBuilder(
    column: $table.cierre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get base => $composableBuilder(
    column: $table.base,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contado => $composableBuilder(
    column: $table.contado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conteo => $composableBuilder(
    column: $table.conteo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monedas => $composableBuilder(
    column: $table.monedas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nota => $composableBuilder(
    column: $table.nota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get respaldo => $composableBuilder(
    column: $table.respaldo,
    builder: (column) => ColumnFilters(column),
  );

  $$UsuariosTableFilterComposer get cerradoPor {
    final $$UsuariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cerradoPor,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableFilterComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> ordenesRefs(
    Expression<bool> Function($$OrdenesTableFilterComposer f) f,
  ) {
    final $$OrdenesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ordenes,
      getReferencedColumn: (t) => t.turnoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenesTableFilterComposer(
            $db: $db,
            $table: $db.ordenes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pagosRefs(
    Expression<bool> Function($$PagosTableFilterComposer f) f,
  ) {
    final $$PagosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagos,
      getReferencedColumn: (t) => t.turnoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagosTableFilterComposer(
            $db: $db,
            $table: $db.pagos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TurnosTableOrderingComposer
    extends Composer<_$BaseDatos, $TurnosTable> {
  $$TurnosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numero => $composableBuilder(
    column: $table.numero,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get apertura => $composableBuilder(
    column: $table.apertura,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get cierre => $composableBuilder(
    column: $table.cierre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get base => $composableBuilder(
    column: $table.base,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contado => $composableBuilder(
    column: $table.contado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conteo => $composableBuilder(
    column: $table.conteo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monedas => $composableBuilder(
    column: $table.monedas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nota => $composableBuilder(
    column: $table.nota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get respaldo => $composableBuilder(
    column: $table.respaldo,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsuariosTableOrderingComposer get cerradoPor {
    final $$UsuariosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cerradoPor,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableOrderingComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TurnosTableAnnotationComposer
    extends Composer<_$BaseDatos, $TurnosTable> {
  $$TurnosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get numero =>
      $composableBuilder(column: $table.numero, builder: (column) => column);

  GeneratedColumn<DateTime> get apertura =>
      $composableBuilder(column: $table.apertura, builder: (column) => column);

  GeneratedColumn<DateTime> get cierre =>
      $composableBuilder(column: $table.cierre, builder: (column) => column);

  GeneratedColumn<int> get base =>
      $composableBuilder(column: $table.base, builder: (column) => column);

  GeneratedColumn<int> get contado =>
      $composableBuilder(column: $table.contado, builder: (column) => column);

  GeneratedColumn<String> get conteo =>
      $composableBuilder(column: $table.conteo, builder: (column) => column);

  GeneratedColumn<int> get monedas =>
      $composableBuilder(column: $table.monedas, builder: (column) => column);

  GeneratedColumn<String> get nota =>
      $composableBuilder(column: $table.nota, builder: (column) => column);

  GeneratedColumn<String> get respaldo =>
      $composableBuilder(column: $table.respaldo, builder: (column) => column);

  $$UsuariosTableAnnotationComposer get cerradoPor {
    final $$UsuariosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cerradoPor,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableAnnotationComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> ordenesRefs<T extends Object>(
    Expression<T> Function($$OrdenesTableAnnotationComposer a) f,
  ) {
    final $$OrdenesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ordenes,
      getReferencedColumn: (t) => t.turnoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenesTableAnnotationComposer(
            $db: $db,
            $table: $db.ordenes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pagosRefs<T extends Object>(
    Expression<T> Function($$PagosTableAnnotationComposer a) f,
  ) {
    final $$PagosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagos,
      getReferencedColumn: (t) => t.turnoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagosTableAnnotationComposer(
            $db: $db,
            $table: $db.pagos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TurnosTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $TurnosTable,
          Turno,
          $$TurnosTableFilterComposer,
          $$TurnosTableOrderingComposer,
          $$TurnosTableAnnotationComposer,
          $$TurnosTableCreateCompanionBuilder,
          $$TurnosTableUpdateCompanionBuilder,
          (Turno, $$TurnosTableReferences),
          Turno,
          PrefetchHooks Function({
            bool cerradoPor,
            bool ordenesRefs,
            bool pagosRefs,
          })
        > {
  $$TurnosTableTableManager(_$BaseDatos db, $TurnosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TurnosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TurnosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TurnosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> numero = const Value.absent(),
                Value<DateTime> apertura = const Value.absent(),
                Value<DateTime?> cierre = const Value.absent(),
                Value<int?> base = const Value.absent(),
                Value<int?> contado = const Value.absent(),
                Value<String?> conteo = const Value.absent(),
                Value<int?> monedas = const Value.absent(),
                Value<String?> nota = const Value.absent(),
                Value<String?> respaldo = const Value.absent(),
                Value<int?> cerradoPor = const Value.absent(),
              }) => TurnosCompanion(
                id: id,
                numero: numero,
                apertura: apertura,
                cierre: cierre,
                base: base,
                contado: contado,
                conteo: conteo,
                monedas: monedas,
                nota: nota,
                respaldo: respaldo,
                cerradoPor: cerradoPor,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int numero,
                required DateTime apertura,
                Value<DateTime?> cierre = const Value.absent(),
                Value<int?> base = const Value.absent(),
                Value<int?> contado = const Value.absent(),
                Value<String?> conteo = const Value.absent(),
                Value<int?> monedas = const Value.absent(),
                Value<String?> nota = const Value.absent(),
                Value<String?> respaldo = const Value.absent(),
                Value<int?> cerradoPor = const Value.absent(),
              }) => TurnosCompanion.insert(
                id: id,
                numero: numero,
                apertura: apertura,
                cierre: cierre,
                base: base,
                contado: contado,
                conteo: conteo,
                monedas: monedas,
                nota: nota,
                respaldo: respaldo,
                cerradoPor: cerradoPor,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TurnosTable, Turno>(table),
                  $$TurnosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({cerradoPor = false, ordenesRefs = false, pagosRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (ordenesRefs) db.ordenes,
                    if (pagosRefs) db.pagos,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (cerradoPor) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.cerradoPor,
                            referencedTable: $$TurnosTableReferences
                                ._cerradoPorTable(db),
                            referencedColumn: $$TurnosTableReferences
                                ._cerradoPorTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (ordenesRefs)
                        await $_getPrefetchedDataByColumns<
                          Turno,
                          $TurnosTable,
                          OrdenFila,
                          $OrdenesTable
                        >(
                          currentTable: table,
                          referencedTable: $$TurnosTableReferences
                              ._ordenesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TurnosTableReferences(
                                db,
                                table,
                                p0,
                              ).ordenesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'turno_id',
                          typedResults: items,
                        ),
                      if (pagosRefs)
                        await $_getPrefetchedDataByColumns<
                          Turno,
                          $TurnosTable,
                          Pago,
                          $PagosTable
                        >(
                          currentTable: table,
                          referencedTable: $$TurnosTableReferences
                              ._pagosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TurnosTableReferences(db, table, p0).pagosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'turno_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TurnosTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $TurnosTable,
      Turno,
      $$TurnosTableFilterComposer,
      $$TurnosTableOrderingComposer,
      $$TurnosTableAnnotationComposer,
      $$TurnosTableCreateCompanionBuilder,
      $$TurnosTableUpdateCompanionBuilder,
      (Turno, $$TurnosTableReferences),
      Turno,
      PrefetchHooks Function({
        bool cerradoPor,
        bool ordenesRefs,
        bool pagosRefs,
      })
    >;
typedef $$OrdenesTableCreateCompanionBuilder = OrdenesCompanion Function({
  Value<int> id,
  required int numero,
  required int turnoId,
  required TipoOrden tipo,
  Value<int?> mesa,
  Value<String?> cliente,
  Value<String?> telefono,
  Value<String?> direccion,
  Value<int> valorDomicilio,
  Value<int> propina,
  Value<int?> personas,
  required int meseroId,
  Value<EstadoOrden> estado,
  Value<bool> porCobrar,
  required DateTime creada,
  Value<DateTime?> cerrada,
});
typedef $$OrdenesTableUpdateCompanionBuilder = OrdenesCompanion Function({
  Value<int> id,
  Value<int> numero,
  Value<int> turnoId,
  Value<TipoOrden> tipo,
  Value<int?> mesa,
  Value<String?> cliente,
  Value<String?> telefono,
  Value<String?> direccion,
  Value<int> valorDomicilio,
  Value<int> propina,
  Value<int?> personas,
  Value<int> meseroId,
  Value<EstadoOrden> estado,
  Value<bool> porCobrar,
  Value<DateTime> creada,
  Value<DateTime?> cerrada,
});

final class $$OrdenesTableReferences
    extends BaseReferences<_$BaseDatos, $OrdenesTable, OrdenFila> {
  $$OrdenesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TurnosTable _turnoIdTable(_$BaseDatos db) =>
      db.turnos.createAlias('ordenes__turno_id__turnos__id');

  $$TurnosTableProcessedTableManager get turnoId {
    final $_column = $_itemColumn<int>('turno_id')!;

    final manager = $$TurnosTableTableManager(
      $_db,
      $_db.turnos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_turnoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsuariosTable _meseroIdTable(_$BaseDatos db) =>
      db.usuarios.createAlias('ordenes__mesero_id__usuarios__id');

  $$UsuariosTableProcessedTableManager get meseroId {
    final $_column = $_itemColumn<int>('mesero_id')!;

    final manager = $$UsuariosTableTableManager(
      $_db,
      $_db.usuarios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_meseroIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ComandasTable, List<ComandaFila>>
  _comandasRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.comandas,
    aliasName: 'ordenes__id__comandas__orden_id',
  );

  $$ComandasTableProcessedTableManager get comandasRefs {
    final manager = $$ComandasTableTableManager(
      $_db,
      $_db.comandas,
    ).filter((f) => f.ordenId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_comandasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$OrdenItemsTable, List<ItemFila>>
  _ordenItemsRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.ordenItems,
    aliasName: 'ordenes__id__orden_items__orden_id',
  );

  $$OrdenItemsTableProcessedTableManager get ordenItemsRefs {
    final manager = $$OrdenItemsTableTableManager(
      $_db,
      $_db.ordenItems,
    ).filter((f) => f.ordenId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_ordenItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PagosTable, List<Pago>> _pagosRefsTable(
    _$BaseDatos db,
  ) => MultiTypedResultKey.fromTable(
    db.pagos,
    aliasName: 'ordenes__id__pagos__orden_id',
  );

  $$PagosTableProcessedTableManager get pagosRefs {
    final manager = $$PagosTableTableManager(
      $_db,
      $_db.pagos,
    ).filter((f) => f.ordenId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_pagosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$OrdenesTableFilterComposer
    extends Composer<_$BaseDatos, $OrdenesTable> {
  $$OrdenesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numero => $composableBuilder(
    column: $table.numero,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TipoOrden, TipoOrden, String> get tipo =>
      $composableBuilder(
        column: $table.tipo,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get mesa => $composableBuilder(
    column: $table.mesa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cliente => $composableBuilder(
    column: $table.cliente,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telefono => $composableBuilder(
    column: $table.telefono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get direccion => $composableBuilder(
    column: $table.direccion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get valorDomicilio => $composableBuilder(
    column: $table.valorDomicilio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get propina => $composableBuilder(
    column: $table.propina,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get personas => $composableBuilder(
    column: $table.personas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<EstadoOrden, EstadoOrden, String> get estado =>
      $composableBuilder(
        column: $table.estado,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<bool> get porCobrar => $composableBuilder(
    column: $table.porCobrar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creada => $composableBuilder(
    column: $table.creada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get cerrada => $composableBuilder(
    column: $table.cerrada,
    builder: (column) => ColumnFilters(column),
  );

  $$TurnosTableFilterComposer get turnoId {
    final $$TurnosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoId,
      referencedTable: $db.turnos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TurnosTableFilterComposer(
            $db: $db,
            $table: $db.turnos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableFilterComposer get meseroId {
    final $$UsuariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.meseroId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableFilterComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> comandasRefs(
    Expression<bool> Function($$ComandasTableFilterComposer f) f,
  ) {
    final $$ComandasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.comandas,
      getReferencedColumn: (t) => t.ordenId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComandasTableFilterComposer(
            $db: $db,
            $table: $db.comandas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> ordenItemsRefs(
    Expression<bool> Function($$OrdenItemsTableFilterComposer f) f,
  ) {
    final $$OrdenItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ordenItems,
      getReferencedColumn: (t) => t.ordenId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenItemsTableFilterComposer(
            $db: $db,
            $table: $db.ordenItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pagosRefs(
    Expression<bool> Function($$PagosTableFilterComposer f) f,
  ) {
    final $$PagosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagos,
      getReferencedColumn: (t) => t.ordenId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagosTableFilterComposer(
            $db: $db,
            $table: $db.pagos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OrdenesTableOrderingComposer
    extends Composer<_$BaseDatos, $OrdenesTable> {
  $$OrdenesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numero => $composableBuilder(
    column: $table.numero,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mesa => $composableBuilder(
    column: $table.mesa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cliente => $composableBuilder(
    column: $table.cliente,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telefono => $composableBuilder(
    column: $table.telefono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get direccion => $composableBuilder(
    column: $table.direccion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get valorDomicilio => $composableBuilder(
    column: $table.valorDomicilio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get propina => $composableBuilder(
    column: $table.propina,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get personas => $composableBuilder(
    column: $table.personas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get porCobrar => $composableBuilder(
    column: $table.porCobrar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creada => $composableBuilder(
    column: $table.creada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get cerrada => $composableBuilder(
    column: $table.cerrada,
    builder: (column) => ColumnOrderings(column),
  );

  $$TurnosTableOrderingComposer get turnoId {
    final $$TurnosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoId,
      referencedTable: $db.turnos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TurnosTableOrderingComposer(
            $db: $db,
            $table: $db.turnos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableOrderingComposer get meseroId {
    final $$UsuariosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.meseroId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableOrderingComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrdenesTableAnnotationComposer
    extends Composer<_$BaseDatos, $OrdenesTable> {
  $$OrdenesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get numero =>
      $composableBuilder(column: $table.numero, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoOrden, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<int> get mesa =>
      $composableBuilder(column: $table.mesa, builder: (column) => column);

  GeneratedColumn<String> get cliente =>
      $composableBuilder(column: $table.cliente, builder: (column) => column);

  GeneratedColumn<String> get telefono =>
      $composableBuilder(column: $table.telefono, builder: (column) => column);

  GeneratedColumn<String> get direccion =>
      $composableBuilder(column: $table.direccion, builder: (column) => column);

  GeneratedColumn<int> get valorDomicilio => $composableBuilder(
    column: $table.valorDomicilio,
    builder: (column) => column,
  );

  GeneratedColumn<int> get propina =>
      $composableBuilder(column: $table.propina, builder: (column) => column);

  GeneratedColumn<int> get personas =>
      $composableBuilder(column: $table.personas, builder: (column) => column);

  GeneratedColumnWithTypeConverter<EstadoOrden, String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<bool> get porCobrar =>
      $composableBuilder(column: $table.porCobrar, builder: (column) => column);

  GeneratedColumn<DateTime> get creada =>
      $composableBuilder(column: $table.creada, builder: (column) => column);

  GeneratedColumn<DateTime> get cerrada =>
      $composableBuilder(column: $table.cerrada, builder: (column) => column);

  $$TurnosTableAnnotationComposer get turnoId {
    final $$TurnosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoId,
      referencedTable: $db.turnos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TurnosTableAnnotationComposer(
            $db: $db,
            $table: $db.turnos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableAnnotationComposer get meseroId {
    final $$UsuariosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.meseroId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableAnnotationComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> comandasRefs<T extends Object>(
    Expression<T> Function($$ComandasTableAnnotationComposer a) f,
  ) {
    final $$ComandasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.comandas,
      getReferencedColumn: (t) => t.ordenId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComandasTableAnnotationComposer(
            $db: $db,
            $table: $db.comandas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> ordenItemsRefs<T extends Object>(
    Expression<T> Function($$OrdenItemsTableAnnotationComposer a) f,
  ) {
    final $$OrdenItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ordenItems,
      getReferencedColumn: (t) => t.ordenId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.ordenItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pagosRefs<T extends Object>(
    Expression<T> Function($$PagosTableAnnotationComposer a) f,
  ) {
    final $$PagosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagos,
      getReferencedColumn: (t) => t.ordenId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PagosTableAnnotationComposer(
            $db: $db,
            $table: $db.pagos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OrdenesTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $OrdenesTable,
          OrdenFila,
          $$OrdenesTableFilterComposer,
          $$OrdenesTableOrderingComposer,
          $$OrdenesTableAnnotationComposer,
          $$OrdenesTableCreateCompanionBuilder,
          $$OrdenesTableUpdateCompanionBuilder,
          (OrdenFila, $$OrdenesTableReferences),
          OrdenFila,
          PrefetchHooks Function({
            bool turnoId,
            bool meseroId,
            bool comandasRefs,
            bool ordenItemsRefs,
            bool pagosRefs,
          })
        > {
  $$OrdenesTableTableManager(_$BaseDatos db, $OrdenesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrdenesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrdenesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrdenesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> numero = const Value.absent(),
                Value<int> turnoId = const Value.absent(),
                Value<TipoOrden> tipo = const Value.absent(),
                Value<int?> mesa = const Value.absent(),
                Value<String?> cliente = const Value.absent(),
                Value<String?> telefono = const Value.absent(),
                Value<String?> direccion = const Value.absent(),
                Value<int> valorDomicilio = const Value.absent(),
                Value<int> propina = const Value.absent(),
                Value<int?> personas = const Value.absent(),
                Value<int> meseroId = const Value.absent(),
                Value<EstadoOrden> estado = const Value.absent(),
                Value<bool> porCobrar = const Value.absent(),
                Value<DateTime> creada = const Value.absent(),
                Value<DateTime?> cerrada = const Value.absent(),
              }) => OrdenesCompanion(
                id: id,
                numero: numero,
                turnoId: turnoId,
                tipo: tipo,
                mesa: mesa,
                cliente: cliente,
                telefono: telefono,
                direccion: direccion,
                valorDomicilio: valorDomicilio,
                propina: propina,
                personas: personas,
                meseroId: meseroId,
                estado: estado,
                porCobrar: porCobrar,
                creada: creada,
                cerrada: cerrada,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int numero,
                required int turnoId,
                required TipoOrden tipo,
                Value<int?> mesa = const Value.absent(),
                Value<String?> cliente = const Value.absent(),
                Value<String?> telefono = const Value.absent(),
                Value<String?> direccion = const Value.absent(),
                Value<int> valorDomicilio = const Value.absent(),
                Value<int> propina = const Value.absent(),
                Value<int?> personas = const Value.absent(),
                required int meseroId,
                Value<EstadoOrden> estado = const Value.absent(),
                Value<bool> porCobrar = const Value.absent(),
                required DateTime creada,
                Value<DateTime?> cerrada = const Value.absent(),
              }) => OrdenesCompanion.insert(
                id: id,
                numero: numero,
                turnoId: turnoId,
                tipo: tipo,
                mesa: mesa,
                cliente: cliente,
                telefono: telefono,
                direccion: direccion,
                valorDomicilio: valorDomicilio,
                propina: propina,
                personas: personas,
                meseroId: meseroId,
                estado: estado,
                porCobrar: porCobrar,
                creada: creada,
                cerrada: cerrada,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OrdenesTable, OrdenFila>(table),
                  $$OrdenesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                turnoId = false,
                meseroId = false,
                comandasRefs = false,
                ordenItemsRefs = false,
                pagosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (comandasRefs) db.comandas,
                    if (ordenItemsRefs) db.ordenItems,
                    if (pagosRefs) db.pagos,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (turnoId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.turnoId,
                            referencedTable: $$OrdenesTableReferences
                                ._turnoIdTable(db),
                            referencedColumn: $$OrdenesTableReferences
                                ._turnoIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (meseroId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.meseroId,
                            referencedTable: $$OrdenesTableReferences
                                ._meseroIdTable(db),
                            referencedColumn: $$OrdenesTableReferences
                                ._meseroIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (comandasRefs)
                        await $_getPrefetchedDataByColumns<
                          OrdenFila,
                          $OrdenesTable,
                          ComandaFila,
                          $ComandasTable
                        >(
                          currentTable: table,
                          referencedTable: $$OrdenesTableReferences
                              ._comandasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OrdenesTableReferences(
                                db,
                                table,
                                p0,
                              ).comandasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'orden_id',
                          typedResults: items,
                        ),
                      if (ordenItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          OrdenFila,
                          $OrdenesTable,
                          ItemFila,
                          $OrdenItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$OrdenesTableReferences
                              ._ordenItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OrdenesTableReferences(
                                db,
                                table,
                                p0,
                              ).ordenItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'orden_id',
                          typedResults: items,
                        ),
                      if (pagosRefs)
                        await $_getPrefetchedDataByColumns<
                          OrdenFila,
                          $OrdenesTable,
                          Pago,
                          $PagosTable
                        >(
                          currentTable: table,
                          referencedTable: $$OrdenesTableReferences
                              ._pagosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OrdenesTableReferences(db, table, p0).pagosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'orden_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$OrdenesTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $OrdenesTable,
      OrdenFila,
      $$OrdenesTableFilterComposer,
      $$OrdenesTableOrderingComposer,
      $$OrdenesTableAnnotationComposer,
      $$OrdenesTableCreateCompanionBuilder,
      $$OrdenesTableUpdateCompanionBuilder,
      (OrdenFila, $$OrdenesTableReferences),
      OrdenFila,
      PrefetchHooks Function({
        bool turnoId,
        bool meseroId,
        bool comandasRefs,
        bool ordenItemsRefs,
        bool pagosRefs,
      })
    >;
typedef $$ComandasTableCreateCompanionBuilder = ComandasCompanion Function({
  Value<int> id,
  required int ordenId,
  required int envio,
  required DateTime creada,
  Value<DateTime?> impresa,
  Value<String?> error,
  Value<DateTime?> lista,
});
typedef $$ComandasTableUpdateCompanionBuilder = ComandasCompanion Function({
  Value<int> id,
  Value<int> ordenId,
  Value<int> envio,
  Value<DateTime> creada,
  Value<DateTime?> impresa,
  Value<String?> error,
  Value<DateTime?> lista,
});

final class $$ComandasTableReferences
    extends BaseReferences<_$BaseDatos, $ComandasTable, ComandaFila> {
  $$ComandasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OrdenesTable _ordenIdTable(_$BaseDatos db) =>
      db.ordenes.createAlias('comandas__orden_id__ordenes__id');

  $$OrdenesTableProcessedTableManager get ordenId {
    final $_column = $_itemColumn<int>('orden_id')!;

    final manager = $$OrdenesTableTableManager(
      $_db,
      $_db.ordenes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ordenIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$OrdenItemsTable, List<ItemFila>>
  _ordenItemsRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.ordenItems,
    aliasName: 'comandas__id__orden_items__comanda_id',
  );

  $$OrdenItemsTableProcessedTableManager get ordenItemsRefs {
    final manager = $$OrdenItemsTableTableManager(
      $_db,
      $_db.ordenItems,
    ).filter((f) => f.comandaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_ordenItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ComandasTableFilterComposer
    extends Composer<_$BaseDatos, $ComandasTable> {
  $$ComandasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get envio => $composableBuilder(
    column: $table.envio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creada => $composableBuilder(
    column: $table.creada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get impresa => $composableBuilder(
    column: $table.impresa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get error => $composableBuilder(
    column: $table.error,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lista => $composableBuilder(
    column: $table.lista,
    builder: (column) => ColumnFilters(column),
  );

  $$OrdenesTableFilterComposer get ordenId {
    final $$OrdenesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ordenId,
      referencedTable: $db.ordenes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenesTableFilterComposer(
            $db: $db,
            $table: $db.ordenes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> ordenItemsRefs(
    Expression<bool> Function($$OrdenItemsTableFilterComposer f) f,
  ) {
    final $$OrdenItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ordenItems,
      getReferencedColumn: (t) => t.comandaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenItemsTableFilterComposer(
            $db: $db,
            $table: $db.ordenItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ComandasTableOrderingComposer
    extends Composer<_$BaseDatos, $ComandasTable> {
  $$ComandasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get envio => $composableBuilder(
    column: $table.envio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creada => $composableBuilder(
    column: $table.creada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get impresa => $composableBuilder(
    column: $table.impresa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get error => $composableBuilder(
    column: $table.error,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lista => $composableBuilder(
    column: $table.lista,
    builder: (column) => ColumnOrderings(column),
  );

  $$OrdenesTableOrderingComposer get ordenId {
    final $$OrdenesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ordenId,
      referencedTable: $db.ordenes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenesTableOrderingComposer(
            $db: $db,
            $table: $db.ordenes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComandasTableAnnotationComposer
    extends Composer<_$BaseDatos, $ComandasTable> {
  $$ComandasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get envio =>
      $composableBuilder(column: $table.envio, builder: (column) => column);

  GeneratedColumn<DateTime> get creada =>
      $composableBuilder(column: $table.creada, builder: (column) => column);

  GeneratedColumn<DateTime> get impresa =>
      $composableBuilder(column: $table.impresa, builder: (column) => column);

  GeneratedColumn<String> get error =>
      $composableBuilder(column: $table.error, builder: (column) => column);

  GeneratedColumn<DateTime> get lista =>
      $composableBuilder(column: $table.lista, builder: (column) => column);

  $$OrdenesTableAnnotationComposer get ordenId {
    final $$OrdenesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ordenId,
      referencedTable: $db.ordenes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenesTableAnnotationComposer(
            $db: $db,
            $table: $db.ordenes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> ordenItemsRefs<T extends Object>(
    Expression<T> Function($$OrdenItemsTableAnnotationComposer a) f,
  ) {
    final $$OrdenItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ordenItems,
      getReferencedColumn: (t) => t.comandaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.ordenItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ComandasTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $ComandasTable,
          ComandaFila,
          $$ComandasTableFilterComposer,
          $$ComandasTableOrderingComposer,
          $$ComandasTableAnnotationComposer,
          $$ComandasTableCreateCompanionBuilder,
          $$ComandasTableUpdateCompanionBuilder,
          (ComandaFila, $$ComandasTableReferences),
          ComandaFila,
          PrefetchHooks Function({bool ordenId, bool ordenItemsRefs})
        > {
  $$ComandasTableTableManager(_$BaseDatos db, $ComandasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ComandasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ComandasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ComandasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> ordenId = const Value.absent(),
                Value<int> envio = const Value.absent(),
                Value<DateTime> creada = const Value.absent(),
                Value<DateTime?> impresa = const Value.absent(),
                Value<String?> error = const Value.absent(),
                Value<DateTime?> lista = const Value.absent(),
              }) => ComandasCompanion(
                id: id,
                ordenId: ordenId,
                envio: envio,
                creada: creada,
                impresa: impresa,
                error: error,
                lista: lista,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int ordenId,
                required int envio,
                required DateTime creada,
                Value<DateTime?> impresa = const Value.absent(),
                Value<String?> error = const Value.absent(),
                Value<DateTime?> lista = const Value.absent(),
              }) => ComandasCompanion.insert(
                id: id,
                ordenId: ordenId,
                envio: envio,
                creada: creada,
                impresa: impresa,
                error: error,
                lista: lista,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ComandasTable, ComandaFila>(table),
                  $$ComandasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({ordenId = false, ordenItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (ordenItemsRefs) db.ordenItems],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (ordenId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.ordenId,
                        referencedTable: $$ComandasTableReferences
                            ._ordenIdTable(db),
                        referencedColumn: $$ComandasTableReferences
                            ._ordenIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (ordenItemsRefs)
                    await $_getPrefetchedDataByColumns<
                      ComandaFila,
                      $ComandasTable,
                      ItemFila,
                      $OrdenItemsTable
                    >(
                      currentTable: table,
                      referencedTable: $$ComandasTableReferences
                          ._ordenItemsRefsTable(db),
                      managerFromTypedResult: (p0) => $$ComandasTableReferences(
                        db,
                        table,
                        p0,
                      ).ordenItemsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'comanda_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ComandasTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $ComandasTable,
      ComandaFila,
      $$ComandasTableFilterComposer,
      $$ComandasTableOrderingComposer,
      $$ComandasTableAnnotationComposer,
      $$ComandasTableCreateCompanionBuilder,
      $$ComandasTableUpdateCompanionBuilder,
      (ComandaFila, $$ComandasTableReferences),
      ComandaFila,
      PrefetchHooks Function({bool ordenId, bool ordenItemsRefs})
    >;
typedef $$OrdenItemsTableCreateCompanionBuilder = OrdenItemsCompanion Function({
  Value<int> id,
  required int ordenId,
  required int productoId,
  required String nombre,
  required int precio,
  required int cantidad,
  Value<String> notas,
  Value<int?> comandaId,
  required DateTime creado,
});
typedef $$OrdenItemsTableUpdateCompanionBuilder = OrdenItemsCompanion Function({
  Value<int> id,
  Value<int> ordenId,
  Value<int> productoId,
  Value<String> nombre,
  Value<int> precio,
  Value<int> cantidad,
  Value<String> notas,
  Value<int?> comandaId,
  Value<DateTime> creado,
});

final class $$OrdenItemsTableReferences
    extends BaseReferences<_$BaseDatos, $OrdenItemsTable, ItemFila> {
  $$OrdenItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OrdenesTable _ordenIdTable(_$BaseDatos db) =>
      db.ordenes.createAlias('orden_items__orden_id__ordenes__id');

  $$OrdenesTableProcessedTableManager get ordenId {
    final $_column = $_itemColumn<int>('orden_id')!;

    final manager = $$OrdenesTableTableManager(
      $_db,
      $_db.ordenes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ordenIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProductosTable _productoIdTable(_$BaseDatos db) =>
      db.productos.createAlias('orden_items__producto_id__productos__id');

  $$ProductosTableProcessedTableManager get productoId {
    final $_column = $_itemColumn<int>('producto_id')!;

    final manager = $$ProductosTableTableManager(
      $_db,
      $_db.productos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ComandasTable _comandaIdTable(_$BaseDatos db) =>
      db.comandas.createAlias('orden_items__comanda_id__comandas__id');

  $$ComandasTableProcessedTableManager? get comandaId {
    final $_column = $_itemColumn<int>('comanda_id');
    if ($_column == null) return null;
    final manager = $$ComandasTableTableManager(
      $_db,
      $_db.comandas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_comandaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MovimientosTable, List<Movimiento>>
  _movimientosRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.movimientos,
    aliasName: 'orden_items__id__movimientos__item_id',
  );

  $$MovimientosTableProcessedTableManager get movimientosRefs {
    final manager = $$MovimientosTableTableManager(
      $_db,
      $_db.movimientos,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_movimientosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AnulacionesTable, List<Anulacion>>
  _anulacionesRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.anulaciones,
    aliasName: 'orden_items__id__anulaciones__item_id',
  );

  $$AnulacionesTableProcessedTableManager get anulacionesRefs {
    final manager = $$AnulacionesTableTableManager(
      $_db,
      $_db.anulaciones,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_anulacionesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$OrdenItemsTableFilterComposer
    extends Composer<_$BaseDatos, $OrdenItemsTable> {
  $$OrdenItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get precio => $composableBuilder(
    column: $table.precio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notas => $composableBuilder(
    column: $table.notas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creado => $composableBuilder(
    column: $table.creado,
    builder: (column) => ColumnFilters(column),
  );

  $$OrdenesTableFilterComposer get ordenId {
    final $$OrdenesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ordenId,
      referencedTable: $db.ordenes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenesTableFilterComposer(
            $db: $db,
            $table: $db.ordenes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductosTableFilterComposer get productoId {
    final $$ProductosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productoId,
      referencedTable: $db.productos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductosTableFilterComposer(
            $db: $db,
            $table: $db.productos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ComandasTableFilterComposer get comandaId {
    final $$ComandasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.comandaId,
      referencedTable: $db.comandas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComandasTableFilterComposer(
            $db: $db,
            $table: $db.comandas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> movimientosRefs(
    Expression<bool> Function($$MovimientosTableFilterComposer f) f,
  ) {
    final $$MovimientosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.movimientos,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MovimientosTableFilterComposer(
            $db: $db,
            $table: $db.movimientos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> anulacionesRefs(
    Expression<bool> Function($$AnulacionesTableFilterComposer f) f,
  ) {
    final $$AnulacionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anulaciones,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnulacionesTableFilterComposer(
            $db: $db,
            $table: $db.anulaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OrdenItemsTableOrderingComposer
    extends Composer<_$BaseDatos, $OrdenItemsTable> {
  $$OrdenItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get precio => $composableBuilder(
    column: $table.precio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notas => $composableBuilder(
    column: $table.notas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creado => $composableBuilder(
    column: $table.creado,
    builder: (column) => ColumnOrderings(column),
  );

  $$OrdenesTableOrderingComposer get ordenId {
    final $$OrdenesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ordenId,
      referencedTable: $db.ordenes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenesTableOrderingComposer(
            $db: $db,
            $table: $db.ordenes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductosTableOrderingComposer get productoId {
    final $$ProductosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productoId,
      referencedTable: $db.productos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductosTableOrderingComposer(
            $db: $db,
            $table: $db.productos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ComandasTableOrderingComposer get comandaId {
    final $$ComandasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.comandaId,
      referencedTable: $db.comandas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComandasTableOrderingComposer(
            $db: $db,
            $table: $db.comandas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrdenItemsTableAnnotationComposer
    extends Composer<_$BaseDatos, $OrdenItemsTable> {
  $$OrdenItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<int> get precio =>
      $composableBuilder(column: $table.precio, builder: (column) => column);

  GeneratedColumn<int> get cantidad =>
      $composableBuilder(column: $table.cantidad, builder: (column) => column);

  GeneratedColumn<String> get notas =>
      $composableBuilder(column: $table.notas, builder: (column) => column);

  GeneratedColumn<DateTime> get creado =>
      $composableBuilder(column: $table.creado, builder: (column) => column);

  $$OrdenesTableAnnotationComposer get ordenId {
    final $$OrdenesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ordenId,
      referencedTable: $db.ordenes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenesTableAnnotationComposer(
            $db: $db,
            $table: $db.ordenes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductosTableAnnotationComposer get productoId {
    final $$ProductosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productoId,
      referencedTable: $db.productos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductosTableAnnotationComposer(
            $db: $db,
            $table: $db.productos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ComandasTableAnnotationComposer get comandaId {
    final $$ComandasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.comandaId,
      referencedTable: $db.comandas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComandasTableAnnotationComposer(
            $db: $db,
            $table: $db.comandas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> movimientosRefs<T extends Object>(
    Expression<T> Function($$MovimientosTableAnnotationComposer a) f,
  ) {
    final $$MovimientosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.movimientos,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MovimientosTableAnnotationComposer(
            $db: $db,
            $table: $db.movimientos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> anulacionesRefs<T extends Object>(
    Expression<T> Function($$AnulacionesTableAnnotationComposer a) f,
  ) {
    final $$AnulacionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anulaciones,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnulacionesTableAnnotationComposer(
            $db: $db,
            $table: $db.anulaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OrdenItemsTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $OrdenItemsTable,
          ItemFila,
          $$OrdenItemsTableFilterComposer,
          $$OrdenItemsTableOrderingComposer,
          $$OrdenItemsTableAnnotationComposer,
          $$OrdenItemsTableCreateCompanionBuilder,
          $$OrdenItemsTableUpdateCompanionBuilder,
          (ItemFila, $$OrdenItemsTableReferences),
          ItemFila,
          PrefetchHooks Function({
            bool ordenId,
            bool productoId,
            bool comandaId,
            bool movimientosRefs,
            bool anulacionesRefs,
          })
        > {
  $$OrdenItemsTableTableManager(_$BaseDatos db, $OrdenItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrdenItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrdenItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrdenItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> ordenId = const Value.absent(),
                Value<int> productoId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<int> precio = const Value.absent(),
                Value<int> cantidad = const Value.absent(),
                Value<String> notas = const Value.absent(),
                Value<int?> comandaId = const Value.absent(),
                Value<DateTime> creado = const Value.absent(),
              }) => OrdenItemsCompanion(
                id: id,
                ordenId: ordenId,
                productoId: productoId,
                nombre: nombre,
                precio: precio,
                cantidad: cantidad,
                notas: notas,
                comandaId: comandaId,
                creado: creado,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int ordenId,
                required int productoId,
                required String nombre,
                required int precio,
                required int cantidad,
                Value<String> notas = const Value.absent(),
                Value<int?> comandaId = const Value.absent(),
                required DateTime creado,
              }) => OrdenItemsCompanion.insert(
                id: id,
                ordenId: ordenId,
                productoId: productoId,
                nombre: nombre,
                precio: precio,
                cantidad: cantidad,
                notas: notas,
                comandaId: comandaId,
                creado: creado,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OrdenItemsTable, ItemFila>(table),
                  $$OrdenItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                ordenId = false,
                productoId = false,
                comandaId = false,
                movimientosRefs = false,
                anulacionesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (movimientosRefs) db.movimientos,
                    if (anulacionesRefs) db.anulaciones,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (ordenId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.ordenId,
                            referencedTable: $$OrdenItemsTableReferences
                                ._ordenIdTable(db),
                            referencedColumn: $$OrdenItemsTableReferences
                                ._ordenIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (productoId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.productoId,
                            referencedTable: $$OrdenItemsTableReferences
                                ._productoIdTable(db),
                            referencedColumn: $$OrdenItemsTableReferences
                                ._productoIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (comandaId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.comandaId,
                            referencedTable: $$OrdenItemsTableReferences
                                ._comandaIdTable(db),
                            referencedColumn: $$OrdenItemsTableReferences
                                ._comandaIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (movimientosRefs)
                        await $_getPrefetchedDataByColumns<
                          ItemFila,
                          $OrdenItemsTable,
                          Movimiento,
                          $MovimientosTable
                        >(
                          currentTable: table,
                          referencedTable: $$OrdenItemsTableReferences
                              ._movimientosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OrdenItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).movimientosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'item_id',
                          typedResults: items,
                        ),
                      if (anulacionesRefs)
                        await $_getPrefetchedDataByColumns<
                          ItemFila,
                          $OrdenItemsTable,
                          Anulacion,
                          $AnulacionesTable
                        >(
                          currentTable: table,
                          referencedTable: $$OrdenItemsTableReferences
                              ._anulacionesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OrdenItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).anulacionesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'item_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$OrdenItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $OrdenItemsTable,
      ItemFila,
      $$OrdenItemsTableFilterComposer,
      $$OrdenItemsTableOrderingComposer,
      $$OrdenItemsTableAnnotationComposer,
      $$OrdenItemsTableCreateCompanionBuilder,
      $$OrdenItemsTableUpdateCompanionBuilder,
      (ItemFila, $$OrdenItemsTableReferences),
      ItemFila,
      PrefetchHooks Function({
        bool ordenId,
        bool productoId,
        bool comandaId,
        bool movimientosRefs,
        bool anulacionesRefs,
      })
    >;
typedef $$MovimientosTableCreateCompanionBuilder =
    MovimientosCompanion Function({
      Value<int> id,
      required int insumoId,
      required TipoMovimiento tipo,
      required double cantidad,
      Value<int?> costoUnitario,
      Value<int?> entradaId,
      Value<int?> itemId,
      Value<String?> nota,
      required DateTime fecha,
    });
typedef $$MovimientosTableUpdateCompanionBuilder =
    MovimientosCompanion Function({
      Value<int> id,
      Value<int> insumoId,
      Value<TipoMovimiento> tipo,
      Value<double> cantidad,
      Value<int?> costoUnitario,
      Value<int?> entradaId,
      Value<int?> itemId,
      Value<String?> nota,
      Value<DateTime> fecha,
    });

final class $$MovimientosTableReferences
    extends BaseReferences<_$BaseDatos, $MovimientosTable, Movimiento> {
  $$MovimientosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $InsumosTable _insumoIdTable(_$BaseDatos db) =>
      db.insumos.createAlias('movimientos__insumo_id__insumos__id');

  $$InsumosTableProcessedTableManager get insumoId {
    final $_column = $_itemColumn<int>('insumo_id')!;

    final manager = $$InsumosTableTableManager(
      $_db,
      $_db.insumos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_insumoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EntradasTable _entradaIdTable(_$BaseDatos db) =>
      db.entradas.createAlias('movimientos__entrada_id__entradas__id');

  $$EntradasTableProcessedTableManager? get entradaId {
    final $_column = $_itemColumn<int>('entrada_id');
    if ($_column == null) return null;
    final manager = $$EntradasTableTableManager(
      $_db,
      $_db.entradas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entradaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $OrdenItemsTable _itemIdTable(_$BaseDatos db) =>
      db.ordenItems.createAlias('movimientos__item_id__orden_items__id');

  $$OrdenItemsTableProcessedTableManager? get itemId {
    final $_column = $_itemColumn<int>('item_id');
    if ($_column == null) return null;
    final manager = $$OrdenItemsTableTableManager(
      $_db,
      $_db.ordenItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MovimientosTableFilterComposer
    extends Composer<_$BaseDatos, $MovimientosTable> {
  $$MovimientosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TipoMovimiento, TipoMovimiento, String>
  get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get costoUnitario => $composableBuilder(
    column: $table.costoUnitario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nota => $composableBuilder(
    column: $table.nota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  $$InsumosTableFilterComposer get insumoId {
    final $$InsumosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.insumoId,
      referencedTable: $db.insumos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InsumosTableFilterComposer(
            $db: $db,
            $table: $db.insumos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EntradasTableFilterComposer get entradaId {
    final $$EntradasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entradaId,
      referencedTable: $db.entradas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EntradasTableFilterComposer(
            $db: $db,
            $table: $db.entradas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrdenItemsTableFilterComposer get itemId {
    final $$OrdenItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.ordenItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenItemsTableFilterComposer(
            $db: $db,
            $table: $db.ordenItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MovimientosTableOrderingComposer
    extends Composer<_$BaseDatos, $MovimientosTable> {
  $$MovimientosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get costoUnitario => $composableBuilder(
    column: $table.costoUnitario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nota => $composableBuilder(
    column: $table.nota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  $$InsumosTableOrderingComposer get insumoId {
    final $$InsumosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.insumoId,
      referencedTable: $db.insumos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InsumosTableOrderingComposer(
            $db: $db,
            $table: $db.insumos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EntradasTableOrderingComposer get entradaId {
    final $$EntradasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entradaId,
      referencedTable: $db.entradas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EntradasTableOrderingComposer(
            $db: $db,
            $table: $db.entradas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrdenItemsTableOrderingComposer get itemId {
    final $$OrdenItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.ordenItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenItemsTableOrderingComposer(
            $db: $db,
            $table: $db.ordenItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MovimientosTableAnnotationComposer
    extends Composer<_$BaseDatos, $MovimientosTable> {
  $$MovimientosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoMovimiento, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<double> get cantidad =>
      $composableBuilder(column: $table.cantidad, builder: (column) => column);

  GeneratedColumn<int> get costoUnitario => $composableBuilder(
    column: $table.costoUnitario,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nota =>
      $composableBuilder(column: $table.nota, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  $$InsumosTableAnnotationComposer get insumoId {
    final $$InsumosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.insumoId,
      referencedTable: $db.insumos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InsumosTableAnnotationComposer(
            $db: $db,
            $table: $db.insumos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EntradasTableAnnotationComposer get entradaId {
    final $$EntradasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entradaId,
      referencedTable: $db.entradas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EntradasTableAnnotationComposer(
            $db: $db,
            $table: $db.entradas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrdenItemsTableAnnotationComposer get itemId {
    final $$OrdenItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.ordenItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.ordenItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MovimientosTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $MovimientosTable,
          Movimiento,
          $$MovimientosTableFilterComposer,
          $$MovimientosTableOrderingComposer,
          $$MovimientosTableAnnotationComposer,
          $$MovimientosTableCreateCompanionBuilder,
          $$MovimientosTableUpdateCompanionBuilder,
          (Movimiento, $$MovimientosTableReferences),
          Movimiento,
          PrefetchHooks Function({bool insumoId, bool entradaId, bool itemId})
        > {
  $$MovimientosTableTableManager(_$BaseDatos db, $MovimientosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MovimientosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MovimientosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MovimientosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> insumoId = const Value.absent(),
                Value<TipoMovimiento> tipo = const Value.absent(),
                Value<double> cantidad = const Value.absent(),
                Value<int?> costoUnitario = const Value.absent(),
                Value<int?> entradaId = const Value.absent(),
                Value<int?> itemId = const Value.absent(),
                Value<String?> nota = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
              }) => MovimientosCompanion(
                id: id,
                insumoId: insumoId,
                tipo: tipo,
                cantidad: cantidad,
                costoUnitario: costoUnitario,
                entradaId: entradaId,
                itemId: itemId,
                nota: nota,
                fecha: fecha,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int insumoId,
                required TipoMovimiento tipo,
                required double cantidad,
                Value<int?> costoUnitario = const Value.absent(),
                Value<int?> entradaId = const Value.absent(),
                Value<int?> itemId = const Value.absent(),
                Value<String?> nota = const Value.absent(),
                required DateTime fecha,
              }) => MovimientosCompanion.insert(
                id: id,
                insumoId: insumoId,
                tipo: tipo,
                cantidad: cantidad,
                costoUnitario: costoUnitario,
                entradaId: entradaId,
                itemId: itemId,
                nota: nota,
                fecha: fecha,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MovimientosTable, Movimiento>(table),
                  $$MovimientosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({insumoId = false, entradaId = false, itemId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (insumoId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.insumoId,
                            referencedTable: $$MovimientosTableReferences
                                ._insumoIdTable(db),
                            referencedColumn: $$MovimientosTableReferences
                                ._insumoIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (entradaId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.entradaId,
                            referencedTable: $$MovimientosTableReferences
                                ._entradaIdTable(db),
                            referencedColumn: $$MovimientosTableReferences
                                ._entradaIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (itemId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.itemId,
                            referencedTable: $$MovimientosTableReferences
                                ._itemIdTable(db),
                            referencedColumn: $$MovimientosTableReferences
                                ._itemIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$MovimientosTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $MovimientosTable,
      Movimiento,
      $$MovimientosTableFilterComposer,
      $$MovimientosTableOrderingComposer,
      $$MovimientosTableAnnotationComposer,
      $$MovimientosTableCreateCompanionBuilder,
      $$MovimientosTableUpdateCompanionBuilder,
      (Movimiento, $$MovimientosTableReferences),
      Movimiento,
      PrefetchHooks Function({bool insumoId, bool entradaId, bool itemId})
    >;
typedef $$AnulacionesTableCreateCompanionBuilder =
    AnulacionesCompanion Function({
      Value<int> id,
      required int itemId,
      required int cantidad,
      required String motivo,
      required DateTime fecha,
      required int usuarioId,
    });
typedef $$AnulacionesTableUpdateCompanionBuilder =
    AnulacionesCompanion Function({
      Value<int> id,
      Value<int> itemId,
      Value<int> cantidad,
      Value<String> motivo,
      Value<DateTime> fecha,
      Value<int> usuarioId,
    });

final class $$AnulacionesTableReferences
    extends BaseReferences<_$BaseDatos, $AnulacionesTable, Anulacion> {
  $$AnulacionesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OrdenItemsTable _itemIdTable(_$BaseDatos db) =>
      db.ordenItems.createAlias('anulaciones__item_id__orden_items__id');

  $$OrdenItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<int>('item_id')!;

    final manager = $$OrdenItemsTableTableManager(
      $_db,
      $_db.ordenItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsuariosTable _usuarioIdTable(_$BaseDatos db) =>
      db.usuarios.createAlias('anulaciones__usuario_id__usuarios__id');

  $$UsuariosTableProcessedTableManager get usuarioId {
    final $_column = $_itemColumn<int>('usuario_id')!;

    final manager = $$UsuariosTableTableManager(
      $_db,
      $_db.usuarios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_usuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AnulacionesTableFilterComposer
    extends Composer<_$BaseDatos, $AnulacionesTable> {
  $$AnulacionesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  $$OrdenItemsTableFilterComposer get itemId {
    final $$OrdenItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.ordenItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenItemsTableFilterComposer(
            $db: $db,
            $table: $db.ordenItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableFilterComposer get usuarioId {
    final $$UsuariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableFilterComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnulacionesTableOrderingComposer
    extends Composer<_$BaseDatos, $AnulacionesTable> {
  $$AnulacionesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  $$OrdenItemsTableOrderingComposer get itemId {
    final $$OrdenItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.ordenItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenItemsTableOrderingComposer(
            $db: $db,
            $table: $db.ordenItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableOrderingComposer get usuarioId {
    final $$UsuariosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableOrderingComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnulacionesTableAnnotationComposer
    extends Composer<_$BaseDatos, $AnulacionesTable> {
  $$AnulacionesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get cantidad =>
      $composableBuilder(column: $table.cantidad, builder: (column) => column);

  GeneratedColumn<String> get motivo =>
      $composableBuilder(column: $table.motivo, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  $$OrdenItemsTableAnnotationComposer get itemId {
    final $$OrdenItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.ordenItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.ordenItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableAnnotationComposer get usuarioId {
    final $$UsuariosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableAnnotationComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnulacionesTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $AnulacionesTable,
          Anulacion,
          $$AnulacionesTableFilterComposer,
          $$AnulacionesTableOrderingComposer,
          $$AnulacionesTableAnnotationComposer,
          $$AnulacionesTableCreateCompanionBuilder,
          $$AnulacionesTableUpdateCompanionBuilder,
          (Anulacion, $$AnulacionesTableReferences),
          Anulacion,
          PrefetchHooks Function({bool itemId, bool usuarioId})
        > {
  $$AnulacionesTableTableManager(_$BaseDatos db, $AnulacionesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnulacionesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnulacionesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnulacionesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> itemId = const Value.absent(),
                Value<int> cantidad = const Value.absent(),
                Value<String> motivo = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<int> usuarioId = const Value.absent(),
              }) => AnulacionesCompanion(
                id: id,
                itemId: itemId,
                cantidad: cantidad,
                motivo: motivo,
                fecha: fecha,
                usuarioId: usuarioId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int itemId,
                required int cantidad,
                required String motivo,
                required DateTime fecha,
                required int usuarioId,
              }) => AnulacionesCompanion.insert(
                id: id,
                itemId: itemId,
                cantidad: cantidad,
                motivo: motivo,
                fecha: fecha,
                usuarioId: usuarioId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AnulacionesTable, Anulacion>(table),
                  $$AnulacionesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({itemId = false, usuarioId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (itemId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.itemId,
                        referencedTable: $$AnulacionesTableReferences
                            ._itemIdTable(db),
                        referencedColumn: $$AnulacionesTableReferences
                            ._itemIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (usuarioId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.usuarioId,
                        referencedTable: $$AnulacionesTableReferences
                            ._usuarioIdTable(db),
                        referencedColumn: $$AnulacionesTableReferences
                            ._usuarioIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AnulacionesTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $AnulacionesTable,
      Anulacion,
      $$AnulacionesTableFilterComposer,
      $$AnulacionesTableOrderingComposer,
      $$AnulacionesTableAnnotationComposer,
      $$AnulacionesTableCreateCompanionBuilder,
      $$AnulacionesTableUpdateCompanionBuilder,
      (Anulacion, $$AnulacionesTableReferences),
      Anulacion,
      PrefetchHooks Function({bool itemId, bool usuarioId})
    >;
typedef $$PagosTableCreateCompanionBuilder = PagosCompanion Function({
  Value<int> id,
  required int ordenId,
  required int turnoId,
  required MetodoPago metodo,
  required int monto,
  Value<int?> recibido,
  Value<int?> cambio,
  Value<String?> referencia,
  Value<String?> fotoRuta,
  required DateTime fecha,
  required int usuarioId,
});
typedef $$PagosTableUpdateCompanionBuilder = PagosCompanion Function({
  Value<int> id,
  Value<int> ordenId,
  Value<int> turnoId,
  Value<MetodoPago> metodo,
  Value<int> monto,
  Value<int?> recibido,
  Value<int?> cambio,
  Value<String?> referencia,
  Value<String?> fotoRuta,
  Value<DateTime> fecha,
  Value<int> usuarioId,
});

final class $$PagosTableReferences
    extends BaseReferences<_$BaseDatos, $PagosTable, Pago> {
  $$PagosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OrdenesTable _ordenIdTable(_$BaseDatos db) =>
      db.ordenes.createAlias('pagos__orden_id__ordenes__id');

  $$OrdenesTableProcessedTableManager get ordenId {
    final $_column = $_itemColumn<int>('orden_id')!;

    final manager = $$OrdenesTableTableManager(
      $_db,
      $_db.ordenes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ordenIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TurnosTable _turnoIdTable(_$BaseDatos db) =>
      db.turnos.createAlias('pagos__turno_id__turnos__id');

  $$TurnosTableProcessedTableManager get turnoId {
    final $_column = $_itemColumn<int>('turno_id')!;

    final manager = $$TurnosTableTableManager(
      $_db,
      $_db.turnos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_turnoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsuariosTable _usuarioIdTable(_$BaseDatos db) =>
      db.usuarios.createAlias('pagos__usuario_id__usuarios__id');

  $$UsuariosTableProcessedTableManager get usuarioId {
    final $_column = $_itemColumn<int>('usuario_id')!;

    final manager = $$UsuariosTableTableManager(
      $_db,
      $_db.usuarios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_usuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PagosTableFilterComposer extends Composer<_$BaseDatos, $PagosTable> {
  $$PagosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<MetodoPago, MetodoPago, String> get metodo =>
      $composableBuilder(
        column: $table.metodo,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get monto => $composableBuilder(
    column: $table.monto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recibido => $composableBuilder(
    column: $table.recibido,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cambio => $composableBuilder(
    column: $table.cambio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referencia => $composableBuilder(
    column: $table.referencia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fotoRuta => $composableBuilder(
    column: $table.fotoRuta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  $$OrdenesTableFilterComposer get ordenId {
    final $$OrdenesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ordenId,
      referencedTable: $db.ordenes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenesTableFilterComposer(
            $db: $db,
            $table: $db.ordenes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TurnosTableFilterComposer get turnoId {
    final $$TurnosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoId,
      referencedTable: $db.turnos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TurnosTableFilterComposer(
            $db: $db,
            $table: $db.turnos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableFilterComposer get usuarioId {
    final $$UsuariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableFilterComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PagosTableOrderingComposer extends Composer<_$BaseDatos, $PagosTable> {
  $$PagosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metodo => $composableBuilder(
    column: $table.metodo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monto => $composableBuilder(
    column: $table.monto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recibido => $composableBuilder(
    column: $table.recibido,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cambio => $composableBuilder(
    column: $table.cambio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referencia => $composableBuilder(
    column: $table.referencia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fotoRuta => $composableBuilder(
    column: $table.fotoRuta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  $$OrdenesTableOrderingComposer get ordenId {
    final $$OrdenesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ordenId,
      referencedTable: $db.ordenes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenesTableOrderingComposer(
            $db: $db,
            $table: $db.ordenes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TurnosTableOrderingComposer get turnoId {
    final $$TurnosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoId,
      referencedTable: $db.turnos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TurnosTableOrderingComposer(
            $db: $db,
            $table: $db.turnos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableOrderingComposer get usuarioId {
    final $$UsuariosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableOrderingComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PagosTableAnnotationComposer
    extends Composer<_$BaseDatos, $PagosTable> {
  $$PagosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<MetodoPago, String> get metodo =>
      $composableBuilder(column: $table.metodo, builder: (column) => column);

  GeneratedColumn<int> get monto =>
      $composableBuilder(column: $table.monto, builder: (column) => column);

  GeneratedColumn<int> get recibido =>
      $composableBuilder(column: $table.recibido, builder: (column) => column);

  GeneratedColumn<int> get cambio =>
      $composableBuilder(column: $table.cambio, builder: (column) => column);

  GeneratedColumn<String> get referencia => $composableBuilder(
    column: $table.referencia,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fotoRuta =>
      $composableBuilder(column: $table.fotoRuta, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  $$OrdenesTableAnnotationComposer get ordenId {
    final $$OrdenesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ordenId,
      referencedTable: $db.ordenes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdenesTableAnnotationComposer(
            $db: $db,
            $table: $db.ordenes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TurnosTableAnnotationComposer get turnoId {
    final $$TurnosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoId,
      referencedTable: $db.turnos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TurnosTableAnnotationComposer(
            $db: $db,
            $table: $db.turnos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsuariosTableAnnotationComposer get usuarioId {
    final $$UsuariosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableAnnotationComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PagosTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $PagosTable,
          Pago,
          $$PagosTableFilterComposer,
          $$PagosTableOrderingComposer,
          $$PagosTableAnnotationComposer,
          $$PagosTableCreateCompanionBuilder,
          $$PagosTableUpdateCompanionBuilder,
          (Pago, $$PagosTableReferences),
          Pago,
          PrefetchHooks Function({bool ordenId, bool turnoId, bool usuarioId})
        > {
  $$PagosTableTableManager(_$BaseDatos db, $PagosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PagosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PagosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PagosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> ordenId = const Value.absent(),
                Value<int> turnoId = const Value.absent(),
                Value<MetodoPago> metodo = const Value.absent(),
                Value<int> monto = const Value.absent(),
                Value<int?> recibido = const Value.absent(),
                Value<int?> cambio = const Value.absent(),
                Value<String?> referencia = const Value.absent(),
                Value<String?> fotoRuta = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<int> usuarioId = const Value.absent(),
              }) => PagosCompanion(
                id: id,
                ordenId: ordenId,
                turnoId: turnoId,
                metodo: metodo,
                monto: monto,
                recibido: recibido,
                cambio: cambio,
                referencia: referencia,
                fotoRuta: fotoRuta,
                fecha: fecha,
                usuarioId: usuarioId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int ordenId,
                required int turnoId,
                required MetodoPago metodo,
                required int monto,
                Value<int?> recibido = const Value.absent(),
                Value<int?> cambio = const Value.absent(),
                Value<String?> referencia = const Value.absent(),
                Value<String?> fotoRuta = const Value.absent(),
                required DateTime fecha,
                required int usuarioId,
              }) => PagosCompanion.insert(
                id: id,
                ordenId: ordenId,
                turnoId: turnoId,
                metodo: metodo,
                monto: monto,
                recibido: recibido,
                cambio: cambio,
                referencia: referencia,
                fotoRuta: fotoRuta,
                fecha: fecha,
                usuarioId: usuarioId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PagosTable, Pago>(table),
                  $$PagosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({ordenId = false, turnoId = false, usuarioId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (ordenId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.ordenId,
                            referencedTable: $$PagosTableReferences
                                ._ordenIdTable(db),
                            referencedColumn: $$PagosTableReferences
                                ._ordenIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (turnoId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.turnoId,
                            referencedTable: $$PagosTableReferences
                                ._turnoIdTable(db),
                            referencedColumn: $$PagosTableReferences
                                ._turnoIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (usuarioId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.usuarioId,
                            referencedTable: $$PagosTableReferences
                                ._usuarioIdTable(db),
                            referencedColumn: $$PagosTableReferences
                                ._usuarioIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$PagosTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $PagosTable,
      Pago,
      $$PagosTableFilterComposer,
      $$PagosTableOrderingComposer,
      $$PagosTableAnnotationComposer,
      $$PagosTableCreateCompanionBuilder,
      $$PagosTableUpdateCompanionBuilder,
      (Pago, $$PagosTableReferences),
      Pago,
      PrefetchHooks Function({bool ordenId, bool turnoId, bool usuarioId})
    >;

class $BaseDatosManager {
  final _$BaseDatos _db;
  $BaseDatosManager(this._db);
  $$UsuariosTableTableManager get usuarios =>
      $$UsuariosTableTableManager(_db, _db.usuarios);
  $$AjustesTableTableManager get ajustes =>
      $$AjustesTableTableManager(_db, _db.ajustes);
  $$CategoriasTableTableManager get categorias =>
      $$CategoriasTableTableManager(_db, _db.categorias);
  $$ProductosTableTableManager get productos =>
      $$ProductosTableTableManager(_db, _db.productos);
  $$InsumosTableTableManager get insumos =>
      $$InsumosTableTableManager(_db, _db.insumos);
  $$RecetasTableTableManager get recetas =>
      $$RecetasTableTableManager(_db, _db.recetas);
  $$EntradasTableTableManager get entradas =>
      $$EntradasTableTableManager(_db, _db.entradas);
  $$TurnosTableTableManager get turnos =>
      $$TurnosTableTableManager(_db, _db.turnos);
  $$OrdenesTableTableManager get ordenes =>
      $$OrdenesTableTableManager(_db, _db.ordenes);
  $$ComandasTableTableManager get comandas =>
      $$ComandasTableTableManager(_db, _db.comandas);
  $$OrdenItemsTableTableManager get ordenItems =>
      $$OrdenItemsTableTableManager(_db, _db.ordenItems);
  $$MovimientosTableTableManager get movimientos =>
      $$MovimientosTableTableManager(_db, _db.movimientos);
  $$AnulacionesTableTableManager get anulaciones =>
      $$AnulacionesTableTableManager(_db, _db.anulaciones);
  $$PagosTableTableManager get pagos =>
      $$PagosTableTableManager(_db, _db.pagos);
}
