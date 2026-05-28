// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UserTableTable extends UserTable
    with TableInfo<$UserTableTable, UserTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _passwordMeta = const VerificationMeta(
    'password',
  );
  @override
  late final GeneratedColumn<String> password = GeneratedColumn<String>(
    'password',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tokoIdMeta = const VerificationMeta('tokoId');
  @override
  late final GeneratedColumn<int> tokoId = GeneratedColumn<int>(
    'toko_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    username,
    password,
    role,
    nama,
    email,
    tokoId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    }
    if (data.containsKey('password')) {
      context.handle(
        _passwordMeta,
        password.isAcceptableOrUnknown(data['password']!, _passwordMeta),
      );
    } else if (isInserting) {
      context.missing(_passwordMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('toko_id')) {
      context.handle(
        _tokoIdMeta,
        tokoId.isAcceptableOrUnknown(data['toko_id']!, _tokoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tokoIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      ),
      password: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      tokoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}toko_id'],
      )!,
    );
  }

  @override
  $UserTableTable createAlias(String alias) {
    return $UserTableTable(attachedDatabase, alias);
  }
}

class UserTableData extends DataClass implements Insertable<UserTableData> {
  final int id;
  final String? username;
  final String password;
  final String role;
  final String? nama;
  final String? email;
  final int tokoId;
  const UserTableData({
    required this.id,
    this.username,
    required this.password,
    required this.role,
    this.nama,
    this.email,
    required this.tokoId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || username != null) {
      map['username'] = Variable<String>(username);
    }
    map['password'] = Variable<String>(password);
    map['role'] = Variable<String>(role);
    if (!nullToAbsent || nama != null) {
      map['nama'] = Variable<String>(nama);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    map['toko_id'] = Variable<int>(tokoId);
    return map;
  }

  UserTableCompanion toCompanion(bool nullToAbsent) {
    return UserTableCompanion(
      id: Value(id),
      username: username == null && nullToAbsent
          ? const Value.absent()
          : Value(username),
      password: Value(password),
      role: Value(role),
      nama: nama == null && nullToAbsent ? const Value.absent() : Value(nama),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      tokoId: Value(tokoId),
    );
  }

  factory UserTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserTableData(
      id: serializer.fromJson<int>(json['id']),
      username: serializer.fromJson<String?>(json['username']),
      password: serializer.fromJson<String>(json['password']),
      role: serializer.fromJson<String>(json['role']),
      nama: serializer.fromJson<String?>(json['nama']),
      email: serializer.fromJson<String?>(json['email']),
      tokoId: serializer.fromJson<int>(json['tokoId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'username': serializer.toJson<String?>(username),
      'password': serializer.toJson<String>(password),
      'role': serializer.toJson<String>(role),
      'nama': serializer.toJson<String?>(nama),
      'email': serializer.toJson<String?>(email),
      'tokoId': serializer.toJson<int>(tokoId),
    };
  }

  UserTableData copyWith({
    int? id,
    Value<String?> username = const Value.absent(),
    String? password,
    String? role,
    Value<String?> nama = const Value.absent(),
    Value<String?> email = const Value.absent(),
    int? tokoId,
  }) => UserTableData(
    id: id ?? this.id,
    username: username.present ? username.value : this.username,
    password: password ?? this.password,
    role: role ?? this.role,
    nama: nama.present ? nama.value : this.nama,
    email: email.present ? email.value : this.email,
    tokoId: tokoId ?? this.tokoId,
  );
  UserTableData copyWithCompanion(UserTableCompanion data) {
    return UserTableData(
      id: data.id.present ? data.id.value : this.id,
      username: data.username.present ? data.username.value : this.username,
      password: data.password.present ? data.password.value : this.password,
      role: data.role.present ? data.role.value : this.role,
      nama: data.nama.present ? data.nama.value : this.nama,
      email: data.email.present ? data.email.value : this.email,
      tokoId: data.tokoId.present ? data.tokoId.value : this.tokoId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserTableData(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('role: $role, ')
          ..write('nama: $nama, ')
          ..write('email: $email, ')
          ..write('tokoId: $tokoId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, username, password, role, nama, email, tokoId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserTableData &&
          other.id == this.id &&
          other.username == this.username &&
          other.password == this.password &&
          other.role == this.role &&
          other.nama == this.nama &&
          other.email == this.email &&
          other.tokoId == this.tokoId);
}

class UserTableCompanion extends UpdateCompanion<UserTableData> {
  final Value<int> id;
  final Value<String?> username;
  final Value<String> password;
  final Value<String> role;
  final Value<String?> nama;
  final Value<String?> email;
  final Value<int> tokoId;
  const UserTableCompanion({
    this.id = const Value.absent(),
    this.username = const Value.absent(),
    this.password = const Value.absent(),
    this.role = const Value.absent(),
    this.nama = const Value.absent(),
    this.email = const Value.absent(),
    this.tokoId = const Value.absent(),
  });
  UserTableCompanion.insert({
    this.id = const Value.absent(),
    this.username = const Value.absent(),
    required String password,
    required String role,
    this.nama = const Value.absent(),
    this.email = const Value.absent(),
    required int tokoId,
  }) : password = Value(password),
       role = Value(role),
       tokoId = Value(tokoId);
  static Insertable<UserTableData> custom({
    Expression<int>? id,
    Expression<String>? username,
    Expression<String>? password,
    Expression<String>? role,
    Expression<String>? nama,
    Expression<String>? email,
    Expression<int>? tokoId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (username != null) 'username': username,
      if (password != null) 'password': password,
      if (role != null) 'role': role,
      if (nama != null) 'nama': nama,
      if (email != null) 'email': email,
      if (tokoId != null) 'toko_id': tokoId,
    });
  }

  UserTableCompanion copyWith({
    Value<int>? id,
    Value<String?>? username,
    Value<String>? password,
    Value<String>? role,
    Value<String?>? nama,
    Value<String?>? email,
    Value<int>? tokoId,
  }) {
    return UserTableCompanion(
      id: id ?? this.id,
      username: username ?? this.username,
      password: password ?? this.password,
      role: role ?? this.role,
      nama: nama ?? this.nama,
      email: email ?? this.email,
      tokoId: tokoId ?? this.tokoId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (password.present) {
      map['password'] = Variable<String>(password.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (tokoId.present) {
      map['toko_id'] = Variable<int>(tokoId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserTableCompanion(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('role: $role, ')
          ..write('nama: $nama, ')
          ..write('email: $email, ')
          ..write('tokoId: $tokoId')
          ..write(')'))
        .toString();
  }
}

class $TokoTableTable extends TokoTable
    with TableInfo<$TokoTableTable, TokoTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TokoTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _alamatMeta = const VerificationMeta('alamat');
  @override
  late final GeneratedColumn<String> alamat = GeneratedColumn<String>(
    'alamat',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stokMinimumGlobalMeta = const VerificationMeta(
    'stokMinimumGlobal',
  );
  @override
  late final GeneratedColumn<int> stokMinimumGlobal = GeneratedColumn<int>(
    'stok_minimum_global',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nama,
    alamat,
    stokMinimumGlobal,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'toko_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<TokoTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('alamat')) {
      context.handle(
        _alamatMeta,
        alamat.isAcceptableOrUnknown(data['alamat']!, _alamatMeta),
      );
    }
    if (data.containsKey('stok_minimum_global')) {
      context.handle(
        _stokMinimumGlobalMeta,
        stokMinimumGlobal.isAcceptableOrUnknown(
          data['stok_minimum_global']!,
          _stokMinimumGlobalMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TokoTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TokoTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      alamat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alamat'],
      ),
      stokMinimumGlobal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stok_minimum_global'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TokoTableTable createAlias(String alias) {
    return $TokoTableTable(attachedDatabase, alias);
  }
}

class TokoTableData extends DataClass implements Insertable<TokoTableData> {
  final int id;
  final String nama;
  final String? alamat;
  final int stokMinimumGlobal;
  final DateTime createdAt;
  final DateTime updatedAt;
  const TokoTableData({
    required this.id,
    required this.nama,
    this.alamat,
    required this.stokMinimumGlobal,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nama'] = Variable<String>(nama);
    if (!nullToAbsent || alamat != null) {
      map['alamat'] = Variable<String>(alamat);
    }
    map['stok_minimum_global'] = Variable<int>(stokMinimumGlobal);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TokoTableCompanion toCompanion(bool nullToAbsent) {
    return TokoTableCompanion(
      id: Value(id),
      nama: Value(nama),
      alamat: alamat == null && nullToAbsent
          ? const Value.absent()
          : Value(alamat),
      stokMinimumGlobal: Value(stokMinimumGlobal),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory TokoTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TokoTableData(
      id: serializer.fromJson<int>(json['id']),
      nama: serializer.fromJson<String>(json['nama']),
      alamat: serializer.fromJson<String?>(json['alamat']),
      stokMinimumGlobal: serializer.fromJson<int>(json['stokMinimumGlobal']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nama': serializer.toJson<String>(nama),
      'alamat': serializer.toJson<String?>(alamat),
      'stokMinimumGlobal': serializer.toJson<int>(stokMinimumGlobal),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TokoTableData copyWith({
    int? id,
    String? nama,
    Value<String?> alamat = const Value.absent(),
    int? stokMinimumGlobal,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => TokoTableData(
    id: id ?? this.id,
    nama: nama ?? this.nama,
    alamat: alamat.present ? alamat.value : this.alamat,
    stokMinimumGlobal: stokMinimumGlobal ?? this.stokMinimumGlobal,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TokoTableData copyWithCompanion(TokoTableCompanion data) {
    return TokoTableData(
      id: data.id.present ? data.id.value : this.id,
      nama: data.nama.present ? data.nama.value : this.nama,
      alamat: data.alamat.present ? data.alamat.value : this.alamat,
      stokMinimumGlobal: data.stokMinimumGlobal.present
          ? data.stokMinimumGlobal.value
          : this.stokMinimumGlobal,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TokoTableData(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('alamat: $alamat, ')
          ..write('stokMinimumGlobal: $stokMinimumGlobal, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nama, alamat, stokMinimumGlobal, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TokoTableData &&
          other.id == this.id &&
          other.nama == this.nama &&
          other.alamat == this.alamat &&
          other.stokMinimumGlobal == this.stokMinimumGlobal &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TokoTableCompanion extends UpdateCompanion<TokoTableData> {
  final Value<int> id;
  final Value<String> nama;
  final Value<String?> alamat;
  final Value<int> stokMinimumGlobal;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const TokoTableCompanion({
    this.id = const Value.absent(),
    this.nama = const Value.absent(),
    this.alamat = const Value.absent(),
    this.stokMinimumGlobal = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  TokoTableCompanion.insert({
    this.id = const Value.absent(),
    required String nama,
    this.alamat = const Value.absent(),
    this.stokMinimumGlobal = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : nama = Value(nama),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<TokoTableData> custom({
    Expression<int>? id,
    Expression<String>? nama,
    Expression<String>? alamat,
    Expression<int>? stokMinimumGlobal,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nama != null) 'nama': nama,
      if (alamat != null) 'alamat': alamat,
      if (stokMinimumGlobal != null) 'stok_minimum_global': stokMinimumGlobal,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  TokoTableCompanion copyWith({
    Value<int>? id,
    Value<String>? nama,
    Value<String?>? alamat,
    Value<int>? stokMinimumGlobal,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return TokoTableCompanion(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      alamat: alamat ?? this.alamat,
      stokMinimumGlobal: stokMinimumGlobal ?? this.stokMinimumGlobal,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (alamat.present) {
      map['alamat'] = Variable<String>(alamat.value);
    }
    if (stokMinimumGlobal.present) {
      map['stok_minimum_global'] = Variable<int>(stokMinimumGlobal.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TokoTableCompanion(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('alamat: $alamat, ')
          ..write('stokMinimumGlobal: $stokMinimumGlobal, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $KategoriTableTable extends KategoriTable
    with TableInfo<$KategoriTableTable, KategoriTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KategoriTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nama, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kategori_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<KategoriTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  KategoriTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KategoriTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $KategoriTableTable createAlias(String alias) {
    return $KategoriTableTable(attachedDatabase, alias);
  }
}

class KategoriTableData extends DataClass
    implements Insertable<KategoriTableData> {
  final int id;
  final String nama;
  final DateTime createdAt;
  final DateTime updatedAt;
  const KategoriTableData({
    required this.id,
    required this.nama,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nama'] = Variable<String>(nama);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  KategoriTableCompanion toCompanion(bool nullToAbsent) {
    return KategoriTableCompanion(
      id: Value(id),
      nama: Value(nama),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory KategoriTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KategoriTableData(
      id: serializer.fromJson<int>(json['id']),
      nama: serializer.fromJson<String>(json['nama']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nama': serializer.toJson<String>(nama),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  KategoriTableData copyWith({
    int? id,
    String? nama,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => KategoriTableData(
    id: id ?? this.id,
    nama: nama ?? this.nama,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  KategoriTableData copyWithCompanion(KategoriTableCompanion data) {
    return KategoriTableData(
      id: data.id.present ? data.id.value : this.id,
      nama: data.nama.present ? data.nama.value : this.nama,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KategoriTableData(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nama, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KategoriTableData &&
          other.id == this.id &&
          other.nama == this.nama &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class KategoriTableCompanion extends UpdateCompanion<KategoriTableData> {
  final Value<int> id;
  final Value<String> nama;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const KategoriTableCompanion({
    this.id = const Value.absent(),
    this.nama = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  KategoriTableCompanion.insert({
    this.id = const Value.absent(),
    required String nama,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : nama = Value(nama),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<KategoriTableData> custom({
    Expression<int>? id,
    Expression<String>? nama,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nama != null) 'nama': nama,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  KategoriTableCompanion copyWith({
    Value<int>? id,
    Value<String>? nama,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return KategoriTableCompanion(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KategoriTableCompanion(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ProdukTableTable extends ProdukTable
    with TableInfo<$ProdukTableTable, ProdukTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProdukTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _kodeMeta = const VerificationMeta('kode');
  @override
  late final GeneratedColumn<String> kode = GeneratedColumn<String>(
    'kode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaJualMeta = const VerificationMeta(
    'hargaJual',
  );
  @override
  late final GeneratedColumn<double> hargaJual = GeneratedColumn<double>(
    'harga_jual',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaBeliMeta = const VerificationMeta(
    'hargaBeli',
  );
  @override
  late final GeneratedColumn<double> hargaBeli = GeneratedColumn<double>(
    'harga_beli',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stokMeta = const VerificationMeta('stok');
  @override
  late final GeneratedColumn<int> stok = GeneratedColumn<int>(
    'stok',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stokMinimumMeta = const VerificationMeta(
    'stokMinimum',
  );
  @override
  late final GeneratedColumn<int> stokMinimum = GeneratedColumn<int>(
    'stok_minimum',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kategoriIdMeta = const VerificationMeta(
    'kategoriId',
  );
  @override
  late final GeneratedColumn<int> kategoriId = GeneratedColumn<int>(
    'kategori_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES kategori_table (id)',
    ),
  );
  static const VerificationMeta _deskripsiMeta = const VerificationMeta(
    'deskripsi',
  );
  @override
  late final GeneratedColumn<String> deskripsi = GeneratedColumn<String>(
    'deskripsi',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kode,
    nama,
    hargaJual,
    hargaBeli,
    stok,
    stokMinimum,
    kategoriId,
    deskripsi,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'produk_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProdukTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('kode')) {
      context.handle(
        _kodeMeta,
        kode.isAcceptableOrUnknown(data['kode']!, _kodeMeta),
      );
    } else if (isInserting) {
      context.missing(_kodeMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('harga_jual')) {
      context.handle(
        _hargaJualMeta,
        hargaJual.isAcceptableOrUnknown(data['harga_jual']!, _hargaJualMeta),
      );
    } else if (isInserting) {
      context.missing(_hargaJualMeta);
    }
    if (data.containsKey('harga_beli')) {
      context.handle(
        _hargaBeliMeta,
        hargaBeli.isAcceptableOrUnknown(data['harga_beli']!, _hargaBeliMeta),
      );
    } else if (isInserting) {
      context.missing(_hargaBeliMeta);
    }
    if (data.containsKey('stok')) {
      context.handle(
        _stokMeta,
        stok.isAcceptableOrUnknown(data['stok']!, _stokMeta),
      );
    } else if (isInserting) {
      context.missing(_stokMeta);
    }
    if (data.containsKey('stok_minimum')) {
      context.handle(
        _stokMinimumMeta,
        stokMinimum.isAcceptableOrUnknown(
          data['stok_minimum']!,
          _stokMinimumMeta,
        ),
      );
    }
    if (data.containsKey('kategori_id')) {
      context.handle(
        _kategoriIdMeta,
        kategoriId.isAcceptableOrUnknown(data['kategori_id']!, _kategoriIdMeta),
      );
    }
    if (data.containsKey('deskripsi')) {
      context.handle(
        _deskripsiMeta,
        deskripsi.isAcceptableOrUnknown(data['deskripsi']!, _deskripsiMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProdukTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProdukTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      kode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kode'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      hargaJual: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}harga_jual'],
      )!,
      hargaBeli: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}harga_beli'],
      )!,
      stok: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stok'],
      )!,
      stokMinimum: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stok_minimum'],
      ),
      kategoriId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kategori_id'],
      ),
      deskripsi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deskripsi'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProdukTableTable createAlias(String alias) {
    return $ProdukTableTable(attachedDatabase, alias);
  }
}

class ProdukTableData extends DataClass implements Insertable<ProdukTableData> {
  final int id;
  final String kode;
  final String nama;
  final double hargaJual;
  final double hargaBeli;
  final int stok;
  final int? stokMinimum;
  final int? kategoriId;
  final String? deskripsi;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ProdukTableData({
    required this.id,
    required this.kode,
    required this.nama,
    required this.hargaJual,
    required this.hargaBeli,
    required this.stok,
    this.stokMinimum,
    this.kategoriId,
    this.deskripsi,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['kode'] = Variable<String>(kode);
    map['nama'] = Variable<String>(nama);
    map['harga_jual'] = Variable<double>(hargaJual);
    map['harga_beli'] = Variable<double>(hargaBeli);
    map['stok'] = Variable<int>(stok);
    if (!nullToAbsent || stokMinimum != null) {
      map['stok_minimum'] = Variable<int>(stokMinimum);
    }
    if (!nullToAbsent || kategoriId != null) {
      map['kategori_id'] = Variable<int>(kategoriId);
    }
    if (!nullToAbsent || deskripsi != null) {
      map['deskripsi'] = Variable<String>(deskripsi);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ProdukTableCompanion toCompanion(bool nullToAbsent) {
    return ProdukTableCompanion(
      id: Value(id),
      kode: Value(kode),
      nama: Value(nama),
      hargaJual: Value(hargaJual),
      hargaBeli: Value(hargaBeli),
      stok: Value(stok),
      stokMinimum: stokMinimum == null && nullToAbsent
          ? const Value.absent()
          : Value(stokMinimum),
      kategoriId: kategoriId == null && nullToAbsent
          ? const Value.absent()
          : Value(kategoriId),
      deskripsi: deskripsi == null && nullToAbsent
          ? const Value.absent()
          : Value(deskripsi),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ProdukTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProdukTableData(
      id: serializer.fromJson<int>(json['id']),
      kode: serializer.fromJson<String>(json['kode']),
      nama: serializer.fromJson<String>(json['nama']),
      hargaJual: serializer.fromJson<double>(json['hargaJual']),
      hargaBeli: serializer.fromJson<double>(json['hargaBeli']),
      stok: serializer.fromJson<int>(json['stok']),
      stokMinimum: serializer.fromJson<int?>(json['stokMinimum']),
      kategoriId: serializer.fromJson<int?>(json['kategoriId']),
      deskripsi: serializer.fromJson<String?>(json['deskripsi']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'kode': serializer.toJson<String>(kode),
      'nama': serializer.toJson<String>(nama),
      'hargaJual': serializer.toJson<double>(hargaJual),
      'hargaBeli': serializer.toJson<double>(hargaBeli),
      'stok': serializer.toJson<int>(stok),
      'stokMinimum': serializer.toJson<int?>(stokMinimum),
      'kategoriId': serializer.toJson<int?>(kategoriId),
      'deskripsi': serializer.toJson<String?>(deskripsi),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ProdukTableData copyWith({
    int? id,
    String? kode,
    String? nama,
    double? hargaJual,
    double? hargaBeli,
    int? stok,
    Value<int?> stokMinimum = const Value.absent(),
    Value<int?> kategoriId = const Value.absent(),
    Value<String?> deskripsi = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ProdukTableData(
    id: id ?? this.id,
    kode: kode ?? this.kode,
    nama: nama ?? this.nama,
    hargaJual: hargaJual ?? this.hargaJual,
    hargaBeli: hargaBeli ?? this.hargaBeli,
    stok: stok ?? this.stok,
    stokMinimum: stokMinimum.present ? stokMinimum.value : this.stokMinimum,
    kategoriId: kategoriId.present ? kategoriId.value : this.kategoriId,
    deskripsi: deskripsi.present ? deskripsi.value : this.deskripsi,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ProdukTableData copyWithCompanion(ProdukTableCompanion data) {
    return ProdukTableData(
      id: data.id.present ? data.id.value : this.id,
      kode: data.kode.present ? data.kode.value : this.kode,
      nama: data.nama.present ? data.nama.value : this.nama,
      hargaJual: data.hargaJual.present ? data.hargaJual.value : this.hargaJual,
      hargaBeli: data.hargaBeli.present ? data.hargaBeli.value : this.hargaBeli,
      stok: data.stok.present ? data.stok.value : this.stok,
      stokMinimum: data.stokMinimum.present
          ? data.stokMinimum.value
          : this.stokMinimum,
      kategoriId: data.kategoriId.present
          ? data.kategoriId.value
          : this.kategoriId,
      deskripsi: data.deskripsi.present ? data.deskripsi.value : this.deskripsi,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProdukTableData(')
          ..write('id: $id, ')
          ..write('kode: $kode, ')
          ..write('nama: $nama, ')
          ..write('hargaJual: $hargaJual, ')
          ..write('hargaBeli: $hargaBeli, ')
          ..write('stok: $stok, ')
          ..write('stokMinimum: $stokMinimum, ')
          ..write('kategoriId: $kategoriId, ')
          ..write('deskripsi: $deskripsi, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kode,
    nama,
    hargaJual,
    hargaBeli,
    stok,
    stokMinimum,
    kategoriId,
    deskripsi,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProdukTableData &&
          other.id == this.id &&
          other.kode == this.kode &&
          other.nama == this.nama &&
          other.hargaJual == this.hargaJual &&
          other.hargaBeli == this.hargaBeli &&
          other.stok == this.stok &&
          other.stokMinimum == this.stokMinimum &&
          other.kategoriId == this.kategoriId &&
          other.deskripsi == this.deskripsi &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProdukTableCompanion extends UpdateCompanion<ProdukTableData> {
  final Value<int> id;
  final Value<String> kode;
  final Value<String> nama;
  final Value<double> hargaJual;
  final Value<double> hargaBeli;
  final Value<int> stok;
  final Value<int?> stokMinimum;
  final Value<int?> kategoriId;
  final Value<String?> deskripsi;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ProdukTableCompanion({
    this.id = const Value.absent(),
    this.kode = const Value.absent(),
    this.nama = const Value.absent(),
    this.hargaJual = const Value.absent(),
    this.hargaBeli = const Value.absent(),
    this.stok = const Value.absent(),
    this.stokMinimum = const Value.absent(),
    this.kategoriId = const Value.absent(),
    this.deskripsi = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ProdukTableCompanion.insert({
    this.id = const Value.absent(),
    required String kode,
    required String nama,
    required double hargaJual,
    required double hargaBeli,
    required int stok,
    this.stokMinimum = const Value.absent(),
    this.kategoriId = const Value.absent(),
    this.deskripsi = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : kode = Value(kode),
       nama = Value(nama),
       hargaJual = Value(hargaJual),
       hargaBeli = Value(hargaBeli),
       stok = Value(stok),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ProdukTableData> custom({
    Expression<int>? id,
    Expression<String>? kode,
    Expression<String>? nama,
    Expression<double>? hargaJual,
    Expression<double>? hargaBeli,
    Expression<int>? stok,
    Expression<int>? stokMinimum,
    Expression<int>? kategoriId,
    Expression<String>? deskripsi,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kode != null) 'kode': kode,
      if (nama != null) 'nama': nama,
      if (hargaJual != null) 'harga_jual': hargaJual,
      if (hargaBeli != null) 'harga_beli': hargaBeli,
      if (stok != null) 'stok': stok,
      if (stokMinimum != null) 'stok_minimum': stokMinimum,
      if (kategoriId != null) 'kategori_id': kategoriId,
      if (deskripsi != null) 'deskripsi': deskripsi,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ProdukTableCompanion copyWith({
    Value<int>? id,
    Value<String>? kode,
    Value<String>? nama,
    Value<double>? hargaJual,
    Value<double>? hargaBeli,
    Value<int>? stok,
    Value<int?>? stokMinimum,
    Value<int?>? kategoriId,
    Value<String?>? deskripsi,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ProdukTableCompanion(
      id: id ?? this.id,
      kode: kode ?? this.kode,
      nama: nama ?? this.nama,
      hargaJual: hargaJual ?? this.hargaJual,
      hargaBeli: hargaBeli ?? this.hargaBeli,
      stok: stok ?? this.stok,
      stokMinimum: stokMinimum ?? this.stokMinimum,
      kategoriId: kategoriId ?? this.kategoriId,
      deskripsi: deskripsi ?? this.deskripsi,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (kode.present) {
      map['kode'] = Variable<String>(kode.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (hargaJual.present) {
      map['harga_jual'] = Variable<double>(hargaJual.value);
    }
    if (hargaBeli.present) {
      map['harga_beli'] = Variable<double>(hargaBeli.value);
    }
    if (stok.present) {
      map['stok'] = Variable<int>(stok.value);
    }
    if (stokMinimum.present) {
      map['stok_minimum'] = Variable<int>(stokMinimum.value);
    }
    if (kategoriId.present) {
      map['kategori_id'] = Variable<int>(kategoriId.value);
    }
    if (deskripsi.present) {
      map['deskripsi'] = Variable<String>(deskripsi.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProdukTableCompanion(')
          ..write('id: $id, ')
          ..write('kode: $kode, ')
          ..write('nama: $nama, ')
          ..write('hargaJual: $hargaJual, ')
          ..write('hargaBeli: $hargaBeli, ')
          ..write('stok: $stok, ')
          ..write('stokMinimum: $stokMinimum, ')
          ..write('kategoriId: $kategoriId, ')
          ..write('deskripsi: $deskripsi, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SatuanProdukTableTable extends SatuanProdukTable
    with TableInfo<$SatuanProdukTableTable, SatuanProdukTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SatuanProdukTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _produkIdMeta = const VerificationMeta(
    'produkId',
  );
  @override
  late final GeneratedColumn<int> produkId = GeneratedColumn<int>(
    'produk_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES produk_table (id)',
    ),
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _konversiMeta = const VerificationMeta(
    'konversi',
  );
  @override
  late final GeneratedColumn<double> konversi = GeneratedColumn<double>(
    'konversi',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaPokokMeta = const VerificationMeta(
    'hargaPokok',
  );
  @override
  late final GeneratedColumn<double> hargaPokok = GeneratedColumn<double>(
    'harga_pokok',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaJualMeta = const VerificationMeta(
    'hargaJual',
  );
  @override
  late final GeneratedColumn<double> hargaJual = GeneratedColumn<double>(
    'harga_jual',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    produkId,
    nama,
    konversi,
    hargaPokok,
    hargaJual,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'satuan_produk_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SatuanProdukTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('produk_id')) {
      context.handle(
        _produkIdMeta,
        produkId.isAcceptableOrUnknown(data['produk_id']!, _produkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_produkIdMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('konversi')) {
      context.handle(
        _konversiMeta,
        konversi.isAcceptableOrUnknown(data['konversi']!, _konversiMeta),
      );
    } else if (isInserting) {
      context.missing(_konversiMeta);
    }
    if (data.containsKey('harga_pokok')) {
      context.handle(
        _hargaPokokMeta,
        hargaPokok.isAcceptableOrUnknown(data['harga_pokok']!, _hargaPokokMeta),
      );
    } else if (isInserting) {
      context.missing(_hargaPokokMeta);
    }
    if (data.containsKey('harga_jual')) {
      context.handle(
        _hargaJualMeta,
        hargaJual.isAcceptableOrUnknown(data['harga_jual']!, _hargaJualMeta),
      );
    } else if (isInserting) {
      context.missing(_hargaJualMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SatuanProdukTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SatuanProdukTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      produkId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}produk_id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      konversi: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}konversi'],
      )!,
      hargaPokok: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}harga_pokok'],
      )!,
      hargaJual: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}harga_jual'],
      )!,
    );
  }

  @override
  $SatuanProdukTableTable createAlias(String alias) {
    return $SatuanProdukTableTable(attachedDatabase, alias);
  }
}

class SatuanProdukTableData extends DataClass
    implements Insertable<SatuanProdukTableData> {
  final int id;
  final int produkId;
  final String nama;
  final double konversi;
  final double hargaPokok;
  final double hargaJual;
  const SatuanProdukTableData({
    required this.id,
    required this.produkId,
    required this.nama,
    required this.konversi,
    required this.hargaPokok,
    required this.hargaJual,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['produk_id'] = Variable<int>(produkId);
    map['nama'] = Variable<String>(nama);
    map['konversi'] = Variable<double>(konversi);
    map['harga_pokok'] = Variable<double>(hargaPokok);
    map['harga_jual'] = Variable<double>(hargaJual);
    return map;
  }

  SatuanProdukTableCompanion toCompanion(bool nullToAbsent) {
    return SatuanProdukTableCompanion(
      id: Value(id),
      produkId: Value(produkId),
      nama: Value(nama),
      konversi: Value(konversi),
      hargaPokok: Value(hargaPokok),
      hargaJual: Value(hargaJual),
    );
  }

  factory SatuanProdukTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SatuanProdukTableData(
      id: serializer.fromJson<int>(json['id']),
      produkId: serializer.fromJson<int>(json['produkId']),
      nama: serializer.fromJson<String>(json['nama']),
      konversi: serializer.fromJson<double>(json['konversi']),
      hargaPokok: serializer.fromJson<double>(json['hargaPokok']),
      hargaJual: serializer.fromJson<double>(json['hargaJual']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'produkId': serializer.toJson<int>(produkId),
      'nama': serializer.toJson<String>(nama),
      'konversi': serializer.toJson<double>(konversi),
      'hargaPokok': serializer.toJson<double>(hargaPokok),
      'hargaJual': serializer.toJson<double>(hargaJual),
    };
  }

  SatuanProdukTableData copyWith({
    int? id,
    int? produkId,
    String? nama,
    double? konversi,
    double? hargaPokok,
    double? hargaJual,
  }) => SatuanProdukTableData(
    id: id ?? this.id,
    produkId: produkId ?? this.produkId,
    nama: nama ?? this.nama,
    konversi: konversi ?? this.konversi,
    hargaPokok: hargaPokok ?? this.hargaPokok,
    hargaJual: hargaJual ?? this.hargaJual,
  );
  SatuanProdukTableData copyWithCompanion(SatuanProdukTableCompanion data) {
    return SatuanProdukTableData(
      id: data.id.present ? data.id.value : this.id,
      produkId: data.produkId.present ? data.produkId.value : this.produkId,
      nama: data.nama.present ? data.nama.value : this.nama,
      konversi: data.konversi.present ? data.konversi.value : this.konversi,
      hargaPokok: data.hargaPokok.present
          ? data.hargaPokok.value
          : this.hargaPokok,
      hargaJual: data.hargaJual.present ? data.hargaJual.value : this.hargaJual,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SatuanProdukTableData(')
          ..write('id: $id, ')
          ..write('produkId: $produkId, ')
          ..write('nama: $nama, ')
          ..write('konversi: $konversi, ')
          ..write('hargaPokok: $hargaPokok, ')
          ..write('hargaJual: $hargaJual')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, produkId, nama, konversi, hargaPokok, hargaJual);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SatuanProdukTableData &&
          other.id == this.id &&
          other.produkId == this.produkId &&
          other.nama == this.nama &&
          other.konversi == this.konversi &&
          other.hargaPokok == this.hargaPokok &&
          other.hargaJual == this.hargaJual);
}

class SatuanProdukTableCompanion
    extends UpdateCompanion<SatuanProdukTableData> {
  final Value<int> id;
  final Value<int> produkId;
  final Value<String> nama;
  final Value<double> konversi;
  final Value<double> hargaPokok;
  final Value<double> hargaJual;
  const SatuanProdukTableCompanion({
    this.id = const Value.absent(),
    this.produkId = const Value.absent(),
    this.nama = const Value.absent(),
    this.konversi = const Value.absent(),
    this.hargaPokok = const Value.absent(),
    this.hargaJual = const Value.absent(),
  });
  SatuanProdukTableCompanion.insert({
    this.id = const Value.absent(),
    required int produkId,
    required String nama,
    required double konversi,
    required double hargaPokok,
    required double hargaJual,
  }) : produkId = Value(produkId),
       nama = Value(nama),
       konversi = Value(konversi),
       hargaPokok = Value(hargaPokok),
       hargaJual = Value(hargaJual);
  static Insertable<SatuanProdukTableData> custom({
    Expression<int>? id,
    Expression<int>? produkId,
    Expression<String>? nama,
    Expression<double>? konversi,
    Expression<double>? hargaPokok,
    Expression<double>? hargaJual,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (produkId != null) 'produk_id': produkId,
      if (nama != null) 'nama': nama,
      if (konversi != null) 'konversi': konversi,
      if (hargaPokok != null) 'harga_pokok': hargaPokok,
      if (hargaJual != null) 'harga_jual': hargaJual,
    });
  }

  SatuanProdukTableCompanion copyWith({
    Value<int>? id,
    Value<int>? produkId,
    Value<String>? nama,
    Value<double>? konversi,
    Value<double>? hargaPokok,
    Value<double>? hargaJual,
  }) {
    return SatuanProdukTableCompanion(
      id: id ?? this.id,
      produkId: produkId ?? this.produkId,
      nama: nama ?? this.nama,
      konversi: konversi ?? this.konversi,
      hargaPokok: hargaPokok ?? this.hargaPokok,
      hargaJual: hargaJual ?? this.hargaJual,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (produkId.present) {
      map['produk_id'] = Variable<int>(produkId.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (konversi.present) {
      map['konversi'] = Variable<double>(konversi.value);
    }
    if (hargaPokok.present) {
      map['harga_pokok'] = Variable<double>(hargaPokok.value);
    }
    if (hargaJual.present) {
      map['harga_jual'] = Variable<double>(hargaJual.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SatuanProdukTableCompanion(')
          ..write('id: $id, ')
          ..write('produkId: $produkId, ')
          ..write('nama: $nama, ')
          ..write('konversi: $konversi, ')
          ..write('hargaPokok: $hargaPokok, ')
          ..write('hargaJual: $hargaJual')
          ..write(')'))
        .toString();
  }
}

class $SupplierTableTable extends SupplierTable
    with TableInfo<$SupplierTableTable, SupplierTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SupplierTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _teleponMeta = const VerificationMeta(
    'telepon',
  );
  @override
  late final GeneratedColumn<String> telepon = GeneratedColumn<String>(
    'telepon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alamatMeta = const VerificationMeta('alamat');
  @override
  late final GeneratedColumn<String> alamat = GeneratedColumn<String>(
    'alamat',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nama,
    telepon,
    alamat,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'supplier_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SupplierTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('telepon')) {
      context.handle(
        _teleponMeta,
        telepon.isAcceptableOrUnknown(data['telepon']!, _teleponMeta),
      );
    }
    if (data.containsKey('alamat')) {
      context.handle(
        _alamatMeta,
        alamat.isAcceptableOrUnknown(data['alamat']!, _alamatMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SupplierTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SupplierTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      telepon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telepon'],
      ),
      alamat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alamat'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SupplierTableTable createAlias(String alias) {
    return $SupplierTableTable(attachedDatabase, alias);
  }
}

class SupplierTableData extends DataClass
    implements Insertable<SupplierTableData> {
  final int id;
  final String nama;
  final String? telepon;
  final String? alamat;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SupplierTableData({
    required this.id,
    required this.nama,
    this.telepon,
    this.alamat,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nama'] = Variable<String>(nama);
    if (!nullToAbsent || telepon != null) {
      map['telepon'] = Variable<String>(telepon);
    }
    if (!nullToAbsent || alamat != null) {
      map['alamat'] = Variable<String>(alamat);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SupplierTableCompanion toCompanion(bool nullToAbsent) {
    return SupplierTableCompanion(
      id: Value(id),
      nama: Value(nama),
      telepon: telepon == null && nullToAbsent
          ? const Value.absent()
          : Value(telepon),
      alamat: alamat == null && nullToAbsent
          ? const Value.absent()
          : Value(alamat),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SupplierTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SupplierTableData(
      id: serializer.fromJson<int>(json['id']),
      nama: serializer.fromJson<String>(json['nama']),
      telepon: serializer.fromJson<String?>(json['telepon']),
      alamat: serializer.fromJson<String?>(json['alamat']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nama': serializer.toJson<String>(nama),
      'telepon': serializer.toJson<String?>(telepon),
      'alamat': serializer.toJson<String?>(alamat),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SupplierTableData copyWith({
    int? id,
    String? nama,
    Value<String?> telepon = const Value.absent(),
    Value<String?> alamat = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => SupplierTableData(
    id: id ?? this.id,
    nama: nama ?? this.nama,
    telepon: telepon.present ? telepon.value : this.telepon,
    alamat: alamat.present ? alamat.value : this.alamat,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SupplierTableData copyWithCompanion(SupplierTableCompanion data) {
    return SupplierTableData(
      id: data.id.present ? data.id.value : this.id,
      nama: data.nama.present ? data.nama.value : this.nama,
      telepon: data.telepon.present ? data.telepon.value : this.telepon,
      alamat: data.alamat.present ? data.alamat.value : this.alamat,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SupplierTableData(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('telepon: $telepon, ')
          ..write('alamat: $alamat, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nama, telepon, alamat, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SupplierTableData &&
          other.id == this.id &&
          other.nama == this.nama &&
          other.telepon == this.telepon &&
          other.alamat == this.alamat &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SupplierTableCompanion extends UpdateCompanion<SupplierTableData> {
  final Value<int> id;
  final Value<String> nama;
  final Value<String?> telepon;
  final Value<String?> alamat;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const SupplierTableCompanion({
    this.id = const Value.absent(),
    this.nama = const Value.absent(),
    this.telepon = const Value.absent(),
    this.alamat = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SupplierTableCompanion.insert({
    this.id = const Value.absent(),
    required String nama,
    this.telepon = const Value.absent(),
    this.alamat = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : nama = Value(nama),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SupplierTableData> custom({
    Expression<int>? id,
    Expression<String>? nama,
    Expression<String>? telepon,
    Expression<String>? alamat,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nama != null) 'nama': nama,
      if (telepon != null) 'telepon': telepon,
      if (alamat != null) 'alamat': alamat,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SupplierTableCompanion copyWith({
    Value<int>? id,
    Value<String>? nama,
    Value<String?>? telepon,
    Value<String?>? alamat,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return SupplierTableCompanion(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      telepon: telepon ?? this.telepon,
      alamat: alamat ?? this.alamat,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (telepon.present) {
      map['telepon'] = Variable<String>(telepon.value);
    }
    if (alamat.present) {
      map['alamat'] = Variable<String>(alamat.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SupplierTableCompanion(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('telepon: $telepon, ')
          ..write('alamat: $alamat, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SupplierProdukTableTable extends SupplierProdukTable
    with TableInfo<$SupplierProdukTableTable, SupplierProdukTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SupplierProdukTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<int> supplierId = GeneratedColumn<int>(
    'supplier_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES supplier_table (id)',
    ),
  );
  static const VerificationMeta _produkIdMeta = const VerificationMeta(
    'produkId',
  );
  @override
  late final GeneratedColumn<int> produkId = GeneratedColumn<int>(
    'produk_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES produk_table (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [id, supplierId, produkId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'supplier_produk_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SupplierProdukTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('produk_id')) {
      context.handle(
        _produkIdMeta,
        produkId.isAcceptableOrUnknown(data['produk_id']!, _produkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_produkIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SupplierProdukTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SupplierProdukTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      supplierId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}supplier_id'],
      )!,
      produkId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}produk_id'],
      )!,
    );
  }

  @override
  $SupplierProdukTableTable createAlias(String alias) {
    return $SupplierProdukTableTable(attachedDatabase, alias);
  }
}

class SupplierProdukTableData extends DataClass
    implements Insertable<SupplierProdukTableData> {
  final int id;
  final int supplierId;
  final int produkId;
  const SupplierProdukTableData({
    required this.id,
    required this.supplierId,
    required this.produkId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['supplier_id'] = Variable<int>(supplierId);
    map['produk_id'] = Variable<int>(produkId);
    return map;
  }

  SupplierProdukTableCompanion toCompanion(bool nullToAbsent) {
    return SupplierProdukTableCompanion(
      id: Value(id),
      supplierId: Value(supplierId),
      produkId: Value(produkId),
    );
  }

  factory SupplierProdukTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SupplierProdukTableData(
      id: serializer.fromJson<int>(json['id']),
      supplierId: serializer.fromJson<int>(json['supplierId']),
      produkId: serializer.fromJson<int>(json['produkId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'supplierId': serializer.toJson<int>(supplierId),
      'produkId': serializer.toJson<int>(produkId),
    };
  }

  SupplierProdukTableData copyWith({int? id, int? supplierId, int? produkId}) =>
      SupplierProdukTableData(
        id: id ?? this.id,
        supplierId: supplierId ?? this.supplierId,
        produkId: produkId ?? this.produkId,
      );
  SupplierProdukTableData copyWithCompanion(SupplierProdukTableCompanion data) {
    return SupplierProdukTableData(
      id: data.id.present ? data.id.value : this.id,
      supplierId: data.supplierId.present
          ? data.supplierId.value
          : this.supplierId,
      produkId: data.produkId.present ? data.produkId.value : this.produkId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SupplierProdukTableData(')
          ..write('id: $id, ')
          ..write('supplierId: $supplierId, ')
          ..write('produkId: $produkId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, supplierId, produkId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SupplierProdukTableData &&
          other.id == this.id &&
          other.supplierId == this.supplierId &&
          other.produkId == this.produkId);
}

class SupplierProdukTableCompanion
    extends UpdateCompanion<SupplierProdukTableData> {
  final Value<int> id;
  final Value<int> supplierId;
  final Value<int> produkId;
  const SupplierProdukTableCompanion({
    this.id = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.produkId = const Value.absent(),
  });
  SupplierProdukTableCompanion.insert({
    this.id = const Value.absent(),
    required int supplierId,
    required int produkId,
  }) : supplierId = Value(supplierId),
       produkId = Value(produkId);
  static Insertable<SupplierProdukTableData> custom({
    Expression<int>? id,
    Expression<int>? supplierId,
    Expression<int>? produkId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (supplierId != null) 'supplier_id': supplierId,
      if (produkId != null) 'produk_id': produkId,
    });
  }

  SupplierProdukTableCompanion copyWith({
    Value<int>? id,
    Value<int>? supplierId,
    Value<int>? produkId,
  }) {
    return SupplierProdukTableCompanion(
      id: id ?? this.id,
      supplierId: supplierId ?? this.supplierId,
      produkId: produkId ?? this.produkId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<int>(supplierId.value);
    }
    if (produkId.present) {
      map['produk_id'] = Variable<int>(produkId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SupplierProdukTableCompanion(')
          ..write('id: $id, ')
          ..write('supplierId: $supplierId, ')
          ..write('produkId: $produkId')
          ..write(')'))
        .toString();
  }
}

class $PelangganTableTable extends PelangganTable
    with TableInfo<$PelangganTableTable, PelangganTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PelangganTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _teleponMeta = const VerificationMeta(
    'telepon',
  );
  @override
  late final GeneratedColumn<String> telepon = GeneratedColumn<String>(
    'telepon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alamatMeta = const VerificationMeta('alamat');
  @override
  late final GeneratedColumn<String> alamat = GeneratedColumn<String>(
    'alamat',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nama,
    telepon,
    alamat,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pelanggan_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PelangganTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('telepon')) {
      context.handle(
        _teleponMeta,
        telepon.isAcceptableOrUnknown(data['telepon']!, _teleponMeta),
      );
    }
    if (data.containsKey('alamat')) {
      context.handle(
        _alamatMeta,
        alamat.isAcceptableOrUnknown(data['alamat']!, _alamatMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PelangganTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PelangganTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      telepon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telepon'],
      ),
      alamat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alamat'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PelangganTableTable createAlias(String alias) {
    return $PelangganTableTable(attachedDatabase, alias);
  }
}

class PelangganTableData extends DataClass
    implements Insertable<PelangganTableData> {
  final int id;
  final String nama;
  final String? telepon;
  final String? alamat;
  final DateTime createdAt;
  final DateTime updatedAt;
  const PelangganTableData({
    required this.id,
    required this.nama,
    this.telepon,
    this.alamat,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nama'] = Variable<String>(nama);
    if (!nullToAbsent || telepon != null) {
      map['telepon'] = Variable<String>(telepon);
    }
    if (!nullToAbsent || alamat != null) {
      map['alamat'] = Variable<String>(alamat);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PelangganTableCompanion toCompanion(bool nullToAbsent) {
    return PelangganTableCompanion(
      id: Value(id),
      nama: Value(nama),
      telepon: telepon == null && nullToAbsent
          ? const Value.absent()
          : Value(telepon),
      alamat: alamat == null && nullToAbsent
          ? const Value.absent()
          : Value(alamat),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PelangganTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PelangganTableData(
      id: serializer.fromJson<int>(json['id']),
      nama: serializer.fromJson<String>(json['nama']),
      telepon: serializer.fromJson<String?>(json['telepon']),
      alamat: serializer.fromJson<String?>(json['alamat']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nama': serializer.toJson<String>(nama),
      'telepon': serializer.toJson<String?>(telepon),
      'alamat': serializer.toJson<String?>(alamat),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PelangganTableData copyWith({
    int? id,
    String? nama,
    Value<String?> telepon = const Value.absent(),
    Value<String?> alamat = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => PelangganTableData(
    id: id ?? this.id,
    nama: nama ?? this.nama,
    telepon: telepon.present ? telepon.value : this.telepon,
    alamat: alamat.present ? alamat.value : this.alamat,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PelangganTableData copyWithCompanion(PelangganTableCompanion data) {
    return PelangganTableData(
      id: data.id.present ? data.id.value : this.id,
      nama: data.nama.present ? data.nama.value : this.nama,
      telepon: data.telepon.present ? data.telepon.value : this.telepon,
      alamat: data.alamat.present ? data.alamat.value : this.alamat,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PelangganTableData(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('telepon: $telepon, ')
          ..write('alamat: $alamat, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nama, telepon, alamat, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PelangganTableData &&
          other.id == this.id &&
          other.nama == this.nama &&
          other.telepon == this.telepon &&
          other.alamat == this.alamat &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PelangganTableCompanion extends UpdateCompanion<PelangganTableData> {
  final Value<int> id;
  final Value<String> nama;
  final Value<String?> telepon;
  final Value<String?> alamat;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const PelangganTableCompanion({
    this.id = const Value.absent(),
    this.nama = const Value.absent(),
    this.telepon = const Value.absent(),
    this.alamat = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  PelangganTableCompanion.insert({
    this.id = const Value.absent(),
    required String nama,
    this.telepon = const Value.absent(),
    this.alamat = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : nama = Value(nama),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PelangganTableData> custom({
    Expression<int>? id,
    Expression<String>? nama,
    Expression<String>? telepon,
    Expression<String>? alamat,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nama != null) 'nama': nama,
      if (telepon != null) 'telepon': telepon,
      if (alamat != null) 'alamat': alamat,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  PelangganTableCompanion copyWith({
    Value<int>? id,
    Value<String>? nama,
    Value<String?>? telepon,
    Value<String?>? alamat,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return PelangganTableCompanion(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      telepon: telepon ?? this.telepon,
      alamat: alamat ?? this.alamat,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (telepon.present) {
      map['telepon'] = Variable<String>(telepon.value);
    }
    if (alamat.present) {
      map['alamat'] = Variable<String>(alamat.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PelangganTableCompanion(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('telepon: $telepon, ')
          ..write('alamat: $alamat, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $TransaksiTableTable extends TransaksiTable
    with TableInfo<$TransaksiTableTable, TransaksiTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransaksiTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _invoiceNumberMeta = const VerificationMeta(
    'invoiceNumber',
  );
  @override
  late final GeneratedColumn<String> invoiceNumber = GeneratedColumn<String>(
    'invoice_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _pelangganIdMeta = const VerificationMeta(
    'pelangganId',
  );
  @override
  late final GeneratedColumn<int> pelangganId = GeneratedColumn<int>(
    'pelanggan_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pelanggan_table (id)',
    ),
  );
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<double> total = GeneratedColumn<double>(
    'total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bayarMeta = const VerificationMeta('bayar');
  @override
  late final GeneratedColumn<double> bayar = GeneratedColumn<double>(
    'bayar',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kembaliMeta = const VerificationMeta(
    'kembali',
  );
  @override
  late final GeneratedColumn<double> kembali = GeneratedColumn<double>(
    'kembali',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    invoiceNumber,
    pelangganId,
    total,
    bayar,
    kembali,
    status,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transaksi_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransaksiTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('invoice_number')) {
      context.handle(
        _invoiceNumberMeta,
        invoiceNumber.isAcceptableOrUnknown(
          data['invoice_number']!,
          _invoiceNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_invoiceNumberMeta);
    }
    if (data.containsKey('pelanggan_id')) {
      context.handle(
        _pelangganIdMeta,
        pelangganId.isAcceptableOrUnknown(
          data['pelanggan_id']!,
          _pelangganIdMeta,
        ),
      );
    }
    if (data.containsKey('total')) {
      context.handle(
        _totalMeta,
        total.isAcceptableOrUnknown(data['total']!, _totalMeta),
      );
    } else if (isInserting) {
      context.missing(_totalMeta);
    }
    if (data.containsKey('bayar')) {
      context.handle(
        _bayarMeta,
        bayar.isAcceptableOrUnknown(data['bayar']!, _bayarMeta),
      );
    } else if (isInserting) {
      context.missing(_bayarMeta);
    }
    if (data.containsKey('kembali')) {
      context.handle(
        _kembaliMeta,
        kembali.isAcceptableOrUnknown(data['kembali']!, _kembaliMeta),
      );
    } else if (isInserting) {
      context.missing(_kembaliMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransaksiTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransaksiTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      invoiceNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invoice_number'],
      )!,
      pelangganId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pelanggan_id'],
      ),
      total: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total'],
      )!,
      bayar: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bayar'],
      )!,
      kembali: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kembali'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $TransaksiTableTable createAlias(String alias) {
    return $TransaksiTableTable(attachedDatabase, alias);
  }
}

class TransaksiTableData extends DataClass
    implements Insertable<TransaksiTableData> {
  final int id;
  final String invoiceNumber;
  final int? pelangganId;
  final double total;
  final double bayar;
  final double kembali;
  final String status;
  final DateTime createdAt;
  const TransaksiTableData({
    required this.id,
    required this.invoiceNumber,
    this.pelangganId,
    required this.total,
    required this.bayar,
    required this.kembali,
    required this.status,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['invoice_number'] = Variable<String>(invoiceNumber);
    if (!nullToAbsent || pelangganId != null) {
      map['pelanggan_id'] = Variable<int>(pelangganId);
    }
    map['total'] = Variable<double>(total);
    map['bayar'] = Variable<double>(bayar);
    map['kembali'] = Variable<double>(kembali);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TransaksiTableCompanion toCompanion(bool nullToAbsent) {
    return TransaksiTableCompanion(
      id: Value(id),
      invoiceNumber: Value(invoiceNumber),
      pelangganId: pelangganId == null && nullToAbsent
          ? const Value.absent()
          : Value(pelangganId),
      total: Value(total),
      bayar: Value(bayar),
      kembali: Value(kembali),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory TransaksiTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransaksiTableData(
      id: serializer.fromJson<int>(json['id']),
      invoiceNumber: serializer.fromJson<String>(json['invoiceNumber']),
      pelangganId: serializer.fromJson<int?>(json['pelangganId']),
      total: serializer.fromJson<double>(json['total']),
      bayar: serializer.fromJson<double>(json['bayar']),
      kembali: serializer.fromJson<double>(json['kembali']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'invoiceNumber': serializer.toJson<String>(invoiceNumber),
      'pelangganId': serializer.toJson<int?>(pelangganId),
      'total': serializer.toJson<double>(total),
      'bayar': serializer.toJson<double>(bayar),
      'kembali': serializer.toJson<double>(kembali),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  TransaksiTableData copyWith({
    int? id,
    String? invoiceNumber,
    Value<int?> pelangganId = const Value.absent(),
    double? total,
    double? bayar,
    double? kembali,
    String? status,
    DateTime? createdAt,
  }) => TransaksiTableData(
    id: id ?? this.id,
    invoiceNumber: invoiceNumber ?? this.invoiceNumber,
    pelangganId: pelangganId.present ? pelangganId.value : this.pelangganId,
    total: total ?? this.total,
    bayar: bayar ?? this.bayar,
    kembali: kembali ?? this.kembali,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
  );
  TransaksiTableData copyWithCompanion(TransaksiTableCompanion data) {
    return TransaksiTableData(
      id: data.id.present ? data.id.value : this.id,
      invoiceNumber: data.invoiceNumber.present
          ? data.invoiceNumber.value
          : this.invoiceNumber,
      pelangganId: data.pelangganId.present
          ? data.pelangganId.value
          : this.pelangganId,
      total: data.total.present ? data.total.value : this.total,
      bayar: data.bayar.present ? data.bayar.value : this.bayar,
      kembali: data.kembali.present ? data.kembali.value : this.kembali,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransaksiTableData(')
          ..write('id: $id, ')
          ..write('invoiceNumber: $invoiceNumber, ')
          ..write('pelangganId: $pelangganId, ')
          ..write('total: $total, ')
          ..write('bayar: $bayar, ')
          ..write('kembali: $kembali, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    invoiceNumber,
    pelangganId,
    total,
    bayar,
    kembali,
    status,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransaksiTableData &&
          other.id == this.id &&
          other.invoiceNumber == this.invoiceNumber &&
          other.pelangganId == this.pelangganId &&
          other.total == this.total &&
          other.bayar == this.bayar &&
          other.kembali == this.kembali &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class TransaksiTableCompanion extends UpdateCompanion<TransaksiTableData> {
  final Value<int> id;
  final Value<String> invoiceNumber;
  final Value<int?> pelangganId;
  final Value<double> total;
  final Value<double> bayar;
  final Value<double> kembali;
  final Value<String> status;
  final Value<DateTime> createdAt;
  const TransaksiTableCompanion({
    this.id = const Value.absent(),
    this.invoiceNumber = const Value.absent(),
    this.pelangganId = const Value.absent(),
    this.total = const Value.absent(),
    this.bayar = const Value.absent(),
    this.kembali = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  TransaksiTableCompanion.insert({
    this.id = const Value.absent(),
    required String invoiceNumber,
    this.pelangganId = const Value.absent(),
    required double total,
    required double bayar,
    required double kembali,
    required String status,
    required DateTime createdAt,
  }) : invoiceNumber = Value(invoiceNumber),
       total = Value(total),
       bayar = Value(bayar),
       kembali = Value(kembali),
       status = Value(status),
       createdAt = Value(createdAt);
  static Insertable<TransaksiTableData> custom({
    Expression<int>? id,
    Expression<String>? invoiceNumber,
    Expression<int>? pelangganId,
    Expression<double>? total,
    Expression<double>? bayar,
    Expression<double>? kembali,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (invoiceNumber != null) 'invoice_number': invoiceNumber,
      if (pelangganId != null) 'pelanggan_id': pelangganId,
      if (total != null) 'total': total,
      if (bayar != null) 'bayar': bayar,
      if (kembali != null) 'kembali': kembali,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  TransaksiTableCompanion copyWith({
    Value<int>? id,
    Value<String>? invoiceNumber,
    Value<int?>? pelangganId,
    Value<double>? total,
    Value<double>? bayar,
    Value<double>? kembali,
    Value<String>? status,
    Value<DateTime>? createdAt,
  }) {
    return TransaksiTableCompanion(
      id: id ?? this.id,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      pelangganId: pelangganId ?? this.pelangganId,
      total: total ?? this.total,
      bayar: bayar ?? this.bayar,
      kembali: kembali ?? this.kembali,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (invoiceNumber.present) {
      map['invoice_number'] = Variable<String>(invoiceNumber.value);
    }
    if (pelangganId.present) {
      map['pelanggan_id'] = Variable<int>(pelangganId.value);
    }
    if (total.present) {
      map['total'] = Variable<double>(total.value);
    }
    if (bayar.present) {
      map['bayar'] = Variable<double>(bayar.value);
    }
    if (kembali.present) {
      map['kembali'] = Variable<double>(kembali.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransaksiTableCompanion(')
          ..write('id: $id, ')
          ..write('invoiceNumber: $invoiceNumber, ')
          ..write('pelangganId: $pelangganId, ')
          ..write('total: $total, ')
          ..write('bayar: $bayar, ')
          ..write('kembali: $kembali, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $TransaksiItemTableTable extends TransaksiItemTable
    with TableInfo<$TransaksiItemTableTable, TransaksiItemTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransaksiItemTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _transaksiIdMeta = const VerificationMeta(
    'transaksiId',
  );
  @override
  late final GeneratedColumn<int> transaksiId = GeneratedColumn<int>(
    'transaksi_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES transaksi_table (id)',
    ),
  );
  static const VerificationMeta _produkIdMeta = const VerificationMeta(
    'produkId',
  );
  @override
  late final GeneratedColumn<int> produkId = GeneratedColumn<int>(
    'produk_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES produk_table (id)',
    ),
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<int> qty = GeneratedColumn<int>(
    'qty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaSatuanMeta = const VerificationMeta(
    'hargaSatuan',
  );
  @override
  late final GeneratedColumn<double> hargaSatuan = GeneratedColumn<double>(
    'harga_satuan',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subtotalMeta = const VerificationMeta(
    'subtotal',
  );
  @override
  late final GeneratedColumn<double> subtotal = GeneratedColumn<double>(
    'subtotal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    transaksiId,
    produkId,
    qty,
    hargaSatuan,
    subtotal,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transaksi_item_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransaksiItemTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('transaksi_id')) {
      context.handle(
        _transaksiIdMeta,
        transaksiId.isAcceptableOrUnknown(
          data['transaksi_id']!,
          _transaksiIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transaksiIdMeta);
    }
    if (data.containsKey('produk_id')) {
      context.handle(
        _produkIdMeta,
        produkId.isAcceptableOrUnknown(data['produk_id']!, _produkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_produkIdMeta);
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    if (data.containsKey('harga_satuan')) {
      context.handle(
        _hargaSatuanMeta,
        hargaSatuan.isAcceptableOrUnknown(
          data['harga_satuan']!,
          _hargaSatuanMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hargaSatuanMeta);
    }
    if (data.containsKey('subtotal')) {
      context.handle(
        _subtotalMeta,
        subtotal.isAcceptableOrUnknown(data['subtotal']!, _subtotalMeta),
      );
    } else if (isInserting) {
      context.missing(_subtotalMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransaksiItemTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransaksiItemTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      transaksiId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}transaksi_id'],
      )!,
      produkId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}produk_id'],
      )!,
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}qty'],
      )!,
      hargaSatuan: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}harga_satuan'],
      )!,
      subtotal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}subtotal'],
      )!,
    );
  }

  @override
  $TransaksiItemTableTable createAlias(String alias) {
    return $TransaksiItemTableTable(attachedDatabase, alias);
  }
}

class TransaksiItemTableData extends DataClass
    implements Insertable<TransaksiItemTableData> {
  final int id;
  final int transaksiId;
  final int produkId;
  final int qty;
  final double hargaSatuan;
  final double subtotal;
  const TransaksiItemTableData({
    required this.id,
    required this.transaksiId,
    required this.produkId,
    required this.qty,
    required this.hargaSatuan,
    required this.subtotal,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['transaksi_id'] = Variable<int>(transaksiId);
    map['produk_id'] = Variable<int>(produkId);
    map['qty'] = Variable<int>(qty);
    map['harga_satuan'] = Variable<double>(hargaSatuan);
    map['subtotal'] = Variable<double>(subtotal);
    return map;
  }

  TransaksiItemTableCompanion toCompanion(bool nullToAbsent) {
    return TransaksiItemTableCompanion(
      id: Value(id),
      transaksiId: Value(transaksiId),
      produkId: Value(produkId),
      qty: Value(qty),
      hargaSatuan: Value(hargaSatuan),
      subtotal: Value(subtotal),
    );
  }

  factory TransaksiItemTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransaksiItemTableData(
      id: serializer.fromJson<int>(json['id']),
      transaksiId: serializer.fromJson<int>(json['transaksiId']),
      produkId: serializer.fromJson<int>(json['produkId']),
      qty: serializer.fromJson<int>(json['qty']),
      hargaSatuan: serializer.fromJson<double>(json['hargaSatuan']),
      subtotal: serializer.fromJson<double>(json['subtotal']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'transaksiId': serializer.toJson<int>(transaksiId),
      'produkId': serializer.toJson<int>(produkId),
      'qty': serializer.toJson<int>(qty),
      'hargaSatuan': serializer.toJson<double>(hargaSatuan),
      'subtotal': serializer.toJson<double>(subtotal),
    };
  }

  TransaksiItemTableData copyWith({
    int? id,
    int? transaksiId,
    int? produkId,
    int? qty,
    double? hargaSatuan,
    double? subtotal,
  }) => TransaksiItemTableData(
    id: id ?? this.id,
    transaksiId: transaksiId ?? this.transaksiId,
    produkId: produkId ?? this.produkId,
    qty: qty ?? this.qty,
    hargaSatuan: hargaSatuan ?? this.hargaSatuan,
    subtotal: subtotal ?? this.subtotal,
  );
  TransaksiItemTableData copyWithCompanion(TransaksiItemTableCompanion data) {
    return TransaksiItemTableData(
      id: data.id.present ? data.id.value : this.id,
      transaksiId: data.transaksiId.present
          ? data.transaksiId.value
          : this.transaksiId,
      produkId: data.produkId.present ? data.produkId.value : this.produkId,
      qty: data.qty.present ? data.qty.value : this.qty,
      hargaSatuan: data.hargaSatuan.present
          ? data.hargaSatuan.value
          : this.hargaSatuan,
      subtotal: data.subtotal.present ? data.subtotal.value : this.subtotal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransaksiItemTableData(')
          ..write('id: $id, ')
          ..write('transaksiId: $transaksiId, ')
          ..write('produkId: $produkId, ')
          ..write('qty: $qty, ')
          ..write('hargaSatuan: $hargaSatuan, ')
          ..write('subtotal: $subtotal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, transaksiId, produkId, qty, hargaSatuan, subtotal);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransaksiItemTableData &&
          other.id == this.id &&
          other.transaksiId == this.transaksiId &&
          other.produkId == this.produkId &&
          other.qty == this.qty &&
          other.hargaSatuan == this.hargaSatuan &&
          other.subtotal == this.subtotal);
}

class TransaksiItemTableCompanion
    extends UpdateCompanion<TransaksiItemTableData> {
  final Value<int> id;
  final Value<int> transaksiId;
  final Value<int> produkId;
  final Value<int> qty;
  final Value<double> hargaSatuan;
  final Value<double> subtotal;
  const TransaksiItemTableCompanion({
    this.id = const Value.absent(),
    this.transaksiId = const Value.absent(),
    this.produkId = const Value.absent(),
    this.qty = const Value.absent(),
    this.hargaSatuan = const Value.absent(),
    this.subtotal = const Value.absent(),
  });
  TransaksiItemTableCompanion.insert({
    this.id = const Value.absent(),
    required int transaksiId,
    required int produkId,
    required int qty,
    required double hargaSatuan,
    required double subtotal,
  }) : transaksiId = Value(transaksiId),
       produkId = Value(produkId),
       qty = Value(qty),
       hargaSatuan = Value(hargaSatuan),
       subtotal = Value(subtotal);
  static Insertable<TransaksiItemTableData> custom({
    Expression<int>? id,
    Expression<int>? transaksiId,
    Expression<int>? produkId,
    Expression<int>? qty,
    Expression<double>? hargaSatuan,
    Expression<double>? subtotal,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (transaksiId != null) 'transaksi_id': transaksiId,
      if (produkId != null) 'produk_id': produkId,
      if (qty != null) 'qty': qty,
      if (hargaSatuan != null) 'harga_satuan': hargaSatuan,
      if (subtotal != null) 'subtotal': subtotal,
    });
  }

  TransaksiItemTableCompanion copyWith({
    Value<int>? id,
    Value<int>? transaksiId,
    Value<int>? produkId,
    Value<int>? qty,
    Value<double>? hargaSatuan,
    Value<double>? subtotal,
  }) {
    return TransaksiItemTableCompanion(
      id: id ?? this.id,
      transaksiId: transaksiId ?? this.transaksiId,
      produkId: produkId ?? this.produkId,
      qty: qty ?? this.qty,
      hargaSatuan: hargaSatuan ?? this.hargaSatuan,
      subtotal: subtotal ?? this.subtotal,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (transaksiId.present) {
      map['transaksi_id'] = Variable<int>(transaksiId.value);
    }
    if (produkId.present) {
      map['produk_id'] = Variable<int>(produkId.value);
    }
    if (qty.present) {
      map['qty'] = Variable<int>(qty.value);
    }
    if (hargaSatuan.present) {
      map['harga_satuan'] = Variable<double>(hargaSatuan.value);
    }
    if (subtotal.present) {
      map['subtotal'] = Variable<double>(subtotal.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransaksiItemTableCompanion(')
          ..write('id: $id, ')
          ..write('transaksiId: $transaksiId, ')
          ..write('produkId: $produkId, ')
          ..write('qty: $qty, ')
          ..write('hargaSatuan: $hargaSatuan, ')
          ..write('subtotal: $subtotal')
          ..write(')'))
        .toString();
  }
}

class $PembelianTableTable extends PembelianTable
    with TableInfo<$PembelianTableTable, PembelianTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PembelianTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _invoiceMeta = const VerificationMeta(
    'invoice',
  );
  @override
  late final GeneratedColumn<String> invoice = GeneratedColumn<String>(
    'invoice',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<int> supplierId = GeneratedColumn<int>(
    'supplier_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES supplier_table (id)',
    ),
  );
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<double> total = GeneratedColumn<double>(
    'total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    invoice,
    supplierId,
    total,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pembelian_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PembelianTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('invoice')) {
      context.handle(
        _invoiceMeta,
        invoice.isAcceptableOrUnknown(data['invoice']!, _invoiceMeta),
      );
    } else if (isInserting) {
      context.missing(_invoiceMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('total')) {
      context.handle(
        _totalMeta,
        total.isAcceptableOrUnknown(data['total']!, _totalMeta),
      );
    } else if (isInserting) {
      context.missing(_totalMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PembelianTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PembelianTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      invoice: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invoice'],
      )!,
      supplierId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}supplier_id'],
      )!,
      total: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PembelianTableTable createAlias(String alias) {
    return $PembelianTableTable(attachedDatabase, alias);
  }
}

class PembelianTableData extends DataClass
    implements Insertable<PembelianTableData> {
  final int id;
  final String invoice;
  final int supplierId;
  final double total;
  final DateTime createdAt;
  const PembelianTableData({
    required this.id,
    required this.invoice,
    required this.supplierId,
    required this.total,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['invoice'] = Variable<String>(invoice);
    map['supplier_id'] = Variable<int>(supplierId);
    map['total'] = Variable<double>(total);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PembelianTableCompanion toCompanion(bool nullToAbsent) {
    return PembelianTableCompanion(
      id: Value(id),
      invoice: Value(invoice),
      supplierId: Value(supplierId),
      total: Value(total),
      createdAt: Value(createdAt),
    );
  }

  factory PembelianTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PembelianTableData(
      id: serializer.fromJson<int>(json['id']),
      invoice: serializer.fromJson<String>(json['invoice']),
      supplierId: serializer.fromJson<int>(json['supplierId']),
      total: serializer.fromJson<double>(json['total']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'invoice': serializer.toJson<String>(invoice),
      'supplierId': serializer.toJson<int>(supplierId),
      'total': serializer.toJson<double>(total),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PembelianTableData copyWith({
    int? id,
    String? invoice,
    int? supplierId,
    double? total,
    DateTime? createdAt,
  }) => PembelianTableData(
    id: id ?? this.id,
    invoice: invoice ?? this.invoice,
    supplierId: supplierId ?? this.supplierId,
    total: total ?? this.total,
    createdAt: createdAt ?? this.createdAt,
  );
  PembelianTableData copyWithCompanion(PembelianTableCompanion data) {
    return PembelianTableData(
      id: data.id.present ? data.id.value : this.id,
      invoice: data.invoice.present ? data.invoice.value : this.invoice,
      supplierId: data.supplierId.present
          ? data.supplierId.value
          : this.supplierId,
      total: data.total.present ? data.total.value : this.total,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PembelianTableData(')
          ..write('id: $id, ')
          ..write('invoice: $invoice, ')
          ..write('supplierId: $supplierId, ')
          ..write('total: $total, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, invoice, supplierId, total, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PembelianTableData &&
          other.id == this.id &&
          other.invoice == this.invoice &&
          other.supplierId == this.supplierId &&
          other.total == this.total &&
          other.createdAt == this.createdAt);
}

class PembelianTableCompanion extends UpdateCompanion<PembelianTableData> {
  final Value<int> id;
  final Value<String> invoice;
  final Value<int> supplierId;
  final Value<double> total;
  final Value<DateTime> createdAt;
  const PembelianTableCompanion({
    this.id = const Value.absent(),
    this.invoice = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.total = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  PembelianTableCompanion.insert({
    this.id = const Value.absent(),
    required String invoice,
    required int supplierId,
    required double total,
    required DateTime createdAt,
  }) : invoice = Value(invoice),
       supplierId = Value(supplierId),
       total = Value(total),
       createdAt = Value(createdAt);
  static Insertable<PembelianTableData> custom({
    Expression<int>? id,
    Expression<String>? invoice,
    Expression<int>? supplierId,
    Expression<double>? total,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (invoice != null) 'invoice': invoice,
      if (supplierId != null) 'supplier_id': supplierId,
      if (total != null) 'total': total,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  PembelianTableCompanion copyWith({
    Value<int>? id,
    Value<String>? invoice,
    Value<int>? supplierId,
    Value<double>? total,
    Value<DateTime>? createdAt,
  }) {
    return PembelianTableCompanion(
      id: id ?? this.id,
      invoice: invoice ?? this.invoice,
      supplierId: supplierId ?? this.supplierId,
      total: total ?? this.total,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (invoice.present) {
      map['invoice'] = Variable<String>(invoice.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<int>(supplierId.value);
    }
    if (total.present) {
      map['total'] = Variable<double>(total.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PembelianTableCompanion(')
          ..write('id: $id, ')
          ..write('invoice: $invoice, ')
          ..write('supplierId: $supplierId, ')
          ..write('total: $total, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ItemPembelianTableTable extends ItemPembelianTable
    with TableInfo<$ItemPembelianTableTable, ItemPembelianTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemPembelianTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _pembelianIdMeta = const VerificationMeta(
    'pembelianId',
  );
  @override
  late final GeneratedColumn<int> pembelianId = GeneratedColumn<int>(
    'pembelian_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pembelian_table (id)',
    ),
  );
  static const VerificationMeta _produkIdMeta = const VerificationMeta(
    'produkId',
  );
  @override
  late final GeneratedColumn<int> produkId = GeneratedColumn<int>(
    'produk_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES produk_table (id)',
    ),
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<int> qty = GeneratedColumn<int>(
    'qty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaSatuanMeta = const VerificationMeta(
    'hargaSatuan',
  );
  @override
  late final GeneratedColumn<double> hargaSatuan = GeneratedColumn<double>(
    'harga_satuan',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subtotalMeta = const VerificationMeta(
    'subtotal',
  );
  @override
  late final GeneratedColumn<double> subtotal = GeneratedColumn<double>(
    'subtotal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _satuanIdMeta = const VerificationMeta(
    'satuanId',
  );
  @override
  late final GeneratedColumn<int> satuanId = GeneratedColumn<int>(
    'satuan_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES satuan_produk_table (id)',
    ),
  );
  static const VerificationMeta _konversiMeta = const VerificationMeta(
    'konversi',
  );
  @override
  late final GeneratedColumn<double> konversi = GeneratedColumn<double>(
    'konversi',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    pembelianId,
    produkId,
    qty,
    hargaSatuan,
    subtotal,
    satuanId,
    konversi,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'item_pembelian_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemPembelianTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('pembelian_id')) {
      context.handle(
        _pembelianIdMeta,
        pembelianId.isAcceptableOrUnknown(
          data['pembelian_id']!,
          _pembelianIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pembelianIdMeta);
    }
    if (data.containsKey('produk_id')) {
      context.handle(
        _produkIdMeta,
        produkId.isAcceptableOrUnknown(data['produk_id']!, _produkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_produkIdMeta);
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    if (data.containsKey('harga_satuan')) {
      context.handle(
        _hargaSatuanMeta,
        hargaSatuan.isAcceptableOrUnknown(
          data['harga_satuan']!,
          _hargaSatuanMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hargaSatuanMeta);
    }
    if (data.containsKey('subtotal')) {
      context.handle(
        _subtotalMeta,
        subtotal.isAcceptableOrUnknown(data['subtotal']!, _subtotalMeta),
      );
    } else if (isInserting) {
      context.missing(_subtotalMeta);
    }
    if (data.containsKey('satuan_id')) {
      context.handle(
        _satuanIdMeta,
        satuanId.isAcceptableOrUnknown(data['satuan_id']!, _satuanIdMeta),
      );
    }
    if (data.containsKey('konversi')) {
      context.handle(
        _konversiMeta,
        konversi.isAcceptableOrUnknown(data['konversi']!, _konversiMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItemPembelianTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemPembelianTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      pembelianId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pembelian_id'],
      )!,
      produkId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}produk_id'],
      )!,
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}qty'],
      )!,
      hargaSatuan: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}harga_satuan'],
      )!,
      subtotal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}subtotal'],
      )!,
      satuanId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}satuan_id'],
      ),
      konversi: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}konversi'],
      )!,
    );
  }

  @override
  $ItemPembelianTableTable createAlias(String alias) {
    return $ItemPembelianTableTable(attachedDatabase, alias);
  }
}

class ItemPembelianTableData extends DataClass
    implements Insertable<ItemPembelianTableData> {
  final int id;
  final int pembelianId;
  final int produkId;
  final int qty;
  final double hargaSatuan;
  final double subtotal;
  final int? satuanId;
  final double konversi;
  const ItemPembelianTableData({
    required this.id,
    required this.pembelianId,
    required this.produkId,
    required this.qty,
    required this.hargaSatuan,
    required this.subtotal,
    this.satuanId,
    required this.konversi,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['pembelian_id'] = Variable<int>(pembelianId);
    map['produk_id'] = Variable<int>(produkId);
    map['qty'] = Variable<int>(qty);
    map['harga_satuan'] = Variable<double>(hargaSatuan);
    map['subtotal'] = Variable<double>(subtotal);
    if (!nullToAbsent || satuanId != null) {
      map['satuan_id'] = Variable<int>(satuanId);
    }
    map['konversi'] = Variable<double>(konversi);
    return map;
  }

  ItemPembelianTableCompanion toCompanion(bool nullToAbsent) {
    return ItemPembelianTableCompanion(
      id: Value(id),
      pembelianId: Value(pembelianId),
      produkId: Value(produkId),
      qty: Value(qty),
      hargaSatuan: Value(hargaSatuan),
      subtotal: Value(subtotal),
      satuanId: satuanId == null && nullToAbsent
          ? const Value.absent()
          : Value(satuanId),
      konversi: Value(konversi),
    );
  }

  factory ItemPembelianTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemPembelianTableData(
      id: serializer.fromJson<int>(json['id']),
      pembelianId: serializer.fromJson<int>(json['pembelianId']),
      produkId: serializer.fromJson<int>(json['produkId']),
      qty: serializer.fromJson<int>(json['qty']),
      hargaSatuan: serializer.fromJson<double>(json['hargaSatuan']),
      subtotal: serializer.fromJson<double>(json['subtotal']),
      satuanId: serializer.fromJson<int?>(json['satuanId']),
      konversi: serializer.fromJson<double>(json['konversi']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'pembelianId': serializer.toJson<int>(pembelianId),
      'produkId': serializer.toJson<int>(produkId),
      'qty': serializer.toJson<int>(qty),
      'hargaSatuan': serializer.toJson<double>(hargaSatuan),
      'subtotal': serializer.toJson<double>(subtotal),
      'satuanId': serializer.toJson<int?>(satuanId),
      'konversi': serializer.toJson<double>(konversi),
    };
  }

  ItemPembelianTableData copyWith({
    int? id,
    int? pembelianId,
    int? produkId,
    int? qty,
    double? hargaSatuan,
    double? subtotal,
    Value<int?> satuanId = const Value.absent(),
    double? konversi,
  }) => ItemPembelianTableData(
    id: id ?? this.id,
    pembelianId: pembelianId ?? this.pembelianId,
    produkId: produkId ?? this.produkId,
    qty: qty ?? this.qty,
    hargaSatuan: hargaSatuan ?? this.hargaSatuan,
    subtotal: subtotal ?? this.subtotal,
    satuanId: satuanId.present ? satuanId.value : this.satuanId,
    konversi: konversi ?? this.konversi,
  );
  ItemPembelianTableData copyWithCompanion(ItemPembelianTableCompanion data) {
    return ItemPembelianTableData(
      id: data.id.present ? data.id.value : this.id,
      pembelianId: data.pembelianId.present
          ? data.pembelianId.value
          : this.pembelianId,
      produkId: data.produkId.present ? data.produkId.value : this.produkId,
      qty: data.qty.present ? data.qty.value : this.qty,
      hargaSatuan: data.hargaSatuan.present
          ? data.hargaSatuan.value
          : this.hargaSatuan,
      subtotal: data.subtotal.present ? data.subtotal.value : this.subtotal,
      satuanId: data.satuanId.present ? data.satuanId.value : this.satuanId,
      konversi: data.konversi.present ? data.konversi.value : this.konversi,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemPembelianTableData(')
          ..write('id: $id, ')
          ..write('pembelianId: $pembelianId, ')
          ..write('produkId: $produkId, ')
          ..write('qty: $qty, ')
          ..write('hargaSatuan: $hargaSatuan, ')
          ..write('subtotal: $subtotal, ')
          ..write('satuanId: $satuanId, ')
          ..write('konversi: $konversi')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    pembelianId,
    produkId,
    qty,
    hargaSatuan,
    subtotal,
    satuanId,
    konversi,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemPembelianTableData &&
          other.id == this.id &&
          other.pembelianId == this.pembelianId &&
          other.produkId == this.produkId &&
          other.qty == this.qty &&
          other.hargaSatuan == this.hargaSatuan &&
          other.subtotal == this.subtotal &&
          other.satuanId == this.satuanId &&
          other.konversi == this.konversi);
}

class ItemPembelianTableCompanion
    extends UpdateCompanion<ItemPembelianTableData> {
  final Value<int> id;
  final Value<int> pembelianId;
  final Value<int> produkId;
  final Value<int> qty;
  final Value<double> hargaSatuan;
  final Value<double> subtotal;
  final Value<int?> satuanId;
  final Value<double> konversi;
  const ItemPembelianTableCompanion({
    this.id = const Value.absent(),
    this.pembelianId = const Value.absent(),
    this.produkId = const Value.absent(),
    this.qty = const Value.absent(),
    this.hargaSatuan = const Value.absent(),
    this.subtotal = const Value.absent(),
    this.satuanId = const Value.absent(),
    this.konversi = const Value.absent(),
  });
  ItemPembelianTableCompanion.insert({
    this.id = const Value.absent(),
    required int pembelianId,
    required int produkId,
    required int qty,
    required double hargaSatuan,
    required double subtotal,
    this.satuanId = const Value.absent(),
    this.konversi = const Value.absent(),
  }) : pembelianId = Value(pembelianId),
       produkId = Value(produkId),
       qty = Value(qty),
       hargaSatuan = Value(hargaSatuan),
       subtotal = Value(subtotal);
  static Insertable<ItemPembelianTableData> custom({
    Expression<int>? id,
    Expression<int>? pembelianId,
    Expression<int>? produkId,
    Expression<int>? qty,
    Expression<double>? hargaSatuan,
    Expression<double>? subtotal,
    Expression<int>? satuanId,
    Expression<double>? konversi,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (pembelianId != null) 'pembelian_id': pembelianId,
      if (produkId != null) 'produk_id': produkId,
      if (qty != null) 'qty': qty,
      if (hargaSatuan != null) 'harga_satuan': hargaSatuan,
      if (subtotal != null) 'subtotal': subtotal,
      if (satuanId != null) 'satuan_id': satuanId,
      if (konversi != null) 'konversi': konversi,
    });
  }

  ItemPembelianTableCompanion copyWith({
    Value<int>? id,
    Value<int>? pembelianId,
    Value<int>? produkId,
    Value<int>? qty,
    Value<double>? hargaSatuan,
    Value<double>? subtotal,
    Value<int?>? satuanId,
    Value<double>? konversi,
  }) {
    return ItemPembelianTableCompanion(
      id: id ?? this.id,
      pembelianId: pembelianId ?? this.pembelianId,
      produkId: produkId ?? this.produkId,
      qty: qty ?? this.qty,
      hargaSatuan: hargaSatuan ?? this.hargaSatuan,
      subtotal: subtotal ?? this.subtotal,
      satuanId: satuanId ?? this.satuanId,
      konversi: konversi ?? this.konversi,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (pembelianId.present) {
      map['pembelian_id'] = Variable<int>(pembelianId.value);
    }
    if (produkId.present) {
      map['produk_id'] = Variable<int>(produkId.value);
    }
    if (qty.present) {
      map['qty'] = Variable<int>(qty.value);
    }
    if (hargaSatuan.present) {
      map['harga_satuan'] = Variable<double>(hargaSatuan.value);
    }
    if (subtotal.present) {
      map['subtotal'] = Variable<double>(subtotal.value);
    }
    if (satuanId.present) {
      map['satuan_id'] = Variable<int>(satuanId.value);
    }
    if (konversi.present) {
      map['konversi'] = Variable<double>(konversi.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemPembelianTableCompanion(')
          ..write('id: $id, ')
          ..write('pembelianId: $pembelianId, ')
          ..write('produkId: $produkId, ')
          ..write('qty: $qty, ')
          ..write('hargaSatuan: $hargaSatuan, ')
          ..write('subtotal: $subtotal, ')
          ..write('satuanId: $satuanId, ')
          ..write('konversi: $konversi')
          ..write(')'))
        .toString();
  }
}

class $PendingPembelianTableTable extends PendingPembelianTable
    with TableInfo<$PendingPembelianTableTable, PendingPembelianTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingPembelianTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<int> supplierId = GeneratedColumn<int>(
    'supplier_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES supplier_table (id)',
    ),
  );
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<double> total = GeneratedColumn<double>(
    'total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diskonTipeMeta = const VerificationMeta(
    'diskonTipe',
  );
  @override
  late final GeneratedColumn<String> diskonTipe = GeneratedColumn<String>(
    'diskon_tipe',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _diskonPersenMeta = const VerificationMeta(
    'diskonPersen',
  );
  @override
  late final GeneratedColumn<double> diskonPersen = GeneratedColumn<double>(
    'diskon_persen',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _diskonNominalMeta = const VerificationMeta(
    'diskonNominal',
  );
  @override
  late final GeneratedColumn<double> diskonNominal = GeneratedColumn<double>(
    'diskon_nominal',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isPpnEnabledMeta = const VerificationMeta(
    'isPpnEnabled',
  );
  @override
  late final GeneratedColumn<bool> isPpnEnabled = GeneratedColumn<bool>(
    'is_ppn_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_ppn_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _ppnPercentMeta = const VerificationMeta(
    'ppnPercent',
  );
  @override
  late final GeneratedColumn<double> ppnPercent = GeneratedColumn<double>(
    'ppn_percent',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    supplierId,
    total,
    diskonTipe,
    diskonPersen,
    diskonNominal,
    isPpnEnabled,
    ppnPercent,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_pembelian_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingPembelianTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('total')) {
      context.handle(
        _totalMeta,
        total.isAcceptableOrUnknown(data['total']!, _totalMeta),
      );
    } else if (isInserting) {
      context.missing(_totalMeta);
    }
    if (data.containsKey('diskon_tipe')) {
      context.handle(
        _diskonTipeMeta,
        diskonTipe.isAcceptableOrUnknown(data['diskon_tipe']!, _diskonTipeMeta),
      );
    }
    if (data.containsKey('diskon_persen')) {
      context.handle(
        _diskonPersenMeta,
        diskonPersen.isAcceptableOrUnknown(
          data['diskon_persen']!,
          _diskonPersenMeta,
        ),
      );
    }
    if (data.containsKey('diskon_nominal')) {
      context.handle(
        _diskonNominalMeta,
        diskonNominal.isAcceptableOrUnknown(
          data['diskon_nominal']!,
          _diskonNominalMeta,
        ),
      );
    }
    if (data.containsKey('is_ppn_enabled')) {
      context.handle(
        _isPpnEnabledMeta,
        isPpnEnabled.isAcceptableOrUnknown(
          data['is_ppn_enabled']!,
          _isPpnEnabledMeta,
        ),
      );
    }
    if (data.containsKey('ppn_percent')) {
      context.handle(
        _ppnPercentMeta,
        ppnPercent.isAcceptableOrUnknown(data['ppn_percent']!, _ppnPercentMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PendingPembelianTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingPembelianTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      supplierId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}supplier_id'],
      )!,
      total: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total'],
      )!,
      diskonTipe: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diskon_tipe'],
      ),
      diskonPersen: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}diskon_persen'],
      ),
      diskonNominal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}diskon_nominal'],
      ),
      isPpnEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_ppn_enabled'],
      )!,
      ppnPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ppn_percent'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PendingPembelianTableTable createAlias(String alias) {
    return $PendingPembelianTableTable(attachedDatabase, alias);
  }
}

class PendingPembelianTableData extends DataClass
    implements Insertable<PendingPembelianTableData> {
  final int id;
  final int supplierId;
  final double total;
  final String? diskonTipe;
  final double? diskonPersen;
  final double? diskonNominal;
  final bool isPpnEnabled;
  final double ppnPercent;
  final DateTime createdAt;
  const PendingPembelianTableData({
    required this.id,
    required this.supplierId,
    required this.total,
    this.diskonTipe,
    this.diskonPersen,
    this.diskonNominal,
    required this.isPpnEnabled,
    required this.ppnPercent,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['supplier_id'] = Variable<int>(supplierId);
    map['total'] = Variable<double>(total);
    if (!nullToAbsent || diskonTipe != null) {
      map['diskon_tipe'] = Variable<String>(diskonTipe);
    }
    if (!nullToAbsent || diskonPersen != null) {
      map['diskon_persen'] = Variable<double>(diskonPersen);
    }
    if (!nullToAbsent || diskonNominal != null) {
      map['diskon_nominal'] = Variable<double>(diskonNominal);
    }
    map['is_ppn_enabled'] = Variable<bool>(isPpnEnabled);
    map['ppn_percent'] = Variable<double>(ppnPercent);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PendingPembelianTableCompanion toCompanion(bool nullToAbsent) {
    return PendingPembelianTableCompanion(
      id: Value(id),
      supplierId: Value(supplierId),
      total: Value(total),
      diskonTipe: diskonTipe == null && nullToAbsent
          ? const Value.absent()
          : Value(diskonTipe),
      diskonPersen: diskonPersen == null && nullToAbsent
          ? const Value.absent()
          : Value(diskonPersen),
      diskonNominal: diskonNominal == null && nullToAbsent
          ? const Value.absent()
          : Value(diskonNominal),
      isPpnEnabled: Value(isPpnEnabled),
      ppnPercent: Value(ppnPercent),
      createdAt: Value(createdAt),
    );
  }

  factory PendingPembelianTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingPembelianTableData(
      id: serializer.fromJson<int>(json['id']),
      supplierId: serializer.fromJson<int>(json['supplierId']),
      total: serializer.fromJson<double>(json['total']),
      diskonTipe: serializer.fromJson<String?>(json['diskonTipe']),
      diskonPersen: serializer.fromJson<double?>(json['diskonPersen']),
      diskonNominal: serializer.fromJson<double?>(json['diskonNominal']),
      isPpnEnabled: serializer.fromJson<bool>(json['isPpnEnabled']),
      ppnPercent: serializer.fromJson<double>(json['ppnPercent']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'supplierId': serializer.toJson<int>(supplierId),
      'total': serializer.toJson<double>(total),
      'diskonTipe': serializer.toJson<String?>(diskonTipe),
      'diskonPersen': serializer.toJson<double?>(diskonPersen),
      'diskonNominal': serializer.toJson<double?>(diskonNominal),
      'isPpnEnabled': serializer.toJson<bool>(isPpnEnabled),
      'ppnPercent': serializer.toJson<double>(ppnPercent),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PendingPembelianTableData copyWith({
    int? id,
    int? supplierId,
    double? total,
    Value<String?> diskonTipe = const Value.absent(),
    Value<double?> diskonPersen = const Value.absent(),
    Value<double?> diskonNominal = const Value.absent(),
    bool? isPpnEnabled,
    double? ppnPercent,
    DateTime? createdAt,
  }) => PendingPembelianTableData(
    id: id ?? this.id,
    supplierId: supplierId ?? this.supplierId,
    total: total ?? this.total,
    diskonTipe: diskonTipe.present ? diskonTipe.value : this.diskonTipe,
    diskonPersen: diskonPersen.present ? diskonPersen.value : this.diskonPersen,
    diskonNominal: diskonNominal.present
        ? diskonNominal.value
        : this.diskonNominal,
    isPpnEnabled: isPpnEnabled ?? this.isPpnEnabled,
    ppnPercent: ppnPercent ?? this.ppnPercent,
    createdAt: createdAt ?? this.createdAt,
  );
  PendingPembelianTableData copyWithCompanion(
    PendingPembelianTableCompanion data,
  ) {
    return PendingPembelianTableData(
      id: data.id.present ? data.id.value : this.id,
      supplierId: data.supplierId.present
          ? data.supplierId.value
          : this.supplierId,
      total: data.total.present ? data.total.value : this.total,
      diskonTipe: data.diskonTipe.present
          ? data.diskonTipe.value
          : this.diskonTipe,
      diskonPersen: data.diskonPersen.present
          ? data.diskonPersen.value
          : this.diskonPersen,
      diskonNominal: data.diskonNominal.present
          ? data.diskonNominal.value
          : this.diskonNominal,
      isPpnEnabled: data.isPpnEnabled.present
          ? data.isPpnEnabled.value
          : this.isPpnEnabled,
      ppnPercent: data.ppnPercent.present
          ? data.ppnPercent.value
          : this.ppnPercent,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingPembelianTableData(')
          ..write('id: $id, ')
          ..write('supplierId: $supplierId, ')
          ..write('total: $total, ')
          ..write('diskonTipe: $diskonTipe, ')
          ..write('diskonPersen: $diskonPersen, ')
          ..write('diskonNominal: $diskonNominal, ')
          ..write('isPpnEnabled: $isPpnEnabled, ')
          ..write('ppnPercent: $ppnPercent, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    supplierId,
    total,
    diskonTipe,
    diskonPersen,
    diskonNominal,
    isPpnEnabled,
    ppnPercent,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingPembelianTableData &&
          other.id == this.id &&
          other.supplierId == this.supplierId &&
          other.total == this.total &&
          other.diskonTipe == this.diskonTipe &&
          other.diskonPersen == this.diskonPersen &&
          other.diskonNominal == this.diskonNominal &&
          other.isPpnEnabled == this.isPpnEnabled &&
          other.ppnPercent == this.ppnPercent &&
          other.createdAt == this.createdAt);
}

class PendingPembelianTableCompanion
    extends UpdateCompanion<PendingPembelianTableData> {
  final Value<int> id;
  final Value<int> supplierId;
  final Value<double> total;
  final Value<String?> diskonTipe;
  final Value<double?> diskonPersen;
  final Value<double?> diskonNominal;
  final Value<bool> isPpnEnabled;
  final Value<double> ppnPercent;
  final Value<DateTime> createdAt;
  const PendingPembelianTableCompanion({
    this.id = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.total = const Value.absent(),
    this.diskonTipe = const Value.absent(),
    this.diskonPersen = const Value.absent(),
    this.diskonNominal = const Value.absent(),
    this.isPpnEnabled = const Value.absent(),
    this.ppnPercent = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  PendingPembelianTableCompanion.insert({
    this.id = const Value.absent(),
    required int supplierId,
    required double total,
    this.diskonTipe = const Value.absent(),
    this.diskonPersen = const Value.absent(),
    this.diskonNominal = const Value.absent(),
    this.isPpnEnabled = const Value.absent(),
    this.ppnPercent = const Value.absent(),
    required DateTime createdAt,
  }) : supplierId = Value(supplierId),
       total = Value(total),
       createdAt = Value(createdAt);
  static Insertable<PendingPembelianTableData> custom({
    Expression<int>? id,
    Expression<int>? supplierId,
    Expression<double>? total,
    Expression<String>? diskonTipe,
    Expression<double>? diskonPersen,
    Expression<double>? diskonNominal,
    Expression<bool>? isPpnEnabled,
    Expression<double>? ppnPercent,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (supplierId != null) 'supplier_id': supplierId,
      if (total != null) 'total': total,
      if (diskonTipe != null) 'diskon_tipe': diskonTipe,
      if (diskonPersen != null) 'diskon_persen': diskonPersen,
      if (diskonNominal != null) 'diskon_nominal': diskonNominal,
      if (isPpnEnabled != null) 'is_ppn_enabled': isPpnEnabled,
      if (ppnPercent != null) 'ppn_percent': ppnPercent,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  PendingPembelianTableCompanion copyWith({
    Value<int>? id,
    Value<int>? supplierId,
    Value<double>? total,
    Value<String?>? diskonTipe,
    Value<double?>? diskonPersen,
    Value<double?>? diskonNominal,
    Value<bool>? isPpnEnabled,
    Value<double>? ppnPercent,
    Value<DateTime>? createdAt,
  }) {
    return PendingPembelianTableCompanion(
      id: id ?? this.id,
      supplierId: supplierId ?? this.supplierId,
      total: total ?? this.total,
      diskonTipe: diskonTipe ?? this.diskonTipe,
      diskonPersen: diskonPersen ?? this.diskonPersen,
      diskonNominal: diskonNominal ?? this.diskonNominal,
      isPpnEnabled: isPpnEnabled ?? this.isPpnEnabled,
      ppnPercent: ppnPercent ?? this.ppnPercent,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<int>(supplierId.value);
    }
    if (total.present) {
      map['total'] = Variable<double>(total.value);
    }
    if (diskonTipe.present) {
      map['diskon_tipe'] = Variable<String>(diskonTipe.value);
    }
    if (diskonPersen.present) {
      map['diskon_persen'] = Variable<double>(diskonPersen.value);
    }
    if (diskonNominal.present) {
      map['diskon_nominal'] = Variable<double>(diskonNominal.value);
    }
    if (isPpnEnabled.present) {
      map['is_ppn_enabled'] = Variable<bool>(isPpnEnabled.value);
    }
    if (ppnPercent.present) {
      map['ppn_percent'] = Variable<double>(ppnPercent.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingPembelianTableCompanion(')
          ..write('id: $id, ')
          ..write('supplierId: $supplierId, ')
          ..write('total: $total, ')
          ..write('diskonTipe: $diskonTipe, ')
          ..write('diskonPersen: $diskonPersen, ')
          ..write('diskonNominal: $diskonNominal, ')
          ..write('isPpnEnabled: $isPpnEnabled, ')
          ..write('ppnPercent: $ppnPercent, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $PendingPembelianItemTableTable extends PendingPembelianItemTable
    with
        TableInfo<
          $PendingPembelianItemTableTable,
          PendingPembelianItemTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingPembelianItemTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _pendingIdMeta = const VerificationMeta(
    'pendingId',
  );
  @override
  late final GeneratedColumn<int> pendingId = GeneratedColumn<int>(
    'pending_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pending_pembelian_table (id)',
    ),
  );
  static const VerificationMeta _produkIdMeta = const VerificationMeta(
    'produkId',
  );
  @override
  late final GeneratedColumn<int> produkId = GeneratedColumn<int>(
    'produk_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES produk_table (id)',
    ),
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<int> qty = GeneratedColumn<int>(
    'qty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaSatuanMeta = const VerificationMeta(
    'hargaSatuan',
  );
  @override
  late final GeneratedColumn<double> hargaSatuan = GeneratedColumn<double>(
    'harga_satuan',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subtotalMeta = const VerificationMeta(
    'subtotal',
  );
  @override
  late final GeneratedColumn<double> subtotal = GeneratedColumn<double>(
    'subtotal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _satuanIdMeta = const VerificationMeta(
    'satuanId',
  );
  @override
  late final GeneratedColumn<int> satuanId = GeneratedColumn<int>(
    'satuan_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES satuan_produk_table (id)',
    ),
  );
  static const VerificationMeta _konversiMeta = const VerificationMeta(
    'konversi',
  );
  @override
  late final GeneratedColumn<double> konversi = GeneratedColumn<double>(
    'konversi',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    pendingId,
    produkId,
    qty,
    hargaSatuan,
    subtotal,
    satuanId,
    konversi,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_pembelian_item_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingPembelianItemTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('pending_id')) {
      context.handle(
        _pendingIdMeta,
        pendingId.isAcceptableOrUnknown(data['pending_id']!, _pendingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pendingIdMeta);
    }
    if (data.containsKey('produk_id')) {
      context.handle(
        _produkIdMeta,
        produkId.isAcceptableOrUnknown(data['produk_id']!, _produkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_produkIdMeta);
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    if (data.containsKey('harga_satuan')) {
      context.handle(
        _hargaSatuanMeta,
        hargaSatuan.isAcceptableOrUnknown(
          data['harga_satuan']!,
          _hargaSatuanMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hargaSatuanMeta);
    }
    if (data.containsKey('subtotal')) {
      context.handle(
        _subtotalMeta,
        subtotal.isAcceptableOrUnknown(data['subtotal']!, _subtotalMeta),
      );
    } else if (isInserting) {
      context.missing(_subtotalMeta);
    }
    if (data.containsKey('satuan_id')) {
      context.handle(
        _satuanIdMeta,
        satuanId.isAcceptableOrUnknown(data['satuan_id']!, _satuanIdMeta),
      );
    }
    if (data.containsKey('konversi')) {
      context.handle(
        _konversiMeta,
        konversi.isAcceptableOrUnknown(data['konversi']!, _konversiMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PendingPembelianItemTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingPembelianItemTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      pendingId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pending_id'],
      )!,
      produkId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}produk_id'],
      )!,
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}qty'],
      )!,
      hargaSatuan: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}harga_satuan'],
      )!,
      subtotal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}subtotal'],
      )!,
      satuanId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}satuan_id'],
      ),
      konversi: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}konversi'],
      )!,
    );
  }

  @override
  $PendingPembelianItemTableTable createAlias(String alias) {
    return $PendingPembelianItemTableTable(attachedDatabase, alias);
  }
}

class PendingPembelianItemTableData extends DataClass
    implements Insertable<PendingPembelianItemTableData> {
  final int id;
  final int pendingId;
  final int produkId;
  final int qty;
  final double hargaSatuan;
  final double subtotal;
  final int? satuanId;
  final double konversi;
  const PendingPembelianItemTableData({
    required this.id,
    required this.pendingId,
    required this.produkId,
    required this.qty,
    required this.hargaSatuan,
    required this.subtotal,
    this.satuanId,
    required this.konversi,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['pending_id'] = Variable<int>(pendingId);
    map['produk_id'] = Variable<int>(produkId);
    map['qty'] = Variable<int>(qty);
    map['harga_satuan'] = Variable<double>(hargaSatuan);
    map['subtotal'] = Variable<double>(subtotal);
    if (!nullToAbsent || satuanId != null) {
      map['satuan_id'] = Variable<int>(satuanId);
    }
    map['konversi'] = Variable<double>(konversi);
    return map;
  }

  PendingPembelianItemTableCompanion toCompanion(bool nullToAbsent) {
    return PendingPembelianItemTableCompanion(
      id: Value(id),
      pendingId: Value(pendingId),
      produkId: Value(produkId),
      qty: Value(qty),
      hargaSatuan: Value(hargaSatuan),
      subtotal: Value(subtotal),
      satuanId: satuanId == null && nullToAbsent
          ? const Value.absent()
          : Value(satuanId),
      konversi: Value(konversi),
    );
  }

  factory PendingPembelianItemTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingPembelianItemTableData(
      id: serializer.fromJson<int>(json['id']),
      pendingId: serializer.fromJson<int>(json['pendingId']),
      produkId: serializer.fromJson<int>(json['produkId']),
      qty: serializer.fromJson<int>(json['qty']),
      hargaSatuan: serializer.fromJson<double>(json['hargaSatuan']),
      subtotal: serializer.fromJson<double>(json['subtotal']),
      satuanId: serializer.fromJson<int?>(json['satuanId']),
      konversi: serializer.fromJson<double>(json['konversi']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'pendingId': serializer.toJson<int>(pendingId),
      'produkId': serializer.toJson<int>(produkId),
      'qty': serializer.toJson<int>(qty),
      'hargaSatuan': serializer.toJson<double>(hargaSatuan),
      'subtotal': serializer.toJson<double>(subtotal),
      'satuanId': serializer.toJson<int?>(satuanId),
      'konversi': serializer.toJson<double>(konversi),
    };
  }

  PendingPembelianItemTableData copyWith({
    int? id,
    int? pendingId,
    int? produkId,
    int? qty,
    double? hargaSatuan,
    double? subtotal,
    Value<int?> satuanId = const Value.absent(),
    double? konversi,
  }) => PendingPembelianItemTableData(
    id: id ?? this.id,
    pendingId: pendingId ?? this.pendingId,
    produkId: produkId ?? this.produkId,
    qty: qty ?? this.qty,
    hargaSatuan: hargaSatuan ?? this.hargaSatuan,
    subtotal: subtotal ?? this.subtotal,
    satuanId: satuanId.present ? satuanId.value : this.satuanId,
    konversi: konversi ?? this.konversi,
  );
  PendingPembelianItemTableData copyWithCompanion(
    PendingPembelianItemTableCompanion data,
  ) {
    return PendingPembelianItemTableData(
      id: data.id.present ? data.id.value : this.id,
      pendingId: data.pendingId.present ? data.pendingId.value : this.pendingId,
      produkId: data.produkId.present ? data.produkId.value : this.produkId,
      qty: data.qty.present ? data.qty.value : this.qty,
      hargaSatuan: data.hargaSatuan.present
          ? data.hargaSatuan.value
          : this.hargaSatuan,
      subtotal: data.subtotal.present ? data.subtotal.value : this.subtotal,
      satuanId: data.satuanId.present ? data.satuanId.value : this.satuanId,
      konversi: data.konversi.present ? data.konversi.value : this.konversi,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingPembelianItemTableData(')
          ..write('id: $id, ')
          ..write('pendingId: $pendingId, ')
          ..write('produkId: $produkId, ')
          ..write('qty: $qty, ')
          ..write('hargaSatuan: $hargaSatuan, ')
          ..write('subtotal: $subtotal, ')
          ..write('satuanId: $satuanId, ')
          ..write('konversi: $konversi')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    pendingId,
    produkId,
    qty,
    hargaSatuan,
    subtotal,
    satuanId,
    konversi,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingPembelianItemTableData &&
          other.id == this.id &&
          other.pendingId == this.pendingId &&
          other.produkId == this.produkId &&
          other.qty == this.qty &&
          other.hargaSatuan == this.hargaSatuan &&
          other.subtotal == this.subtotal &&
          other.satuanId == this.satuanId &&
          other.konversi == this.konversi);
}

class PendingPembelianItemTableCompanion
    extends UpdateCompanion<PendingPembelianItemTableData> {
  final Value<int> id;
  final Value<int> pendingId;
  final Value<int> produkId;
  final Value<int> qty;
  final Value<double> hargaSatuan;
  final Value<double> subtotal;
  final Value<int?> satuanId;
  final Value<double> konversi;
  const PendingPembelianItemTableCompanion({
    this.id = const Value.absent(),
    this.pendingId = const Value.absent(),
    this.produkId = const Value.absent(),
    this.qty = const Value.absent(),
    this.hargaSatuan = const Value.absent(),
    this.subtotal = const Value.absent(),
    this.satuanId = const Value.absent(),
    this.konversi = const Value.absent(),
  });
  PendingPembelianItemTableCompanion.insert({
    this.id = const Value.absent(),
    required int pendingId,
    required int produkId,
    required int qty,
    required double hargaSatuan,
    required double subtotal,
    this.satuanId = const Value.absent(),
    this.konversi = const Value.absent(),
  }) : pendingId = Value(pendingId),
       produkId = Value(produkId),
       qty = Value(qty),
       hargaSatuan = Value(hargaSatuan),
       subtotal = Value(subtotal);
  static Insertable<PendingPembelianItemTableData> custom({
    Expression<int>? id,
    Expression<int>? pendingId,
    Expression<int>? produkId,
    Expression<int>? qty,
    Expression<double>? hargaSatuan,
    Expression<double>? subtotal,
    Expression<int>? satuanId,
    Expression<double>? konversi,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (pendingId != null) 'pending_id': pendingId,
      if (produkId != null) 'produk_id': produkId,
      if (qty != null) 'qty': qty,
      if (hargaSatuan != null) 'harga_satuan': hargaSatuan,
      if (subtotal != null) 'subtotal': subtotal,
      if (satuanId != null) 'satuan_id': satuanId,
      if (konversi != null) 'konversi': konversi,
    });
  }

  PendingPembelianItemTableCompanion copyWith({
    Value<int>? id,
    Value<int>? pendingId,
    Value<int>? produkId,
    Value<int>? qty,
    Value<double>? hargaSatuan,
    Value<double>? subtotal,
    Value<int?>? satuanId,
    Value<double>? konversi,
  }) {
    return PendingPembelianItemTableCompanion(
      id: id ?? this.id,
      pendingId: pendingId ?? this.pendingId,
      produkId: produkId ?? this.produkId,
      qty: qty ?? this.qty,
      hargaSatuan: hargaSatuan ?? this.hargaSatuan,
      subtotal: subtotal ?? this.subtotal,
      satuanId: satuanId ?? this.satuanId,
      konversi: konversi ?? this.konversi,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (pendingId.present) {
      map['pending_id'] = Variable<int>(pendingId.value);
    }
    if (produkId.present) {
      map['produk_id'] = Variable<int>(produkId.value);
    }
    if (qty.present) {
      map['qty'] = Variable<int>(qty.value);
    }
    if (hargaSatuan.present) {
      map['harga_satuan'] = Variable<double>(hargaSatuan.value);
    }
    if (subtotal.present) {
      map['subtotal'] = Variable<double>(subtotal.value);
    }
    if (satuanId.present) {
      map['satuan_id'] = Variable<int>(satuanId.value);
    }
    if (konversi.present) {
      map['konversi'] = Variable<double>(konversi.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingPembelianItemTableCompanion(')
          ..write('id: $id, ')
          ..write('pendingId: $pendingId, ')
          ..write('produkId: $produkId, ')
          ..write('qty: $qty, ')
          ..write('hargaSatuan: $hargaSatuan, ')
          ..write('subtotal: $subtotal, ')
          ..write('satuanId: $satuanId, ')
          ..write('konversi: $konversi')
          ..write(')'))
        .toString();
  }
}

class $HutangPiutangTableTable extends HutangPiutangTable
    with TableInfo<$HutangPiutangTableTable, HutangPiutangTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HutangPiutangTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _transaksiIdMeta = const VerificationMeta(
    'transaksiId',
  );
  @override
  late final GeneratedColumn<int> transaksiId = GeneratedColumn<int>(
    'transaksi_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<int> supplierId = GeneratedColumn<int>(
    'supplier_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES supplier_table (id)',
    ),
  );
  static const VerificationMeta _pelangganIdMeta = const VerificationMeta(
    'pelangganId',
  );
  @override
  late final GeneratedColumn<int> pelangganId = GeneratedColumn<int>(
    'pelanggan_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pelanggan_table (id)',
    ),
  );
  static const VerificationMeta _jumlahMeta = const VerificationMeta('jumlah');
  @override
  late final GeneratedColumn<double> jumlah = GeneratedColumn<double>(
    'jumlah',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jatuhTempoMeta = const VerificationMeta(
    'jatuhTempo',
  );
  @override
  late final GeneratedColumn<DateTime> jatuhTempo = GeneratedColumn<DateTime>(
    'jatuh_tempo',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    transaksiId,
    supplierId,
    pelangganId,
    jumlah,
    status,
    jatuhTempo,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hutang_piutang_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<HutangPiutangTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('transaksi_id')) {
      context.handle(
        _transaksiIdMeta,
        transaksiId.isAcceptableOrUnknown(
          data['transaksi_id']!,
          _transaksiIdMeta,
        ),
      );
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    }
    if (data.containsKey('pelanggan_id')) {
      context.handle(
        _pelangganIdMeta,
        pelangganId.isAcceptableOrUnknown(
          data['pelanggan_id']!,
          _pelangganIdMeta,
        ),
      );
    }
    if (data.containsKey('jumlah')) {
      context.handle(
        _jumlahMeta,
        jumlah.isAcceptableOrUnknown(data['jumlah']!, _jumlahMeta),
      );
    } else if (isInserting) {
      context.missing(_jumlahMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('jatuh_tempo')) {
      context.handle(
        _jatuhTempoMeta,
        jatuhTempo.isAcceptableOrUnknown(data['jatuh_tempo']!, _jatuhTempoMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HutangPiutangTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HutangPiutangTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      transaksiId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}transaksi_id'],
      ),
      supplierId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}supplier_id'],
      ),
      pelangganId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pelanggan_id'],
      ),
      jumlah: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}jumlah'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      jatuhTempo: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}jatuh_tempo'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $HutangPiutangTableTable createAlias(String alias) {
    return $HutangPiutangTableTable(attachedDatabase, alias);
  }
}

class HutangPiutangTableData extends DataClass
    implements Insertable<HutangPiutangTableData> {
  final int id;
  final int? transaksiId;
  final int? supplierId;
  final int? pelangganId;
  final double jumlah;
  final String status;
  final DateTime? jatuhTempo;
  final DateTime createdAt;
  const HutangPiutangTableData({
    required this.id,
    this.transaksiId,
    this.supplierId,
    this.pelangganId,
    required this.jumlah,
    required this.status,
    this.jatuhTempo,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || transaksiId != null) {
      map['transaksi_id'] = Variable<int>(transaksiId);
    }
    if (!nullToAbsent || supplierId != null) {
      map['supplier_id'] = Variable<int>(supplierId);
    }
    if (!nullToAbsent || pelangganId != null) {
      map['pelanggan_id'] = Variable<int>(pelangganId);
    }
    map['jumlah'] = Variable<double>(jumlah);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || jatuhTempo != null) {
      map['jatuh_tempo'] = Variable<DateTime>(jatuhTempo);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  HutangPiutangTableCompanion toCompanion(bool nullToAbsent) {
    return HutangPiutangTableCompanion(
      id: Value(id),
      transaksiId: transaksiId == null && nullToAbsent
          ? const Value.absent()
          : Value(transaksiId),
      supplierId: supplierId == null && nullToAbsent
          ? const Value.absent()
          : Value(supplierId),
      pelangganId: pelangganId == null && nullToAbsent
          ? const Value.absent()
          : Value(pelangganId),
      jumlah: Value(jumlah),
      status: Value(status),
      jatuhTempo: jatuhTempo == null && nullToAbsent
          ? const Value.absent()
          : Value(jatuhTempo),
      createdAt: Value(createdAt),
    );
  }

  factory HutangPiutangTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HutangPiutangTableData(
      id: serializer.fromJson<int>(json['id']),
      transaksiId: serializer.fromJson<int?>(json['transaksiId']),
      supplierId: serializer.fromJson<int?>(json['supplierId']),
      pelangganId: serializer.fromJson<int?>(json['pelangganId']),
      jumlah: serializer.fromJson<double>(json['jumlah']),
      status: serializer.fromJson<String>(json['status']),
      jatuhTempo: serializer.fromJson<DateTime?>(json['jatuhTempo']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'transaksiId': serializer.toJson<int?>(transaksiId),
      'supplierId': serializer.toJson<int?>(supplierId),
      'pelangganId': serializer.toJson<int?>(pelangganId),
      'jumlah': serializer.toJson<double>(jumlah),
      'status': serializer.toJson<String>(status),
      'jatuhTempo': serializer.toJson<DateTime?>(jatuhTempo),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  HutangPiutangTableData copyWith({
    int? id,
    Value<int?> transaksiId = const Value.absent(),
    Value<int?> supplierId = const Value.absent(),
    Value<int?> pelangganId = const Value.absent(),
    double? jumlah,
    String? status,
    Value<DateTime?> jatuhTempo = const Value.absent(),
    DateTime? createdAt,
  }) => HutangPiutangTableData(
    id: id ?? this.id,
    transaksiId: transaksiId.present ? transaksiId.value : this.transaksiId,
    supplierId: supplierId.present ? supplierId.value : this.supplierId,
    pelangganId: pelangganId.present ? pelangganId.value : this.pelangganId,
    jumlah: jumlah ?? this.jumlah,
    status: status ?? this.status,
    jatuhTempo: jatuhTempo.present ? jatuhTempo.value : this.jatuhTempo,
    createdAt: createdAt ?? this.createdAt,
  );
  HutangPiutangTableData copyWithCompanion(HutangPiutangTableCompanion data) {
    return HutangPiutangTableData(
      id: data.id.present ? data.id.value : this.id,
      transaksiId: data.transaksiId.present
          ? data.transaksiId.value
          : this.transaksiId,
      supplierId: data.supplierId.present
          ? data.supplierId.value
          : this.supplierId,
      pelangganId: data.pelangganId.present
          ? data.pelangganId.value
          : this.pelangganId,
      jumlah: data.jumlah.present ? data.jumlah.value : this.jumlah,
      status: data.status.present ? data.status.value : this.status,
      jatuhTempo: data.jatuhTempo.present
          ? data.jatuhTempo.value
          : this.jatuhTempo,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HutangPiutangTableData(')
          ..write('id: $id, ')
          ..write('transaksiId: $transaksiId, ')
          ..write('supplierId: $supplierId, ')
          ..write('pelangganId: $pelangganId, ')
          ..write('jumlah: $jumlah, ')
          ..write('status: $status, ')
          ..write('jatuhTempo: $jatuhTempo, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    transaksiId,
    supplierId,
    pelangganId,
    jumlah,
    status,
    jatuhTempo,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HutangPiutangTableData &&
          other.id == this.id &&
          other.transaksiId == this.transaksiId &&
          other.supplierId == this.supplierId &&
          other.pelangganId == this.pelangganId &&
          other.jumlah == this.jumlah &&
          other.status == this.status &&
          other.jatuhTempo == this.jatuhTempo &&
          other.createdAt == this.createdAt);
}

class HutangPiutangTableCompanion
    extends UpdateCompanion<HutangPiutangTableData> {
  final Value<int> id;
  final Value<int?> transaksiId;
  final Value<int?> supplierId;
  final Value<int?> pelangganId;
  final Value<double> jumlah;
  final Value<String> status;
  final Value<DateTime?> jatuhTempo;
  final Value<DateTime> createdAt;
  const HutangPiutangTableCompanion({
    this.id = const Value.absent(),
    this.transaksiId = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.pelangganId = const Value.absent(),
    this.jumlah = const Value.absent(),
    this.status = const Value.absent(),
    this.jatuhTempo = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  HutangPiutangTableCompanion.insert({
    this.id = const Value.absent(),
    this.transaksiId = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.pelangganId = const Value.absent(),
    required double jumlah,
    required String status,
    this.jatuhTempo = const Value.absent(),
    required DateTime createdAt,
  }) : jumlah = Value(jumlah),
       status = Value(status),
       createdAt = Value(createdAt);
  static Insertable<HutangPiutangTableData> custom({
    Expression<int>? id,
    Expression<int>? transaksiId,
    Expression<int>? supplierId,
    Expression<int>? pelangganId,
    Expression<double>? jumlah,
    Expression<String>? status,
    Expression<DateTime>? jatuhTempo,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (transaksiId != null) 'transaksi_id': transaksiId,
      if (supplierId != null) 'supplier_id': supplierId,
      if (pelangganId != null) 'pelanggan_id': pelangganId,
      if (jumlah != null) 'jumlah': jumlah,
      if (status != null) 'status': status,
      if (jatuhTempo != null) 'jatuh_tempo': jatuhTempo,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  HutangPiutangTableCompanion copyWith({
    Value<int>? id,
    Value<int?>? transaksiId,
    Value<int?>? supplierId,
    Value<int?>? pelangganId,
    Value<double>? jumlah,
    Value<String>? status,
    Value<DateTime?>? jatuhTempo,
    Value<DateTime>? createdAt,
  }) {
    return HutangPiutangTableCompanion(
      id: id ?? this.id,
      transaksiId: transaksiId ?? this.transaksiId,
      supplierId: supplierId ?? this.supplierId,
      pelangganId: pelangganId ?? this.pelangganId,
      jumlah: jumlah ?? this.jumlah,
      status: status ?? this.status,
      jatuhTempo: jatuhTempo ?? this.jatuhTempo,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (transaksiId.present) {
      map['transaksi_id'] = Variable<int>(transaksiId.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<int>(supplierId.value);
    }
    if (pelangganId.present) {
      map['pelanggan_id'] = Variable<int>(pelangganId.value);
    }
    if (jumlah.present) {
      map['jumlah'] = Variable<double>(jumlah.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (jatuhTempo.present) {
      map['jatuh_tempo'] = Variable<DateTime>(jatuhTempo.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HutangPiutangTableCompanion(')
          ..write('id: $id, ')
          ..write('transaksiId: $transaksiId, ')
          ..write('supplierId: $supplierId, ')
          ..write('pelangganId: $pelangganId, ')
          ..write('jumlah: $jumlah, ')
          ..write('status: $status, ')
          ..write('jatuhTempo: $jatuhTempo, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $NotifikasiTableTable extends NotifikasiTable
    with TableInfo<$NotifikasiTableTable, NotifikasiTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotifikasiTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _judulMeta = const VerificationMeta('judul');
  @override
  late final GeneratedColumn<String> judul = GeneratedColumn<String>(
    'judul',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pesanMeta = const VerificationMeta('pesan');
  @override
  late final GeneratedColumn<String> pesan = GeneratedColumn<String>(
    'pesan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dibacaMeta = const VerificationMeta('dibaca');
  @override
  late final GeneratedColumn<bool> dibaca = GeneratedColumn<bool>(
    'dibaca',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dibaca" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, judul, pesan, dibaca, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notifikasi_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<NotifikasiTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('judul')) {
      context.handle(
        _judulMeta,
        judul.isAcceptableOrUnknown(data['judul']!, _judulMeta),
      );
    } else if (isInserting) {
      context.missing(_judulMeta);
    }
    if (data.containsKey('pesan')) {
      context.handle(
        _pesanMeta,
        pesan.isAcceptableOrUnknown(data['pesan']!, _pesanMeta),
      );
    } else if (isInserting) {
      context.missing(_pesanMeta);
    }
    if (data.containsKey('dibaca')) {
      context.handle(
        _dibacaMeta,
        dibaca.isAcceptableOrUnknown(data['dibaca']!, _dibacaMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NotifikasiTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NotifikasiTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      judul: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}judul'],
      )!,
      pesan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pesan'],
      )!,
      dibaca: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dibaca'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $NotifikasiTableTable createAlias(String alias) {
    return $NotifikasiTableTable(attachedDatabase, alias);
  }
}

class NotifikasiTableData extends DataClass
    implements Insertable<NotifikasiTableData> {
  final int id;
  final String judul;
  final String pesan;
  final bool dibaca;
  final DateTime createdAt;
  const NotifikasiTableData({
    required this.id,
    required this.judul,
    required this.pesan,
    required this.dibaca,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['judul'] = Variable<String>(judul);
    map['pesan'] = Variable<String>(pesan);
    map['dibaca'] = Variable<bool>(dibaca);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  NotifikasiTableCompanion toCompanion(bool nullToAbsent) {
    return NotifikasiTableCompanion(
      id: Value(id),
      judul: Value(judul),
      pesan: Value(pesan),
      dibaca: Value(dibaca),
      createdAt: Value(createdAt),
    );
  }

  factory NotifikasiTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NotifikasiTableData(
      id: serializer.fromJson<int>(json['id']),
      judul: serializer.fromJson<String>(json['judul']),
      pesan: serializer.fromJson<String>(json['pesan']),
      dibaca: serializer.fromJson<bool>(json['dibaca']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'judul': serializer.toJson<String>(judul),
      'pesan': serializer.toJson<String>(pesan),
      'dibaca': serializer.toJson<bool>(dibaca),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  NotifikasiTableData copyWith({
    int? id,
    String? judul,
    String? pesan,
    bool? dibaca,
    DateTime? createdAt,
  }) => NotifikasiTableData(
    id: id ?? this.id,
    judul: judul ?? this.judul,
    pesan: pesan ?? this.pesan,
    dibaca: dibaca ?? this.dibaca,
    createdAt: createdAt ?? this.createdAt,
  );
  NotifikasiTableData copyWithCompanion(NotifikasiTableCompanion data) {
    return NotifikasiTableData(
      id: data.id.present ? data.id.value : this.id,
      judul: data.judul.present ? data.judul.value : this.judul,
      pesan: data.pesan.present ? data.pesan.value : this.pesan,
      dibaca: data.dibaca.present ? data.dibaca.value : this.dibaca,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NotifikasiTableData(')
          ..write('id: $id, ')
          ..write('judul: $judul, ')
          ..write('pesan: $pesan, ')
          ..write('dibaca: $dibaca, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, judul, pesan, dibaca, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotifikasiTableData &&
          other.id == this.id &&
          other.judul == this.judul &&
          other.pesan == this.pesan &&
          other.dibaca == this.dibaca &&
          other.createdAt == this.createdAt);
}

class NotifikasiTableCompanion extends UpdateCompanion<NotifikasiTableData> {
  final Value<int> id;
  final Value<String> judul;
  final Value<String> pesan;
  final Value<bool> dibaca;
  final Value<DateTime> createdAt;
  const NotifikasiTableCompanion({
    this.id = const Value.absent(),
    this.judul = const Value.absent(),
    this.pesan = const Value.absent(),
    this.dibaca = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  NotifikasiTableCompanion.insert({
    this.id = const Value.absent(),
    required String judul,
    required String pesan,
    this.dibaca = const Value.absent(),
    required DateTime createdAt,
  }) : judul = Value(judul),
       pesan = Value(pesan),
       createdAt = Value(createdAt);
  static Insertable<NotifikasiTableData> custom({
    Expression<int>? id,
    Expression<String>? judul,
    Expression<String>? pesan,
    Expression<bool>? dibaca,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (judul != null) 'judul': judul,
      if (pesan != null) 'pesan': pesan,
      if (dibaca != null) 'dibaca': dibaca,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  NotifikasiTableCompanion copyWith({
    Value<int>? id,
    Value<String>? judul,
    Value<String>? pesan,
    Value<bool>? dibaca,
    Value<DateTime>? createdAt,
  }) {
    return NotifikasiTableCompanion(
      id: id ?? this.id,
      judul: judul ?? this.judul,
      pesan: pesan ?? this.pesan,
      dibaca: dibaca ?? this.dibaca,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (judul.present) {
      map['judul'] = Variable<String>(judul.value);
    }
    if (pesan.present) {
      map['pesan'] = Variable<String>(pesan.value);
    }
    if (dibaca.present) {
      map['dibaca'] = Variable<bool>(dibaca.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotifikasiTableCompanion(')
          ..write('id: $id, ')
          ..write('judul: $judul, ')
          ..write('pesan: $pesan, ')
          ..write('dibaca: $dibaca, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SyncRecordTableTable extends SyncRecordTable
    with TableInfo<$SyncRecordTableTable, SyncRecordTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncRecordTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _namaTableMeta = const VerificationMeta(
    'namaTable',
  );
  @override
  late final GeneratedColumn<String> namaTable = GeneratedColumn<String>(
    'nama_table',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localIdMeta = const VerificationMeta(
    'localId',
  );
  @override
  late final GeneratedColumn<int> localId = GeneratedColumn<int>(
    'local_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tokoIdMeta = const VerificationMeta('tokoId');
  @override
  late final GeneratedColumn<int> tokoId = GeneratedColumn<int>(
    'toko_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSyncedAtMeta = const VerificationMeta(
    'lastSyncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
    'last_synced_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    namaTable,
    localId,
    uuid,
    tokoId,
    lastSyncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_record_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncRecordTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nama_table')) {
      context.handle(
        _namaTableMeta,
        namaTable.isAcceptableOrUnknown(data['nama_table']!, _namaTableMeta),
      );
    } else if (isInserting) {
      context.missing(_namaTableMeta);
    }
    if (data.containsKey('local_id')) {
      context.handle(
        _localIdMeta,
        localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta),
      );
    } else if (isInserting) {
      context.missing(_localIdMeta);
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('toko_id')) {
      context.handle(
        _tokoIdMeta,
        tokoId.isAcceptableOrUnknown(data['toko_id']!, _tokoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tokoIdMeta);
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
        _lastSyncedAtMeta,
        lastSyncedAt.isAcceptableOrUnknown(
          data['last_synced_at']!,
          _lastSyncedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastSyncedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncRecordTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncRecordTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      namaTable: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_table'],
      )!,
      localId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}local_id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      tokoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}toko_id'],
      )!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_synced_at'],
      )!,
    );
  }

  @override
  $SyncRecordTableTable createAlias(String alias) {
    return $SyncRecordTableTable(attachedDatabase, alias);
  }
}

class SyncRecordTableData extends DataClass
    implements Insertable<SyncRecordTableData> {
  final int id;
  final String namaTable;
  final int localId;
  final String uuid;
  final int tokoId;
  final DateTime lastSyncedAt;
  const SyncRecordTableData({
    required this.id,
    required this.namaTable,
    required this.localId,
    required this.uuid,
    required this.tokoId,
    required this.lastSyncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nama_table'] = Variable<String>(namaTable);
    map['local_id'] = Variable<int>(localId);
    map['uuid'] = Variable<String>(uuid);
    map['toko_id'] = Variable<int>(tokoId);
    map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    return map;
  }

  SyncRecordTableCompanion toCompanion(bool nullToAbsent) {
    return SyncRecordTableCompanion(
      id: Value(id),
      namaTable: Value(namaTable),
      localId: Value(localId),
      uuid: Value(uuid),
      tokoId: Value(tokoId),
      lastSyncedAt: Value(lastSyncedAt),
    );
  }

  factory SyncRecordTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncRecordTableData(
      id: serializer.fromJson<int>(json['id']),
      namaTable: serializer.fromJson<String>(json['namaTable']),
      localId: serializer.fromJson<int>(json['localId']),
      uuid: serializer.fromJson<String>(json['uuid']),
      tokoId: serializer.fromJson<int>(json['tokoId']),
      lastSyncedAt: serializer.fromJson<DateTime>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'namaTable': serializer.toJson<String>(namaTable),
      'localId': serializer.toJson<int>(localId),
      'uuid': serializer.toJson<String>(uuid),
      'tokoId': serializer.toJson<int>(tokoId),
      'lastSyncedAt': serializer.toJson<DateTime>(lastSyncedAt),
    };
  }

  SyncRecordTableData copyWith({
    int? id,
    String? namaTable,
    int? localId,
    String? uuid,
    int? tokoId,
    DateTime? lastSyncedAt,
  }) => SyncRecordTableData(
    id: id ?? this.id,
    namaTable: namaTable ?? this.namaTable,
    localId: localId ?? this.localId,
    uuid: uuid ?? this.uuid,
    tokoId: tokoId ?? this.tokoId,
    lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
  );
  SyncRecordTableData copyWithCompanion(SyncRecordTableCompanion data) {
    return SyncRecordTableData(
      id: data.id.present ? data.id.value : this.id,
      namaTable: data.namaTable.present ? data.namaTable.value : this.namaTable,
      localId: data.localId.present ? data.localId.value : this.localId,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      tokoId: data.tokoId.present ? data.tokoId.value : this.tokoId,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncRecordTableData(')
          ..write('id: $id, ')
          ..write('namaTable: $namaTable, ')
          ..write('localId: $localId, ')
          ..write('uuid: $uuid, ')
          ..write('tokoId: $tokoId, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, namaTable, localId, uuid, tokoId, lastSyncedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncRecordTableData &&
          other.id == this.id &&
          other.namaTable == this.namaTable &&
          other.localId == this.localId &&
          other.uuid == this.uuid &&
          other.tokoId == this.tokoId &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class SyncRecordTableCompanion extends UpdateCompanion<SyncRecordTableData> {
  final Value<int> id;
  final Value<String> namaTable;
  final Value<int> localId;
  final Value<String> uuid;
  final Value<int> tokoId;
  final Value<DateTime> lastSyncedAt;
  const SyncRecordTableCompanion({
    this.id = const Value.absent(),
    this.namaTable = const Value.absent(),
    this.localId = const Value.absent(),
    this.uuid = const Value.absent(),
    this.tokoId = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
  });
  SyncRecordTableCompanion.insert({
    this.id = const Value.absent(),
    required String namaTable,
    required int localId,
    required String uuid,
    required int tokoId,
    required DateTime lastSyncedAt,
  }) : namaTable = Value(namaTable),
       localId = Value(localId),
       uuid = Value(uuid),
       tokoId = Value(tokoId),
       lastSyncedAt = Value(lastSyncedAt);
  static Insertable<SyncRecordTableData> custom({
    Expression<int>? id,
    Expression<String>? namaTable,
    Expression<int>? localId,
    Expression<String>? uuid,
    Expression<int>? tokoId,
    Expression<DateTime>? lastSyncedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (namaTable != null) 'nama_table': namaTable,
      if (localId != null) 'local_id': localId,
      if (uuid != null) 'uuid': uuid,
      if (tokoId != null) 'toko_id': tokoId,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
    });
  }

  SyncRecordTableCompanion copyWith({
    Value<int>? id,
    Value<String>? namaTable,
    Value<int>? localId,
    Value<String>? uuid,
    Value<int>? tokoId,
    Value<DateTime>? lastSyncedAt,
  }) {
    return SyncRecordTableCompanion(
      id: id ?? this.id,
      namaTable: namaTable ?? this.namaTable,
      localId: localId ?? this.localId,
      uuid: uuid ?? this.uuid,
      tokoId: tokoId ?? this.tokoId,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (namaTable.present) {
      map['nama_table'] = Variable<String>(namaTable.value);
    }
    if (localId.present) {
      map['local_id'] = Variable<int>(localId.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (tokoId.present) {
      map['toko_id'] = Variable<int>(tokoId.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncRecordTableCompanion(')
          ..write('id: $id, ')
          ..write('namaTable: $namaTable, ')
          ..write('localId: $localId, ')
          ..write('uuid: $uuid, ')
          ..write('tokoId: $tokoId, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UserTableTable userTable = $UserTableTable(this);
  late final $TokoTableTable tokoTable = $TokoTableTable(this);
  late final $KategoriTableTable kategoriTable = $KategoriTableTable(this);
  late final $ProdukTableTable produkTable = $ProdukTableTable(this);
  late final $SatuanProdukTableTable satuanProdukTable =
      $SatuanProdukTableTable(this);
  late final $SupplierTableTable supplierTable = $SupplierTableTable(this);
  late final $SupplierProdukTableTable supplierProdukTable =
      $SupplierProdukTableTable(this);
  late final $PelangganTableTable pelangganTable = $PelangganTableTable(this);
  late final $TransaksiTableTable transaksiTable = $TransaksiTableTable(this);
  late final $TransaksiItemTableTable transaksiItemTable =
      $TransaksiItemTableTable(this);
  late final $PembelianTableTable pembelianTable = $PembelianTableTable(this);
  late final $ItemPembelianTableTable itemPembelianTable =
      $ItemPembelianTableTable(this);
  late final $PendingPembelianTableTable pendingPembelianTable =
      $PendingPembelianTableTable(this);
  late final $PendingPembelianItemTableTable pendingPembelianItemTable =
      $PendingPembelianItemTableTable(this);
  late final $HutangPiutangTableTable hutangPiutangTable =
      $HutangPiutangTableTable(this);
  late final $NotifikasiTableTable notifikasiTable = $NotifikasiTableTable(
    this,
  );
  late final $SyncRecordTableTable syncRecordTable = $SyncRecordTableTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    userTable,
    tokoTable,
    kategoriTable,
    produkTable,
    satuanProdukTable,
    supplierTable,
    supplierProdukTable,
    pelangganTable,
    transaksiTable,
    transaksiItemTable,
    pembelianTable,
    itemPembelianTable,
    pendingPembelianTable,
    pendingPembelianItemTable,
    hutangPiutangTable,
    notifikasiTable,
    syncRecordTable,
  ];
}

typedef $$UserTableTableCreateCompanionBuilder =
    UserTableCompanion Function({
      Value<int> id,
      Value<String?> username,
      required String password,
      required String role,
      Value<String?> nama,
      Value<String?> email,
      required int tokoId,
    });
typedef $$UserTableTableUpdateCompanionBuilder =
    UserTableCompanion Function({
      Value<int> id,
      Value<String?> username,
      Value<String> password,
      Value<String> role,
      Value<String?> nama,
      Value<String?> email,
      Value<int> tokoId,
    });

class $$UserTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserTableTable> {
  $$UserTableTableFilterComposer({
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

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tokoId => $composableBuilder(
    column: $table.tokoId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserTableTable> {
  $$UserTableTableOrderingComposer({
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

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tokoId => $composableBuilder(
    column: $table.tokoId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserTableTable> {
  $$UserTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get password =>
      $composableBuilder(column: $table.password, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<int> get tokoId =>
      $composableBuilder(column: $table.tokoId, builder: (column) => column);
}

class $$UserTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserTableTable,
          UserTableData,
          $$UserTableTableFilterComposer,
          $$UserTableTableOrderingComposer,
          $$UserTableTableAnnotationComposer,
          $$UserTableTableCreateCompanionBuilder,
          $$UserTableTableUpdateCompanionBuilder,
          (
            UserTableData,
            BaseReferences<_$AppDatabase, $UserTableTable, UserTableData>,
          ),
          UserTableData,
          PrefetchHooks Function()
        > {
  $$UserTableTableTableManager(_$AppDatabase db, $UserTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> username = const Value.absent(),
                Value<String> password = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String?> nama = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<int> tokoId = const Value.absent(),
              }) => UserTableCompanion(
                id: id,
                username: username,
                password: password,
                role: role,
                nama: nama,
                email: email,
                tokoId: tokoId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> username = const Value.absent(),
                required String password,
                required String role,
                Value<String?> nama = const Value.absent(),
                Value<String?> email = const Value.absent(),
                required int tokoId,
              }) => UserTableCompanion.insert(
                id: id,
                username: username,
                password: password,
                role: role,
                nama: nama,
                email: email,
                tokoId: tokoId,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserTableTable,
      UserTableData,
      $$UserTableTableFilterComposer,
      $$UserTableTableOrderingComposer,
      $$UserTableTableAnnotationComposer,
      $$UserTableTableCreateCompanionBuilder,
      $$UserTableTableUpdateCompanionBuilder,
      (
        UserTableData,
        BaseReferences<_$AppDatabase, $UserTableTable, UserTableData>,
      ),
      UserTableData,
      PrefetchHooks Function()
    >;
typedef $$TokoTableTableCreateCompanionBuilder =
    TokoTableCompanion Function({
      Value<int> id,
      required String nama,
      Value<String?> alamat,
      Value<int> stokMinimumGlobal,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$TokoTableTableUpdateCompanionBuilder =
    TokoTableCompanion Function({
      Value<int> id,
      Value<String> nama,
      Value<String?> alamat,
      Value<int> stokMinimumGlobal,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$TokoTableTableFilterComposer
    extends Composer<_$AppDatabase, $TokoTableTable> {
  $$TokoTableTableFilterComposer({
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

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stokMinimumGlobal => $composableBuilder(
    column: $table.stokMinimumGlobal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TokoTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TokoTableTable> {
  $$TokoTableTableOrderingComposer({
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

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stokMinimumGlobal => $composableBuilder(
    column: $table.stokMinimumGlobal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TokoTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TokoTableTable> {
  $$TokoTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get alamat =>
      $composableBuilder(column: $table.alamat, builder: (column) => column);

  GeneratedColumn<int> get stokMinimumGlobal => $composableBuilder(
    column: $table.stokMinimumGlobal,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$TokoTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TokoTableTable,
          TokoTableData,
          $$TokoTableTableFilterComposer,
          $$TokoTableTableOrderingComposer,
          $$TokoTableTableAnnotationComposer,
          $$TokoTableTableCreateCompanionBuilder,
          $$TokoTableTableUpdateCompanionBuilder,
          (
            TokoTableData,
            BaseReferences<_$AppDatabase, $TokoTableTable, TokoTableData>,
          ),
          TokoTableData,
          PrefetchHooks Function()
        > {
  $$TokoTableTableTableManager(_$AppDatabase db, $TokoTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TokoTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TokoTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TokoTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String?> alamat = const Value.absent(),
                Value<int> stokMinimumGlobal = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => TokoTableCompanion(
                id: id,
                nama: nama,
                alamat: alamat,
                stokMinimumGlobal: stokMinimumGlobal,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nama,
                Value<String?> alamat = const Value.absent(),
                Value<int> stokMinimumGlobal = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => TokoTableCompanion.insert(
                id: id,
                nama: nama,
                alamat: alamat,
                stokMinimumGlobal: stokMinimumGlobal,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TokoTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TokoTableTable,
      TokoTableData,
      $$TokoTableTableFilterComposer,
      $$TokoTableTableOrderingComposer,
      $$TokoTableTableAnnotationComposer,
      $$TokoTableTableCreateCompanionBuilder,
      $$TokoTableTableUpdateCompanionBuilder,
      (
        TokoTableData,
        BaseReferences<_$AppDatabase, $TokoTableTable, TokoTableData>,
      ),
      TokoTableData,
      PrefetchHooks Function()
    >;
typedef $$KategoriTableTableCreateCompanionBuilder =
    KategoriTableCompanion Function({
      Value<int> id,
      required String nama,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$KategoriTableTableUpdateCompanionBuilder =
    KategoriTableCompanion Function({
      Value<int> id,
      Value<String> nama,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$KategoriTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $KategoriTableTable, KategoriTableData> {
  $$KategoriTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ProdukTableTable, List<ProdukTableData>>
  _produkTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.produkTable,
    aliasName: $_aliasNameGenerator(
      db.kategoriTable.id,
      db.produkTable.kategoriId,
    ),
  );

  $$ProdukTableTableProcessedTableManager get produkTableRefs {
    final manager = $$ProdukTableTableTableManager(
      $_db,
      $_db.produkTable,
    ).filter((f) => f.kategoriId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_produkTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$KategoriTableTableFilterComposer
    extends Composer<_$AppDatabase, $KategoriTableTable> {
  $$KategoriTableTableFilterComposer({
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

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> produkTableRefs(
    Expression<bool> Function($$ProdukTableTableFilterComposer f) f,
  ) {
    final $$ProdukTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.produkTable,
      getReferencedColumn: (t) => t.kategoriId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdukTableTableFilterComposer(
            $db: $db,
            $table: $db.produkTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$KategoriTableTableOrderingComposer
    extends Composer<_$AppDatabase, $KategoriTableTable> {
  $$KategoriTableTableOrderingComposer({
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

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KategoriTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $KategoriTableTable> {
  $$KategoriTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> produkTableRefs<T extends Object>(
    Expression<T> Function($$ProdukTableTableAnnotationComposer a) f,
  ) {
    final $$ProdukTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.produkTable,
      getReferencedColumn: (t) => t.kategoriId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdukTableTableAnnotationComposer(
            $db: $db,
            $table: $db.produkTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$KategoriTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KategoriTableTable,
          KategoriTableData,
          $$KategoriTableTableFilterComposer,
          $$KategoriTableTableOrderingComposer,
          $$KategoriTableTableAnnotationComposer,
          $$KategoriTableTableCreateCompanionBuilder,
          $$KategoriTableTableUpdateCompanionBuilder,
          (KategoriTableData, $$KategoriTableTableReferences),
          KategoriTableData,
          PrefetchHooks Function({bool produkTableRefs})
        > {
  $$KategoriTableTableTableManager(_$AppDatabase db, $KategoriTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KategoriTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KategoriTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KategoriTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => KategoriTableCompanion(
                id: id,
                nama: nama,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nama,
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => KategoriTableCompanion.insert(
                id: id,
                nama: nama,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$KategoriTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({produkTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (produkTableRefs) db.produkTable],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (produkTableRefs)
                    await $_getPrefetchedData<
                      KategoriTableData,
                      $KategoriTableTable,
                      ProdukTableData
                    >(
                      currentTable: table,
                      referencedTable: $$KategoriTableTableReferences
                          ._produkTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$KategoriTableTableReferences(
                            db,
                            table,
                            p0,
                          ).produkTableRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.kategoriId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$KategoriTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KategoriTableTable,
      KategoriTableData,
      $$KategoriTableTableFilterComposer,
      $$KategoriTableTableOrderingComposer,
      $$KategoriTableTableAnnotationComposer,
      $$KategoriTableTableCreateCompanionBuilder,
      $$KategoriTableTableUpdateCompanionBuilder,
      (KategoriTableData, $$KategoriTableTableReferences),
      KategoriTableData,
      PrefetchHooks Function({bool produkTableRefs})
    >;
typedef $$ProdukTableTableCreateCompanionBuilder =
    ProdukTableCompanion Function({
      Value<int> id,
      required String kode,
      required String nama,
      required double hargaJual,
      required double hargaBeli,
      required int stok,
      Value<int?> stokMinimum,
      Value<int?> kategoriId,
      Value<String?> deskripsi,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$ProdukTableTableUpdateCompanionBuilder =
    ProdukTableCompanion Function({
      Value<int> id,
      Value<String> kode,
      Value<String> nama,
      Value<double> hargaJual,
      Value<double> hargaBeli,
      Value<int> stok,
      Value<int?> stokMinimum,
      Value<int?> kategoriId,
      Value<String?> deskripsi,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$ProdukTableTableReferences
    extends BaseReferences<_$AppDatabase, $ProdukTableTable, ProdukTableData> {
  $$ProdukTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $KategoriTableTable _kategoriIdTable(_$AppDatabase db) =>
      db.kategoriTable.createAlias(
        $_aliasNameGenerator(db.produkTable.kategoriId, db.kategoriTable.id),
      );

  $$KategoriTableTableProcessedTableManager? get kategoriId {
    final $_column = $_itemColumn<int>('kategori_id');
    if ($_column == null) return null;
    final manager = $$KategoriTableTableTableManager(
      $_db,
      $_db.kategoriTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_kategoriIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $SatuanProdukTableTable,
    List<SatuanProdukTableData>
  >
  _satuanProdukTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.satuanProdukTable,
        aliasName: $_aliasNameGenerator(
          db.produkTable.id,
          db.satuanProdukTable.produkId,
        ),
      );

  $$SatuanProdukTableTableProcessedTableManager get satuanProdukTableRefs {
    final manager = $$SatuanProdukTableTableTableManager(
      $_db,
      $_db.satuanProdukTable,
    ).filter((f) => f.produkId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _satuanProdukTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $SupplierProdukTableTable,
    List<SupplierProdukTableData>
  >
  _supplierProdukTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.supplierProdukTable,
        aliasName: $_aliasNameGenerator(
          db.produkTable.id,
          db.supplierProdukTable.produkId,
        ),
      );

  $$SupplierProdukTableTableProcessedTableManager get supplierProdukTableRefs {
    final manager = $$SupplierProdukTableTableTableManager(
      $_db,
      $_db.supplierProdukTable,
    ).filter((f) => f.produkId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _supplierProdukTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $TransaksiItemTableTable,
    List<TransaksiItemTableData>
  >
  _transaksiItemTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transaksiItemTable,
        aliasName: $_aliasNameGenerator(
          db.produkTable.id,
          db.transaksiItemTable.produkId,
        ),
      );

  $$TransaksiItemTableTableProcessedTableManager get transaksiItemTableRefs {
    final manager = $$TransaksiItemTableTableTableManager(
      $_db,
      $_db.transaksiItemTable,
    ).filter((f) => f.produkId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transaksiItemTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ItemPembelianTableTable,
    List<ItemPembelianTableData>
  >
  _itemPembelianTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.itemPembelianTable,
        aliasName: $_aliasNameGenerator(
          db.produkTable.id,
          db.itemPembelianTable.produkId,
        ),
      );

  $$ItemPembelianTableTableProcessedTableManager get itemPembelianTableRefs {
    final manager = $$ItemPembelianTableTableTableManager(
      $_db,
      $_db.itemPembelianTable,
    ).filter((f) => f.produkId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _itemPembelianTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $PendingPembelianItemTableTable,
    List<PendingPembelianItemTableData>
  >
  _pendingPembelianItemTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.pendingPembelianItemTable,
        aliasName: $_aliasNameGenerator(
          db.produkTable.id,
          db.pendingPembelianItemTable.produkId,
        ),
      );

  $$PendingPembelianItemTableTableProcessedTableManager
  get pendingPembelianItemTableRefs {
    final manager = $$PendingPembelianItemTableTableTableManager(
      $_db,
      $_db.pendingPembelianItemTable,
    ).filter((f) => f.produkId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _pendingPembelianItemTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProdukTableTableFilterComposer
    extends Composer<_$AppDatabase, $ProdukTableTable> {
  $$ProdukTableTableFilterComposer({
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

  ColumnFilters<String> get kode => $composableBuilder(
    column: $table.kode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hargaJual => $composableBuilder(
    column: $table.hargaJual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hargaBeli => $composableBuilder(
    column: $table.hargaBeli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stok => $composableBuilder(
    column: $table.stok,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stokMinimum => $composableBuilder(
    column: $table.stokMinimum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deskripsi => $composableBuilder(
    column: $table.deskripsi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$KategoriTableTableFilterComposer get kategoriId {
    final $$KategoriTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kategoriId,
      referencedTable: $db.kategoriTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KategoriTableTableFilterComposer(
            $db: $db,
            $table: $db.kategoriTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> satuanProdukTableRefs(
    Expression<bool> Function($$SatuanProdukTableTableFilterComposer f) f,
  ) {
    final $$SatuanProdukTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.satuanProdukTable,
      getReferencedColumn: (t) => t.produkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SatuanProdukTableTableFilterComposer(
            $db: $db,
            $table: $db.satuanProdukTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> supplierProdukTableRefs(
    Expression<bool> Function($$SupplierProdukTableTableFilterComposer f) f,
  ) {
    final $$SupplierProdukTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.supplierProdukTable,
      getReferencedColumn: (t) => t.produkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierProdukTableTableFilterComposer(
            $db: $db,
            $table: $db.supplierProdukTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> transaksiItemTableRefs(
    Expression<bool> Function($$TransaksiItemTableTableFilterComposer f) f,
  ) {
    final $$TransaksiItemTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transaksiItemTable,
      getReferencedColumn: (t) => t.produkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaksiItemTableTableFilterComposer(
            $db: $db,
            $table: $db.transaksiItemTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> itemPembelianTableRefs(
    Expression<bool> Function($$ItemPembelianTableTableFilterComposer f) f,
  ) {
    final $$ItemPembelianTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itemPembelianTable,
      getReferencedColumn: (t) => t.produkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItemPembelianTableTableFilterComposer(
            $db: $db,
            $table: $db.itemPembelianTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pendingPembelianItemTableRefs(
    Expression<bool> Function($$PendingPembelianItemTableTableFilterComposer f)
    f,
  ) {
    final $$PendingPembelianItemTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.pendingPembelianItemTable,
          getReferencedColumn: (t) => t.produkId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PendingPembelianItemTableTableFilterComposer(
                $db: $db,
                $table: $db.pendingPembelianItemTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ProdukTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ProdukTableTable> {
  $$ProdukTableTableOrderingComposer({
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

  ColumnOrderings<String> get kode => $composableBuilder(
    column: $table.kode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hargaJual => $composableBuilder(
    column: $table.hargaJual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hargaBeli => $composableBuilder(
    column: $table.hargaBeli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stok => $composableBuilder(
    column: $table.stok,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stokMinimum => $composableBuilder(
    column: $table.stokMinimum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deskripsi => $composableBuilder(
    column: $table.deskripsi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$KategoriTableTableOrderingComposer get kategoriId {
    final $$KategoriTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kategoriId,
      referencedTable: $db.kategoriTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KategoriTableTableOrderingComposer(
            $db: $db,
            $table: $db.kategoriTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProdukTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProdukTableTable> {
  $$ProdukTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kode =>
      $composableBuilder(column: $table.kode, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<double> get hargaJual =>
      $composableBuilder(column: $table.hargaJual, builder: (column) => column);

  GeneratedColumn<double> get hargaBeli =>
      $composableBuilder(column: $table.hargaBeli, builder: (column) => column);

  GeneratedColumn<int> get stok =>
      $composableBuilder(column: $table.stok, builder: (column) => column);

  GeneratedColumn<int> get stokMinimum => $composableBuilder(
    column: $table.stokMinimum,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deskripsi =>
      $composableBuilder(column: $table.deskripsi, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$KategoriTableTableAnnotationComposer get kategoriId {
    final $$KategoriTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kategoriId,
      referencedTable: $db.kategoriTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KategoriTableTableAnnotationComposer(
            $db: $db,
            $table: $db.kategoriTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> satuanProdukTableRefs<T extends Object>(
    Expression<T> Function($$SatuanProdukTableTableAnnotationComposer a) f,
  ) {
    final $$SatuanProdukTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.satuanProdukTable,
          getReferencedColumn: (t) => t.produkId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SatuanProdukTableTableAnnotationComposer(
                $db: $db,
                $table: $db.satuanProdukTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> supplierProdukTableRefs<T extends Object>(
    Expression<T> Function($$SupplierProdukTableTableAnnotationComposer a) f,
  ) {
    final $$SupplierProdukTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.supplierProdukTable,
          getReferencedColumn: (t) => t.produkId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SupplierProdukTableTableAnnotationComposer(
                $db: $db,
                $table: $db.supplierProdukTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> transaksiItemTableRefs<T extends Object>(
    Expression<T> Function($$TransaksiItemTableTableAnnotationComposer a) f,
  ) {
    final $$TransaksiItemTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transaksiItemTable,
          getReferencedColumn: (t) => t.produkId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransaksiItemTableTableAnnotationComposer(
                $db: $db,
                $table: $db.transaksiItemTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> itemPembelianTableRefs<T extends Object>(
    Expression<T> Function($$ItemPembelianTableTableAnnotationComposer a) f,
  ) {
    final $$ItemPembelianTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.itemPembelianTable,
          getReferencedColumn: (t) => t.produkId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ItemPembelianTableTableAnnotationComposer(
                $db: $db,
                $table: $db.itemPembelianTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> pendingPembelianItemTableRefs<T extends Object>(
    Expression<T> Function($$PendingPembelianItemTableTableAnnotationComposer a)
    f,
  ) {
    final $$PendingPembelianItemTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.pendingPembelianItemTable,
          getReferencedColumn: (t) => t.produkId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PendingPembelianItemTableTableAnnotationComposer(
                $db: $db,
                $table: $db.pendingPembelianItemTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ProdukTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProdukTableTable,
          ProdukTableData,
          $$ProdukTableTableFilterComposer,
          $$ProdukTableTableOrderingComposer,
          $$ProdukTableTableAnnotationComposer,
          $$ProdukTableTableCreateCompanionBuilder,
          $$ProdukTableTableUpdateCompanionBuilder,
          (ProdukTableData, $$ProdukTableTableReferences),
          ProdukTableData,
          PrefetchHooks Function({
            bool kategoriId,
            bool satuanProdukTableRefs,
            bool supplierProdukTableRefs,
            bool transaksiItemTableRefs,
            bool itemPembelianTableRefs,
            bool pendingPembelianItemTableRefs,
          })
        > {
  $$ProdukTableTableTableManager(_$AppDatabase db, $ProdukTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProdukTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProdukTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProdukTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> kode = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<double> hargaJual = const Value.absent(),
                Value<double> hargaBeli = const Value.absent(),
                Value<int> stok = const Value.absent(),
                Value<int?> stokMinimum = const Value.absent(),
                Value<int?> kategoriId = const Value.absent(),
                Value<String?> deskripsi = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ProdukTableCompanion(
                id: id,
                kode: kode,
                nama: nama,
                hargaJual: hargaJual,
                hargaBeli: hargaBeli,
                stok: stok,
                stokMinimum: stokMinimum,
                kategoriId: kategoriId,
                deskripsi: deskripsi,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String kode,
                required String nama,
                required double hargaJual,
                required double hargaBeli,
                required int stok,
                Value<int?> stokMinimum = const Value.absent(),
                Value<int?> kategoriId = const Value.absent(),
                Value<String?> deskripsi = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => ProdukTableCompanion.insert(
                id: id,
                kode: kode,
                nama: nama,
                hargaJual: hargaJual,
                hargaBeli: hargaBeli,
                stok: stok,
                stokMinimum: stokMinimum,
                kategoriId: kategoriId,
                deskripsi: deskripsi,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProdukTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                kategoriId = false,
                satuanProdukTableRefs = false,
                supplierProdukTableRefs = false,
                transaksiItemTableRefs = false,
                itemPembelianTableRefs = false,
                pendingPembelianItemTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (satuanProdukTableRefs) db.satuanProdukTable,
                    if (supplierProdukTableRefs) db.supplierProdukTable,
                    if (transaksiItemTableRefs) db.transaksiItemTable,
                    if (itemPembelianTableRefs) db.itemPembelianTable,
                    if (pendingPembelianItemTableRefs)
                      db.pendingPembelianItemTable,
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
                        if (kategoriId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.kategoriId,
                                    referencedTable:
                                        $$ProdukTableTableReferences
                                            ._kategoriIdTable(db),
                                    referencedColumn:
                                        $$ProdukTableTableReferences
                                            ._kategoriIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (satuanProdukTableRefs)
                        await $_getPrefetchedData<
                          ProdukTableData,
                          $ProdukTableTable,
                          SatuanProdukTableData
                        >(
                          currentTable: table,
                          referencedTable: $$ProdukTableTableReferences
                              ._satuanProdukTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProdukTableTableReferences(
                                db,
                                table,
                                p0,
                              ).satuanProdukTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.produkId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (supplierProdukTableRefs)
                        await $_getPrefetchedData<
                          ProdukTableData,
                          $ProdukTableTable,
                          SupplierProdukTableData
                        >(
                          currentTable: table,
                          referencedTable: $$ProdukTableTableReferences
                              ._supplierProdukTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProdukTableTableReferences(
                                db,
                                table,
                                p0,
                              ).supplierProdukTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.produkId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (transaksiItemTableRefs)
                        await $_getPrefetchedData<
                          ProdukTableData,
                          $ProdukTableTable,
                          TransaksiItemTableData
                        >(
                          currentTable: table,
                          referencedTable: $$ProdukTableTableReferences
                              ._transaksiItemTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProdukTableTableReferences(
                                db,
                                table,
                                p0,
                              ).transaksiItemTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.produkId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (itemPembelianTableRefs)
                        await $_getPrefetchedData<
                          ProdukTableData,
                          $ProdukTableTable,
                          ItemPembelianTableData
                        >(
                          currentTable: table,
                          referencedTable: $$ProdukTableTableReferences
                              ._itemPembelianTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProdukTableTableReferences(
                                db,
                                table,
                                p0,
                              ).itemPembelianTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.produkId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (pendingPembelianItemTableRefs)
                        await $_getPrefetchedData<
                          ProdukTableData,
                          $ProdukTableTable,
                          PendingPembelianItemTableData
                        >(
                          currentTable: table,
                          referencedTable: $$ProdukTableTableReferences
                              ._pendingPembelianItemTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProdukTableTableReferences(
                                db,
                                table,
                                p0,
                              ).pendingPembelianItemTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.produkId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProdukTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProdukTableTable,
      ProdukTableData,
      $$ProdukTableTableFilterComposer,
      $$ProdukTableTableOrderingComposer,
      $$ProdukTableTableAnnotationComposer,
      $$ProdukTableTableCreateCompanionBuilder,
      $$ProdukTableTableUpdateCompanionBuilder,
      (ProdukTableData, $$ProdukTableTableReferences),
      ProdukTableData,
      PrefetchHooks Function({
        bool kategoriId,
        bool satuanProdukTableRefs,
        bool supplierProdukTableRefs,
        bool transaksiItemTableRefs,
        bool itemPembelianTableRefs,
        bool pendingPembelianItemTableRefs,
      })
    >;
typedef $$SatuanProdukTableTableCreateCompanionBuilder =
    SatuanProdukTableCompanion Function({
      Value<int> id,
      required int produkId,
      required String nama,
      required double konversi,
      required double hargaPokok,
      required double hargaJual,
    });
typedef $$SatuanProdukTableTableUpdateCompanionBuilder =
    SatuanProdukTableCompanion Function({
      Value<int> id,
      Value<int> produkId,
      Value<String> nama,
      Value<double> konversi,
      Value<double> hargaPokok,
      Value<double> hargaJual,
    });

final class $$SatuanProdukTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SatuanProdukTableTable,
          SatuanProdukTableData
        > {
  $$SatuanProdukTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProdukTableTable _produkIdTable(_$AppDatabase db) =>
      db.produkTable.createAlias(
        $_aliasNameGenerator(db.satuanProdukTable.produkId, db.produkTable.id),
      );

  $$ProdukTableTableProcessedTableManager get produkId {
    final $_column = $_itemColumn<int>('produk_id')!;

    final manager = $$ProdukTableTableTableManager(
      $_db,
      $_db.produkTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_produkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ItemPembelianTableTable,
    List<ItemPembelianTableData>
  >
  _itemPembelianTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.itemPembelianTable,
        aliasName: $_aliasNameGenerator(
          db.satuanProdukTable.id,
          db.itemPembelianTable.satuanId,
        ),
      );

  $$ItemPembelianTableTableProcessedTableManager get itemPembelianTableRefs {
    final manager = $$ItemPembelianTableTableTableManager(
      $_db,
      $_db.itemPembelianTable,
    ).filter((f) => f.satuanId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _itemPembelianTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $PendingPembelianItemTableTable,
    List<PendingPembelianItemTableData>
  >
  _pendingPembelianItemTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.pendingPembelianItemTable,
        aliasName: $_aliasNameGenerator(
          db.satuanProdukTable.id,
          db.pendingPembelianItemTable.satuanId,
        ),
      );

  $$PendingPembelianItemTableTableProcessedTableManager
  get pendingPembelianItemTableRefs {
    final manager = $$PendingPembelianItemTableTableTableManager(
      $_db,
      $_db.pendingPembelianItemTable,
    ).filter((f) => f.satuanId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _pendingPembelianItemTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SatuanProdukTableTableFilterComposer
    extends Composer<_$AppDatabase, $SatuanProdukTableTable> {
  $$SatuanProdukTableTableFilterComposer({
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

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get konversi => $composableBuilder(
    column: $table.konversi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hargaPokok => $composableBuilder(
    column: $table.hargaPokok,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hargaJual => $composableBuilder(
    column: $table.hargaJual,
    builder: (column) => ColumnFilters(column),
  );

  $$ProdukTableTableFilterComposer get produkId {
    final $$ProdukTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produkTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdukTableTableFilterComposer(
            $db: $db,
            $table: $db.produkTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> itemPembelianTableRefs(
    Expression<bool> Function($$ItemPembelianTableTableFilterComposer f) f,
  ) {
    final $$ItemPembelianTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itemPembelianTable,
      getReferencedColumn: (t) => t.satuanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItemPembelianTableTableFilterComposer(
            $db: $db,
            $table: $db.itemPembelianTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pendingPembelianItemTableRefs(
    Expression<bool> Function($$PendingPembelianItemTableTableFilterComposer f)
    f,
  ) {
    final $$PendingPembelianItemTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.pendingPembelianItemTable,
          getReferencedColumn: (t) => t.satuanId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PendingPembelianItemTableTableFilterComposer(
                $db: $db,
                $table: $db.pendingPembelianItemTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SatuanProdukTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SatuanProdukTableTable> {
  $$SatuanProdukTableTableOrderingComposer({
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

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get konversi => $composableBuilder(
    column: $table.konversi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hargaPokok => $composableBuilder(
    column: $table.hargaPokok,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hargaJual => $composableBuilder(
    column: $table.hargaJual,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProdukTableTableOrderingComposer get produkId {
    final $$ProdukTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produkTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdukTableTableOrderingComposer(
            $db: $db,
            $table: $db.produkTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SatuanProdukTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SatuanProdukTableTable> {
  $$SatuanProdukTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<double> get konversi =>
      $composableBuilder(column: $table.konversi, builder: (column) => column);

  GeneratedColumn<double> get hargaPokok => $composableBuilder(
    column: $table.hargaPokok,
    builder: (column) => column,
  );

  GeneratedColumn<double> get hargaJual =>
      $composableBuilder(column: $table.hargaJual, builder: (column) => column);

  $$ProdukTableTableAnnotationComposer get produkId {
    final $$ProdukTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produkTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdukTableTableAnnotationComposer(
            $db: $db,
            $table: $db.produkTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> itemPembelianTableRefs<T extends Object>(
    Expression<T> Function($$ItemPembelianTableTableAnnotationComposer a) f,
  ) {
    final $$ItemPembelianTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.itemPembelianTable,
          getReferencedColumn: (t) => t.satuanId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ItemPembelianTableTableAnnotationComposer(
                $db: $db,
                $table: $db.itemPembelianTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> pendingPembelianItemTableRefs<T extends Object>(
    Expression<T> Function($$PendingPembelianItemTableTableAnnotationComposer a)
    f,
  ) {
    final $$PendingPembelianItemTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.pendingPembelianItemTable,
          getReferencedColumn: (t) => t.satuanId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PendingPembelianItemTableTableAnnotationComposer(
                $db: $db,
                $table: $db.pendingPembelianItemTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SatuanProdukTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SatuanProdukTableTable,
          SatuanProdukTableData,
          $$SatuanProdukTableTableFilterComposer,
          $$SatuanProdukTableTableOrderingComposer,
          $$SatuanProdukTableTableAnnotationComposer,
          $$SatuanProdukTableTableCreateCompanionBuilder,
          $$SatuanProdukTableTableUpdateCompanionBuilder,
          (SatuanProdukTableData, $$SatuanProdukTableTableReferences),
          SatuanProdukTableData,
          PrefetchHooks Function({
            bool produkId,
            bool itemPembelianTableRefs,
            bool pendingPembelianItemTableRefs,
          })
        > {
  $$SatuanProdukTableTableTableManager(
    _$AppDatabase db,
    $SatuanProdukTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SatuanProdukTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SatuanProdukTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SatuanProdukTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> produkId = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<double> konversi = const Value.absent(),
                Value<double> hargaPokok = const Value.absent(),
                Value<double> hargaJual = const Value.absent(),
              }) => SatuanProdukTableCompanion(
                id: id,
                produkId: produkId,
                nama: nama,
                konversi: konversi,
                hargaPokok: hargaPokok,
                hargaJual: hargaJual,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int produkId,
                required String nama,
                required double konversi,
                required double hargaPokok,
                required double hargaJual,
              }) => SatuanProdukTableCompanion.insert(
                id: id,
                produkId: produkId,
                nama: nama,
                konversi: konversi,
                hargaPokok: hargaPokok,
                hargaJual: hargaJual,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SatuanProdukTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                produkId = false,
                itemPembelianTableRefs = false,
                pendingPembelianItemTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (itemPembelianTableRefs) db.itemPembelianTable,
                    if (pendingPembelianItemTableRefs)
                      db.pendingPembelianItemTable,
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
                        if (produkId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.produkId,
                                    referencedTable:
                                        $$SatuanProdukTableTableReferences
                                            ._produkIdTable(db),
                                    referencedColumn:
                                        $$SatuanProdukTableTableReferences
                                            ._produkIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (itemPembelianTableRefs)
                        await $_getPrefetchedData<
                          SatuanProdukTableData,
                          $SatuanProdukTableTable,
                          ItemPembelianTableData
                        >(
                          currentTable: table,
                          referencedTable: $$SatuanProdukTableTableReferences
                              ._itemPembelianTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SatuanProdukTableTableReferences(
                                db,
                                table,
                                p0,
                              ).itemPembelianTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.satuanId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (pendingPembelianItemTableRefs)
                        await $_getPrefetchedData<
                          SatuanProdukTableData,
                          $SatuanProdukTableTable,
                          PendingPembelianItemTableData
                        >(
                          currentTable: table,
                          referencedTable: $$SatuanProdukTableTableReferences
                              ._pendingPembelianItemTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SatuanProdukTableTableReferences(
                                db,
                                table,
                                p0,
                              ).pendingPembelianItemTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.satuanId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SatuanProdukTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SatuanProdukTableTable,
      SatuanProdukTableData,
      $$SatuanProdukTableTableFilterComposer,
      $$SatuanProdukTableTableOrderingComposer,
      $$SatuanProdukTableTableAnnotationComposer,
      $$SatuanProdukTableTableCreateCompanionBuilder,
      $$SatuanProdukTableTableUpdateCompanionBuilder,
      (SatuanProdukTableData, $$SatuanProdukTableTableReferences),
      SatuanProdukTableData,
      PrefetchHooks Function({
        bool produkId,
        bool itemPembelianTableRefs,
        bool pendingPembelianItemTableRefs,
      })
    >;
typedef $$SupplierTableTableCreateCompanionBuilder =
    SupplierTableCompanion Function({
      Value<int> id,
      required String nama,
      Value<String?> telepon,
      Value<String?> alamat,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$SupplierTableTableUpdateCompanionBuilder =
    SupplierTableCompanion Function({
      Value<int> id,
      Value<String> nama,
      Value<String?> telepon,
      Value<String?> alamat,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$SupplierTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $SupplierTableTable, SupplierTableData> {
  $$SupplierTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $SupplierProdukTableTable,
    List<SupplierProdukTableData>
  >
  _supplierProdukTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.supplierProdukTable,
        aliasName: $_aliasNameGenerator(
          db.supplierTable.id,
          db.supplierProdukTable.supplierId,
        ),
      );

  $$SupplierProdukTableTableProcessedTableManager get supplierProdukTableRefs {
    final manager = $$SupplierProdukTableTableTableManager(
      $_db,
      $_db.supplierProdukTable,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _supplierProdukTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PembelianTableTable, List<PembelianTableData>>
  _pembelianTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pembelianTable,
    aliasName: $_aliasNameGenerator(
      db.supplierTable.id,
      db.pembelianTable.supplierId,
    ),
  );

  $$PembelianTableTableProcessedTableManager get pembelianTableRefs {
    final manager = $$PembelianTableTableTableManager(
      $_db,
      $_db.pembelianTable,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_pembelianTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $PendingPembelianTableTable,
    List<PendingPembelianTableData>
  >
  _pendingPembelianTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.pendingPembelianTable,
        aliasName: $_aliasNameGenerator(
          db.supplierTable.id,
          db.pendingPembelianTable.supplierId,
        ),
      );

  $$PendingPembelianTableTableProcessedTableManager
  get pendingPembelianTableRefs {
    final manager = $$PendingPembelianTableTableTableManager(
      $_db,
      $_db.pendingPembelianTable,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _pendingPembelianTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $HutangPiutangTableTable,
    List<HutangPiutangTableData>
  >
  _hutangPiutangTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.hutangPiutangTable,
        aliasName: $_aliasNameGenerator(
          db.supplierTable.id,
          db.hutangPiutangTable.supplierId,
        ),
      );

  $$HutangPiutangTableTableProcessedTableManager get hutangPiutangTableRefs {
    final manager = $$HutangPiutangTableTableTableManager(
      $_db,
      $_db.hutangPiutangTable,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _hutangPiutangTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SupplierTableTableFilterComposer
    extends Composer<_$AppDatabase, $SupplierTableTable> {
  $$SupplierTableTableFilterComposer({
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

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telepon => $composableBuilder(
    column: $table.telepon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> supplierProdukTableRefs(
    Expression<bool> Function($$SupplierProdukTableTableFilterComposer f) f,
  ) {
    final $$SupplierProdukTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.supplierProdukTable,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierProdukTableTableFilterComposer(
            $db: $db,
            $table: $db.supplierProdukTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pembelianTableRefs(
    Expression<bool> Function($$PembelianTableTableFilterComposer f) f,
  ) {
    final $$PembelianTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pembelianTable,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PembelianTableTableFilterComposer(
            $db: $db,
            $table: $db.pembelianTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pendingPembelianTableRefs(
    Expression<bool> Function($$PendingPembelianTableTableFilterComposer f) f,
  ) {
    final $$PendingPembelianTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.pendingPembelianTable,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PendingPembelianTableTableFilterComposer(
                $db: $db,
                $table: $db.pendingPembelianTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> hutangPiutangTableRefs(
    Expression<bool> Function($$HutangPiutangTableTableFilterComposer f) f,
  ) {
    final $$HutangPiutangTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hutangPiutangTable,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HutangPiutangTableTableFilterComposer(
            $db: $db,
            $table: $db.hutangPiutangTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SupplierTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SupplierTableTable> {
  $$SupplierTableTableOrderingComposer({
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

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telepon => $composableBuilder(
    column: $table.telepon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SupplierTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SupplierTableTable> {
  $$SupplierTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get telepon =>
      $composableBuilder(column: $table.telepon, builder: (column) => column);

  GeneratedColumn<String> get alamat =>
      $composableBuilder(column: $table.alamat, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> supplierProdukTableRefs<T extends Object>(
    Expression<T> Function($$SupplierProdukTableTableAnnotationComposer a) f,
  ) {
    final $$SupplierProdukTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.supplierProdukTable,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SupplierProdukTableTableAnnotationComposer(
                $db: $db,
                $table: $db.supplierProdukTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> pembelianTableRefs<T extends Object>(
    Expression<T> Function($$PembelianTableTableAnnotationComposer a) f,
  ) {
    final $$PembelianTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pembelianTable,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PembelianTableTableAnnotationComposer(
            $db: $db,
            $table: $db.pembelianTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pendingPembelianTableRefs<T extends Object>(
    Expression<T> Function($$PendingPembelianTableTableAnnotationComposer a) f,
  ) {
    final $$PendingPembelianTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.pendingPembelianTable,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PendingPembelianTableTableAnnotationComposer(
                $db: $db,
                $table: $db.pendingPembelianTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> hutangPiutangTableRefs<T extends Object>(
    Expression<T> Function($$HutangPiutangTableTableAnnotationComposer a) f,
  ) {
    final $$HutangPiutangTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.hutangPiutangTable,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HutangPiutangTableTableAnnotationComposer(
                $db: $db,
                $table: $db.hutangPiutangTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SupplierTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SupplierTableTable,
          SupplierTableData,
          $$SupplierTableTableFilterComposer,
          $$SupplierTableTableOrderingComposer,
          $$SupplierTableTableAnnotationComposer,
          $$SupplierTableTableCreateCompanionBuilder,
          $$SupplierTableTableUpdateCompanionBuilder,
          (SupplierTableData, $$SupplierTableTableReferences),
          SupplierTableData,
          PrefetchHooks Function({
            bool supplierProdukTableRefs,
            bool pembelianTableRefs,
            bool pendingPembelianTableRefs,
            bool hutangPiutangTableRefs,
          })
        > {
  $$SupplierTableTableTableManager(_$AppDatabase db, $SupplierTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SupplierTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SupplierTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SupplierTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String?> telepon = const Value.absent(),
                Value<String?> alamat = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SupplierTableCompanion(
                id: id,
                nama: nama,
                telepon: telepon,
                alamat: alamat,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nama,
                Value<String?> telepon = const Value.absent(),
                Value<String?> alamat = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => SupplierTableCompanion.insert(
                id: id,
                nama: nama,
                telepon: telepon,
                alamat: alamat,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SupplierTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                supplierProdukTableRefs = false,
                pembelianTableRefs = false,
                pendingPembelianTableRefs = false,
                hutangPiutangTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (supplierProdukTableRefs) db.supplierProdukTable,
                    if (pembelianTableRefs) db.pembelianTable,
                    if (pendingPembelianTableRefs) db.pendingPembelianTable,
                    if (hutangPiutangTableRefs) db.hutangPiutangTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (supplierProdukTableRefs)
                        await $_getPrefetchedData<
                          SupplierTableData,
                          $SupplierTableTable,
                          SupplierProdukTableData
                        >(
                          currentTable: table,
                          referencedTable: $$SupplierTableTableReferences
                              ._supplierProdukTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SupplierTableTableReferences(
                                db,
                                table,
                                p0,
                              ).supplierProdukTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.supplierId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (pembelianTableRefs)
                        await $_getPrefetchedData<
                          SupplierTableData,
                          $SupplierTableTable,
                          PembelianTableData
                        >(
                          currentTable: table,
                          referencedTable: $$SupplierTableTableReferences
                              ._pembelianTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SupplierTableTableReferences(
                                db,
                                table,
                                p0,
                              ).pembelianTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.supplierId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (pendingPembelianTableRefs)
                        await $_getPrefetchedData<
                          SupplierTableData,
                          $SupplierTableTable,
                          PendingPembelianTableData
                        >(
                          currentTable: table,
                          referencedTable: $$SupplierTableTableReferences
                              ._pendingPembelianTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SupplierTableTableReferences(
                                db,
                                table,
                                p0,
                              ).pendingPembelianTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.supplierId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (hutangPiutangTableRefs)
                        await $_getPrefetchedData<
                          SupplierTableData,
                          $SupplierTableTable,
                          HutangPiutangTableData
                        >(
                          currentTable: table,
                          referencedTable: $$SupplierTableTableReferences
                              ._hutangPiutangTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SupplierTableTableReferences(
                                db,
                                table,
                                p0,
                              ).hutangPiutangTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.supplierId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SupplierTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SupplierTableTable,
      SupplierTableData,
      $$SupplierTableTableFilterComposer,
      $$SupplierTableTableOrderingComposer,
      $$SupplierTableTableAnnotationComposer,
      $$SupplierTableTableCreateCompanionBuilder,
      $$SupplierTableTableUpdateCompanionBuilder,
      (SupplierTableData, $$SupplierTableTableReferences),
      SupplierTableData,
      PrefetchHooks Function({
        bool supplierProdukTableRefs,
        bool pembelianTableRefs,
        bool pendingPembelianTableRefs,
        bool hutangPiutangTableRefs,
      })
    >;
typedef $$SupplierProdukTableTableCreateCompanionBuilder =
    SupplierProdukTableCompanion Function({
      Value<int> id,
      required int supplierId,
      required int produkId,
    });
typedef $$SupplierProdukTableTableUpdateCompanionBuilder =
    SupplierProdukTableCompanion Function({
      Value<int> id,
      Value<int> supplierId,
      Value<int> produkId,
    });

final class $$SupplierProdukTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SupplierProdukTableTable,
          SupplierProdukTableData
        > {
  $$SupplierProdukTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SupplierTableTable _supplierIdTable(_$AppDatabase db) =>
      db.supplierTable.createAlias(
        $_aliasNameGenerator(
          db.supplierProdukTable.supplierId,
          db.supplierTable.id,
        ),
      );

  $$SupplierTableTableProcessedTableManager get supplierId {
    final $_column = $_itemColumn<int>('supplier_id')!;

    final manager = $$SupplierTableTableTableManager(
      $_db,
      $_db.supplierTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProdukTableTable _produkIdTable(_$AppDatabase db) =>
      db.produkTable.createAlias(
        $_aliasNameGenerator(
          db.supplierProdukTable.produkId,
          db.produkTable.id,
        ),
      );

  $$ProdukTableTableProcessedTableManager get produkId {
    final $_column = $_itemColumn<int>('produk_id')!;

    final manager = $$ProdukTableTableTableManager(
      $_db,
      $_db.produkTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_produkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SupplierProdukTableTableFilterComposer
    extends Composer<_$AppDatabase, $SupplierProdukTableTable> {
  $$SupplierProdukTableTableFilterComposer({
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

  $$SupplierTableTableFilterComposer get supplierId {
    final $$SupplierTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.supplierTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierTableTableFilterComposer(
            $db: $db,
            $table: $db.supplierTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProdukTableTableFilterComposer get produkId {
    final $$ProdukTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produkTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdukTableTableFilterComposer(
            $db: $db,
            $table: $db.produkTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SupplierProdukTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SupplierProdukTableTable> {
  $$SupplierProdukTableTableOrderingComposer({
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

  $$SupplierTableTableOrderingComposer get supplierId {
    final $$SupplierTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.supplierTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierTableTableOrderingComposer(
            $db: $db,
            $table: $db.supplierTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProdukTableTableOrderingComposer get produkId {
    final $$ProdukTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produkTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdukTableTableOrderingComposer(
            $db: $db,
            $table: $db.produkTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SupplierProdukTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SupplierProdukTableTable> {
  $$SupplierProdukTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  $$SupplierTableTableAnnotationComposer get supplierId {
    final $$SupplierTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.supplierTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierTableTableAnnotationComposer(
            $db: $db,
            $table: $db.supplierTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProdukTableTableAnnotationComposer get produkId {
    final $$ProdukTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produkTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdukTableTableAnnotationComposer(
            $db: $db,
            $table: $db.produkTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SupplierProdukTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SupplierProdukTableTable,
          SupplierProdukTableData,
          $$SupplierProdukTableTableFilterComposer,
          $$SupplierProdukTableTableOrderingComposer,
          $$SupplierProdukTableTableAnnotationComposer,
          $$SupplierProdukTableTableCreateCompanionBuilder,
          $$SupplierProdukTableTableUpdateCompanionBuilder,
          (SupplierProdukTableData, $$SupplierProdukTableTableReferences),
          SupplierProdukTableData,
          PrefetchHooks Function({bool supplierId, bool produkId})
        > {
  $$SupplierProdukTableTableTableManager(
    _$AppDatabase db,
    $SupplierProdukTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SupplierProdukTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SupplierProdukTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SupplierProdukTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> supplierId = const Value.absent(),
                Value<int> produkId = const Value.absent(),
              }) => SupplierProdukTableCompanion(
                id: id,
                supplierId: supplierId,
                produkId: produkId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int supplierId,
                required int produkId,
              }) => SupplierProdukTableCompanion.insert(
                id: id,
                supplierId: supplierId,
                produkId: produkId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SupplierProdukTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({supplierId = false, produkId = false}) {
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
                    if (supplierId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.supplierId,
                                referencedTable:
                                    $$SupplierProdukTableTableReferences
                                        ._supplierIdTable(db),
                                referencedColumn:
                                    $$SupplierProdukTableTableReferences
                                        ._supplierIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (produkId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.produkId,
                                referencedTable:
                                    $$SupplierProdukTableTableReferences
                                        ._produkIdTable(db),
                                referencedColumn:
                                    $$SupplierProdukTableTableReferences
                                        ._produkIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$SupplierProdukTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SupplierProdukTableTable,
      SupplierProdukTableData,
      $$SupplierProdukTableTableFilterComposer,
      $$SupplierProdukTableTableOrderingComposer,
      $$SupplierProdukTableTableAnnotationComposer,
      $$SupplierProdukTableTableCreateCompanionBuilder,
      $$SupplierProdukTableTableUpdateCompanionBuilder,
      (SupplierProdukTableData, $$SupplierProdukTableTableReferences),
      SupplierProdukTableData,
      PrefetchHooks Function({bool supplierId, bool produkId})
    >;
typedef $$PelangganTableTableCreateCompanionBuilder =
    PelangganTableCompanion Function({
      Value<int> id,
      required String nama,
      Value<String?> telepon,
      Value<String?> alamat,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$PelangganTableTableUpdateCompanionBuilder =
    PelangganTableCompanion Function({
      Value<int> id,
      Value<String> nama,
      Value<String?> telepon,
      Value<String?> alamat,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$PelangganTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PelangganTableTable,
          PelangganTableData
        > {
  $$PelangganTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$TransaksiTableTable, List<TransaksiTableData>>
  _transaksiTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transaksiTable,
    aliasName: $_aliasNameGenerator(
      db.pelangganTable.id,
      db.transaksiTable.pelangganId,
    ),
  );

  $$TransaksiTableTableProcessedTableManager get transaksiTableRefs {
    final manager = $$TransaksiTableTableTableManager(
      $_db,
      $_db.transaksiTable,
    ).filter((f) => f.pelangganId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transaksiTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $HutangPiutangTableTable,
    List<HutangPiutangTableData>
  >
  _hutangPiutangTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.hutangPiutangTable,
        aliasName: $_aliasNameGenerator(
          db.pelangganTable.id,
          db.hutangPiutangTable.pelangganId,
        ),
      );

  $$HutangPiutangTableTableProcessedTableManager get hutangPiutangTableRefs {
    final manager = $$HutangPiutangTableTableTableManager(
      $_db,
      $_db.hutangPiutangTable,
    ).filter((f) => f.pelangganId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _hutangPiutangTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PelangganTableTableFilterComposer
    extends Composer<_$AppDatabase, $PelangganTableTable> {
  $$PelangganTableTableFilterComposer({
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

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telepon => $composableBuilder(
    column: $table.telepon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> transaksiTableRefs(
    Expression<bool> Function($$TransaksiTableTableFilterComposer f) f,
  ) {
    final $$TransaksiTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transaksiTable,
      getReferencedColumn: (t) => t.pelangganId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaksiTableTableFilterComposer(
            $db: $db,
            $table: $db.transaksiTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> hutangPiutangTableRefs(
    Expression<bool> Function($$HutangPiutangTableTableFilterComposer f) f,
  ) {
    final $$HutangPiutangTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hutangPiutangTable,
      getReferencedColumn: (t) => t.pelangganId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HutangPiutangTableTableFilterComposer(
            $db: $db,
            $table: $db.hutangPiutangTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PelangganTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PelangganTableTable> {
  $$PelangganTableTableOrderingComposer({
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

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telepon => $composableBuilder(
    column: $table.telepon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PelangganTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PelangganTableTable> {
  $$PelangganTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get telepon =>
      $composableBuilder(column: $table.telepon, builder: (column) => column);

  GeneratedColumn<String> get alamat =>
      $composableBuilder(column: $table.alamat, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> transaksiTableRefs<T extends Object>(
    Expression<T> Function($$TransaksiTableTableAnnotationComposer a) f,
  ) {
    final $$TransaksiTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transaksiTable,
      getReferencedColumn: (t) => t.pelangganId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaksiTableTableAnnotationComposer(
            $db: $db,
            $table: $db.transaksiTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> hutangPiutangTableRefs<T extends Object>(
    Expression<T> Function($$HutangPiutangTableTableAnnotationComposer a) f,
  ) {
    final $$HutangPiutangTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.hutangPiutangTable,
          getReferencedColumn: (t) => t.pelangganId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HutangPiutangTableTableAnnotationComposer(
                $db: $db,
                $table: $db.hutangPiutangTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PelangganTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PelangganTableTable,
          PelangganTableData,
          $$PelangganTableTableFilterComposer,
          $$PelangganTableTableOrderingComposer,
          $$PelangganTableTableAnnotationComposer,
          $$PelangganTableTableCreateCompanionBuilder,
          $$PelangganTableTableUpdateCompanionBuilder,
          (PelangganTableData, $$PelangganTableTableReferences),
          PelangganTableData,
          PrefetchHooks Function({
            bool transaksiTableRefs,
            bool hutangPiutangTableRefs,
          })
        > {
  $$PelangganTableTableTableManager(
    _$AppDatabase db,
    $PelangganTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PelangganTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PelangganTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PelangganTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String?> telepon = const Value.absent(),
                Value<String?> alamat = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => PelangganTableCompanion(
                id: id,
                nama: nama,
                telepon: telepon,
                alamat: alamat,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nama,
                Value<String?> telepon = const Value.absent(),
                Value<String?> alamat = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => PelangganTableCompanion.insert(
                id: id,
                nama: nama,
                telepon: telepon,
                alamat: alamat,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PelangganTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({transaksiTableRefs = false, hutangPiutangTableRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transaksiTableRefs) db.transaksiTable,
                    if (hutangPiutangTableRefs) db.hutangPiutangTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transaksiTableRefs)
                        await $_getPrefetchedData<
                          PelangganTableData,
                          $PelangganTableTable,
                          TransaksiTableData
                        >(
                          currentTable: table,
                          referencedTable: $$PelangganTableTableReferences
                              ._transaksiTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PelangganTableTableReferences(
                                db,
                                table,
                                p0,
                              ).transaksiTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.pelangganId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (hutangPiutangTableRefs)
                        await $_getPrefetchedData<
                          PelangganTableData,
                          $PelangganTableTable,
                          HutangPiutangTableData
                        >(
                          currentTable: table,
                          referencedTable: $$PelangganTableTableReferences
                              ._hutangPiutangTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PelangganTableTableReferences(
                                db,
                                table,
                                p0,
                              ).hutangPiutangTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.pelangganId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PelangganTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PelangganTableTable,
      PelangganTableData,
      $$PelangganTableTableFilterComposer,
      $$PelangganTableTableOrderingComposer,
      $$PelangganTableTableAnnotationComposer,
      $$PelangganTableTableCreateCompanionBuilder,
      $$PelangganTableTableUpdateCompanionBuilder,
      (PelangganTableData, $$PelangganTableTableReferences),
      PelangganTableData,
      PrefetchHooks Function({
        bool transaksiTableRefs,
        bool hutangPiutangTableRefs,
      })
    >;
typedef $$TransaksiTableTableCreateCompanionBuilder =
    TransaksiTableCompanion Function({
      Value<int> id,
      required String invoiceNumber,
      Value<int?> pelangganId,
      required double total,
      required double bayar,
      required double kembali,
      required String status,
      required DateTime createdAt,
    });
typedef $$TransaksiTableTableUpdateCompanionBuilder =
    TransaksiTableCompanion Function({
      Value<int> id,
      Value<String> invoiceNumber,
      Value<int?> pelangganId,
      Value<double> total,
      Value<double> bayar,
      Value<double> kembali,
      Value<String> status,
      Value<DateTime> createdAt,
    });

final class $$TransaksiTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TransaksiTableTable,
          TransaksiTableData
        > {
  $$TransaksiTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PelangganTableTable _pelangganIdTable(_$AppDatabase db) =>
      db.pelangganTable.createAlias(
        $_aliasNameGenerator(
          db.transaksiTable.pelangganId,
          db.pelangganTable.id,
        ),
      );

  $$PelangganTableTableProcessedTableManager? get pelangganId {
    final $_column = $_itemColumn<int>('pelanggan_id');
    if ($_column == null) return null;
    final manager = $$PelangganTableTableTableManager(
      $_db,
      $_db.pelangganTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pelangganIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $TransaksiItemTableTable,
    List<TransaksiItemTableData>
  >
  _transaksiItemTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transaksiItemTable,
        aliasName: $_aliasNameGenerator(
          db.transaksiTable.id,
          db.transaksiItemTable.transaksiId,
        ),
      );

  $$TransaksiItemTableTableProcessedTableManager get transaksiItemTableRefs {
    final manager = $$TransaksiItemTableTableTableManager(
      $_db,
      $_db.transaksiItemTable,
    ).filter((f) => f.transaksiId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transaksiItemTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TransaksiTableTableFilterComposer
    extends Composer<_$AppDatabase, $TransaksiTableTable> {
  $$TransaksiTableTableFilterComposer({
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

  ColumnFilters<String> get invoiceNumber => $composableBuilder(
    column: $table.invoiceNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bayar => $composableBuilder(
    column: $table.bayar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kembali => $composableBuilder(
    column: $table.kembali,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PelangganTableTableFilterComposer get pelangganId {
    final $$PelangganTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pelangganId,
      referencedTable: $db.pelangganTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PelangganTableTableFilterComposer(
            $db: $db,
            $table: $db.pelangganTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> transaksiItemTableRefs(
    Expression<bool> Function($$TransaksiItemTableTableFilterComposer f) f,
  ) {
    final $$TransaksiItemTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transaksiItemTable,
      getReferencedColumn: (t) => t.transaksiId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaksiItemTableTableFilterComposer(
            $db: $db,
            $table: $db.transaksiItemTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TransaksiTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TransaksiTableTable> {
  $$TransaksiTableTableOrderingComposer({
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

  ColumnOrderings<String> get invoiceNumber => $composableBuilder(
    column: $table.invoiceNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bayar => $composableBuilder(
    column: $table.bayar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kembali => $composableBuilder(
    column: $table.kembali,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PelangganTableTableOrderingComposer get pelangganId {
    final $$PelangganTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pelangganId,
      referencedTable: $db.pelangganTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PelangganTableTableOrderingComposer(
            $db: $db,
            $table: $db.pelangganTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransaksiTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransaksiTableTable> {
  $$TransaksiTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get invoiceNumber => $composableBuilder(
    column: $table.invoiceNumber,
    builder: (column) => column,
  );

  GeneratedColumn<double> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<double> get bayar =>
      $composableBuilder(column: $table.bayar, builder: (column) => column);

  GeneratedColumn<double> get kembali =>
      $composableBuilder(column: $table.kembali, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$PelangganTableTableAnnotationComposer get pelangganId {
    final $$PelangganTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pelangganId,
      referencedTable: $db.pelangganTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PelangganTableTableAnnotationComposer(
            $db: $db,
            $table: $db.pelangganTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> transaksiItemTableRefs<T extends Object>(
    Expression<T> Function($$TransaksiItemTableTableAnnotationComposer a) f,
  ) {
    final $$TransaksiItemTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transaksiItemTable,
          getReferencedColumn: (t) => t.transaksiId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransaksiItemTableTableAnnotationComposer(
                $db: $db,
                $table: $db.transaksiItemTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TransaksiTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransaksiTableTable,
          TransaksiTableData,
          $$TransaksiTableTableFilterComposer,
          $$TransaksiTableTableOrderingComposer,
          $$TransaksiTableTableAnnotationComposer,
          $$TransaksiTableTableCreateCompanionBuilder,
          $$TransaksiTableTableUpdateCompanionBuilder,
          (TransaksiTableData, $$TransaksiTableTableReferences),
          TransaksiTableData,
          PrefetchHooks Function({
            bool pelangganId,
            bool transaksiItemTableRefs,
          })
        > {
  $$TransaksiTableTableTableManager(
    _$AppDatabase db,
    $TransaksiTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransaksiTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransaksiTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransaksiTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> invoiceNumber = const Value.absent(),
                Value<int?> pelangganId = const Value.absent(),
                Value<double> total = const Value.absent(),
                Value<double> bayar = const Value.absent(),
                Value<double> kembali = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => TransaksiTableCompanion(
                id: id,
                invoiceNumber: invoiceNumber,
                pelangganId: pelangganId,
                total: total,
                bayar: bayar,
                kembali: kembali,
                status: status,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String invoiceNumber,
                Value<int?> pelangganId = const Value.absent(),
                required double total,
                required double bayar,
                required double kembali,
                required String status,
                required DateTime createdAt,
              }) => TransaksiTableCompanion.insert(
                id: id,
                invoiceNumber: invoiceNumber,
                pelangganId: pelangganId,
                total: total,
                bayar: bayar,
                kembali: kembali,
                status: status,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TransaksiTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({pelangganId = false, transaksiItemTableRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transaksiItemTableRefs) db.transaksiItemTable,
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
                        if (pelangganId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.pelangganId,
                                    referencedTable:
                                        $$TransaksiTableTableReferences
                                            ._pelangganIdTable(db),
                                    referencedColumn:
                                        $$TransaksiTableTableReferences
                                            ._pelangganIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transaksiItemTableRefs)
                        await $_getPrefetchedData<
                          TransaksiTableData,
                          $TransaksiTableTable,
                          TransaksiItemTableData
                        >(
                          currentTable: table,
                          referencedTable: $$TransaksiTableTableReferences
                              ._transaksiItemTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TransaksiTableTableReferences(
                                db,
                                table,
                                p0,
                              ).transaksiItemTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.transaksiId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TransaksiTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransaksiTableTable,
      TransaksiTableData,
      $$TransaksiTableTableFilterComposer,
      $$TransaksiTableTableOrderingComposer,
      $$TransaksiTableTableAnnotationComposer,
      $$TransaksiTableTableCreateCompanionBuilder,
      $$TransaksiTableTableUpdateCompanionBuilder,
      (TransaksiTableData, $$TransaksiTableTableReferences),
      TransaksiTableData,
      PrefetchHooks Function({bool pelangganId, bool transaksiItemTableRefs})
    >;
typedef $$TransaksiItemTableTableCreateCompanionBuilder =
    TransaksiItemTableCompanion Function({
      Value<int> id,
      required int transaksiId,
      required int produkId,
      required int qty,
      required double hargaSatuan,
      required double subtotal,
    });
typedef $$TransaksiItemTableTableUpdateCompanionBuilder =
    TransaksiItemTableCompanion Function({
      Value<int> id,
      Value<int> transaksiId,
      Value<int> produkId,
      Value<int> qty,
      Value<double> hargaSatuan,
      Value<double> subtotal,
    });

final class $$TransaksiItemTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TransaksiItemTableTable,
          TransaksiItemTableData
        > {
  $$TransaksiItemTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TransaksiTableTable _transaksiIdTable(_$AppDatabase db) =>
      db.transaksiTable.createAlias(
        $_aliasNameGenerator(
          db.transaksiItemTable.transaksiId,
          db.transaksiTable.id,
        ),
      );

  $$TransaksiTableTableProcessedTableManager get transaksiId {
    final $_column = $_itemColumn<int>('transaksi_id')!;

    final manager = $$TransaksiTableTableTableManager(
      $_db,
      $_db.transaksiTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_transaksiIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProdukTableTable _produkIdTable(_$AppDatabase db) =>
      db.produkTable.createAlias(
        $_aliasNameGenerator(db.transaksiItemTable.produkId, db.produkTable.id),
      );

  $$ProdukTableTableProcessedTableManager get produkId {
    final $_column = $_itemColumn<int>('produk_id')!;

    final manager = $$ProdukTableTableTableManager(
      $_db,
      $_db.produkTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_produkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TransaksiItemTableTableFilterComposer
    extends Composer<_$AppDatabase, $TransaksiItemTableTable> {
  $$TransaksiItemTableTableFilterComposer({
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

  ColumnFilters<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hargaSatuan => $composableBuilder(
    column: $table.hargaSatuan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnFilters(column),
  );

  $$TransaksiTableTableFilterComposer get transaksiId {
    final $$TransaksiTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaksiId,
      referencedTable: $db.transaksiTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaksiTableTableFilterComposer(
            $db: $db,
            $table: $db.transaksiTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProdukTableTableFilterComposer get produkId {
    final $$ProdukTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produkTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdukTableTableFilterComposer(
            $db: $db,
            $table: $db.produkTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransaksiItemTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TransaksiItemTableTable> {
  $$TransaksiItemTableTableOrderingComposer({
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

  ColumnOrderings<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hargaSatuan => $composableBuilder(
    column: $table.hargaSatuan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnOrderings(column),
  );

  $$TransaksiTableTableOrderingComposer get transaksiId {
    final $$TransaksiTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaksiId,
      referencedTable: $db.transaksiTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaksiTableTableOrderingComposer(
            $db: $db,
            $table: $db.transaksiTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProdukTableTableOrderingComposer get produkId {
    final $$ProdukTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produkTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdukTableTableOrderingComposer(
            $db: $db,
            $table: $db.produkTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransaksiItemTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransaksiItemTableTable> {
  $$TransaksiItemTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<double> get hargaSatuan => $composableBuilder(
    column: $table.hargaSatuan,
    builder: (column) => column,
  );

  GeneratedColumn<double> get subtotal =>
      $composableBuilder(column: $table.subtotal, builder: (column) => column);

  $$TransaksiTableTableAnnotationComposer get transaksiId {
    final $$TransaksiTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transaksiId,
      referencedTable: $db.transaksiTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransaksiTableTableAnnotationComposer(
            $db: $db,
            $table: $db.transaksiTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProdukTableTableAnnotationComposer get produkId {
    final $$ProdukTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produkTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdukTableTableAnnotationComposer(
            $db: $db,
            $table: $db.produkTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransaksiItemTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransaksiItemTableTable,
          TransaksiItemTableData,
          $$TransaksiItemTableTableFilterComposer,
          $$TransaksiItemTableTableOrderingComposer,
          $$TransaksiItemTableTableAnnotationComposer,
          $$TransaksiItemTableTableCreateCompanionBuilder,
          $$TransaksiItemTableTableUpdateCompanionBuilder,
          (TransaksiItemTableData, $$TransaksiItemTableTableReferences),
          TransaksiItemTableData,
          PrefetchHooks Function({bool transaksiId, bool produkId})
        > {
  $$TransaksiItemTableTableTableManager(
    _$AppDatabase db,
    $TransaksiItemTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransaksiItemTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransaksiItemTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransaksiItemTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> transaksiId = const Value.absent(),
                Value<int> produkId = const Value.absent(),
                Value<int> qty = const Value.absent(),
                Value<double> hargaSatuan = const Value.absent(),
                Value<double> subtotal = const Value.absent(),
              }) => TransaksiItemTableCompanion(
                id: id,
                transaksiId: transaksiId,
                produkId: produkId,
                qty: qty,
                hargaSatuan: hargaSatuan,
                subtotal: subtotal,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int transaksiId,
                required int produkId,
                required int qty,
                required double hargaSatuan,
                required double subtotal,
              }) => TransaksiItemTableCompanion.insert(
                id: id,
                transaksiId: transaksiId,
                produkId: produkId,
                qty: qty,
                hargaSatuan: hargaSatuan,
                subtotal: subtotal,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TransaksiItemTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({transaksiId = false, produkId = false}) {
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
                    if (transaksiId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.transaksiId,
                                referencedTable:
                                    $$TransaksiItemTableTableReferences
                                        ._transaksiIdTable(db),
                                referencedColumn:
                                    $$TransaksiItemTableTableReferences
                                        ._transaksiIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (produkId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.produkId,
                                referencedTable:
                                    $$TransaksiItemTableTableReferences
                                        ._produkIdTable(db),
                                referencedColumn:
                                    $$TransaksiItemTableTableReferences
                                        ._produkIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$TransaksiItemTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransaksiItemTableTable,
      TransaksiItemTableData,
      $$TransaksiItemTableTableFilterComposer,
      $$TransaksiItemTableTableOrderingComposer,
      $$TransaksiItemTableTableAnnotationComposer,
      $$TransaksiItemTableTableCreateCompanionBuilder,
      $$TransaksiItemTableTableUpdateCompanionBuilder,
      (TransaksiItemTableData, $$TransaksiItemTableTableReferences),
      TransaksiItemTableData,
      PrefetchHooks Function({bool transaksiId, bool produkId})
    >;
typedef $$PembelianTableTableCreateCompanionBuilder =
    PembelianTableCompanion Function({
      Value<int> id,
      required String invoice,
      required int supplierId,
      required double total,
      required DateTime createdAt,
    });
typedef $$PembelianTableTableUpdateCompanionBuilder =
    PembelianTableCompanion Function({
      Value<int> id,
      Value<String> invoice,
      Value<int> supplierId,
      Value<double> total,
      Value<DateTime> createdAt,
    });

final class $$PembelianTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PembelianTableTable,
          PembelianTableData
        > {
  $$PembelianTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SupplierTableTable _supplierIdTable(_$AppDatabase db) =>
      db.supplierTable.createAlias(
        $_aliasNameGenerator(db.pembelianTable.supplierId, db.supplierTable.id),
      );

  $$SupplierTableTableProcessedTableManager get supplierId {
    final $_column = $_itemColumn<int>('supplier_id')!;

    final manager = $$SupplierTableTableTableManager(
      $_db,
      $_db.supplierTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ItemPembelianTableTable,
    List<ItemPembelianTableData>
  >
  _itemPembelianTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.itemPembelianTable,
        aliasName: $_aliasNameGenerator(
          db.pembelianTable.id,
          db.itemPembelianTable.pembelianId,
        ),
      );

  $$ItemPembelianTableTableProcessedTableManager get itemPembelianTableRefs {
    final manager = $$ItemPembelianTableTableTableManager(
      $_db,
      $_db.itemPembelianTable,
    ).filter((f) => f.pembelianId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _itemPembelianTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PembelianTableTableFilterComposer
    extends Composer<_$AppDatabase, $PembelianTableTable> {
  $$PembelianTableTableFilterComposer({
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

  ColumnFilters<String> get invoice => $composableBuilder(
    column: $table.invoice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SupplierTableTableFilterComposer get supplierId {
    final $$SupplierTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.supplierTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierTableTableFilterComposer(
            $db: $db,
            $table: $db.supplierTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> itemPembelianTableRefs(
    Expression<bool> Function($$ItemPembelianTableTableFilterComposer f) f,
  ) {
    final $$ItemPembelianTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itemPembelianTable,
      getReferencedColumn: (t) => t.pembelianId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItemPembelianTableTableFilterComposer(
            $db: $db,
            $table: $db.itemPembelianTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PembelianTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PembelianTableTable> {
  $$PembelianTableTableOrderingComposer({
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

  ColumnOrderings<String> get invoice => $composableBuilder(
    column: $table.invoice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SupplierTableTableOrderingComposer get supplierId {
    final $$SupplierTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.supplierTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierTableTableOrderingComposer(
            $db: $db,
            $table: $db.supplierTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PembelianTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PembelianTableTable> {
  $$PembelianTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get invoice =>
      $composableBuilder(column: $table.invoice, builder: (column) => column);

  GeneratedColumn<double> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$SupplierTableTableAnnotationComposer get supplierId {
    final $$SupplierTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.supplierTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierTableTableAnnotationComposer(
            $db: $db,
            $table: $db.supplierTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> itemPembelianTableRefs<T extends Object>(
    Expression<T> Function($$ItemPembelianTableTableAnnotationComposer a) f,
  ) {
    final $$ItemPembelianTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.itemPembelianTable,
          getReferencedColumn: (t) => t.pembelianId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ItemPembelianTableTableAnnotationComposer(
                $db: $db,
                $table: $db.itemPembelianTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PembelianTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PembelianTableTable,
          PembelianTableData,
          $$PembelianTableTableFilterComposer,
          $$PembelianTableTableOrderingComposer,
          $$PembelianTableTableAnnotationComposer,
          $$PembelianTableTableCreateCompanionBuilder,
          $$PembelianTableTableUpdateCompanionBuilder,
          (PembelianTableData, $$PembelianTableTableReferences),
          PembelianTableData,
          PrefetchHooks Function({bool supplierId, bool itemPembelianTableRefs})
        > {
  $$PembelianTableTableTableManager(
    _$AppDatabase db,
    $PembelianTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PembelianTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PembelianTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PembelianTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> invoice = const Value.absent(),
                Value<int> supplierId = const Value.absent(),
                Value<double> total = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => PembelianTableCompanion(
                id: id,
                invoice: invoice,
                supplierId: supplierId,
                total: total,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String invoice,
                required int supplierId,
                required double total,
                required DateTime createdAt,
              }) => PembelianTableCompanion.insert(
                id: id,
                invoice: invoice,
                supplierId: supplierId,
                total: total,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PembelianTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({supplierId = false, itemPembelianTableRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (itemPembelianTableRefs) db.itemPembelianTable,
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
                        if (supplierId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.supplierId,
                                    referencedTable:
                                        $$PembelianTableTableReferences
                                            ._supplierIdTable(db),
                                    referencedColumn:
                                        $$PembelianTableTableReferences
                                            ._supplierIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (itemPembelianTableRefs)
                        await $_getPrefetchedData<
                          PembelianTableData,
                          $PembelianTableTable,
                          ItemPembelianTableData
                        >(
                          currentTable: table,
                          referencedTable: $$PembelianTableTableReferences
                              ._itemPembelianTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PembelianTableTableReferences(
                                db,
                                table,
                                p0,
                              ).itemPembelianTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.pembelianId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PembelianTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PembelianTableTable,
      PembelianTableData,
      $$PembelianTableTableFilterComposer,
      $$PembelianTableTableOrderingComposer,
      $$PembelianTableTableAnnotationComposer,
      $$PembelianTableTableCreateCompanionBuilder,
      $$PembelianTableTableUpdateCompanionBuilder,
      (PembelianTableData, $$PembelianTableTableReferences),
      PembelianTableData,
      PrefetchHooks Function({bool supplierId, bool itemPembelianTableRefs})
    >;
typedef $$ItemPembelianTableTableCreateCompanionBuilder =
    ItemPembelianTableCompanion Function({
      Value<int> id,
      required int pembelianId,
      required int produkId,
      required int qty,
      required double hargaSatuan,
      required double subtotal,
      Value<int?> satuanId,
      Value<double> konversi,
    });
typedef $$ItemPembelianTableTableUpdateCompanionBuilder =
    ItemPembelianTableCompanion Function({
      Value<int> id,
      Value<int> pembelianId,
      Value<int> produkId,
      Value<int> qty,
      Value<double> hargaSatuan,
      Value<double> subtotal,
      Value<int?> satuanId,
      Value<double> konversi,
    });

final class $$ItemPembelianTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ItemPembelianTableTable,
          ItemPembelianTableData
        > {
  $$ItemPembelianTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PembelianTableTable _pembelianIdTable(_$AppDatabase db) =>
      db.pembelianTable.createAlias(
        $_aliasNameGenerator(
          db.itemPembelianTable.pembelianId,
          db.pembelianTable.id,
        ),
      );

  $$PembelianTableTableProcessedTableManager get pembelianId {
    final $_column = $_itemColumn<int>('pembelian_id')!;

    final manager = $$PembelianTableTableTableManager(
      $_db,
      $_db.pembelianTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pembelianIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProdukTableTable _produkIdTable(_$AppDatabase db) =>
      db.produkTable.createAlias(
        $_aliasNameGenerator(db.itemPembelianTable.produkId, db.produkTable.id),
      );

  $$ProdukTableTableProcessedTableManager get produkId {
    final $_column = $_itemColumn<int>('produk_id')!;

    final manager = $$ProdukTableTableTableManager(
      $_db,
      $_db.produkTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_produkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SatuanProdukTableTable _satuanIdTable(_$AppDatabase db) =>
      db.satuanProdukTable.createAlias(
        $_aliasNameGenerator(
          db.itemPembelianTable.satuanId,
          db.satuanProdukTable.id,
        ),
      );

  $$SatuanProdukTableTableProcessedTableManager? get satuanId {
    final $_column = $_itemColumn<int>('satuan_id');
    if ($_column == null) return null;
    final manager = $$SatuanProdukTableTableTableManager(
      $_db,
      $_db.satuanProdukTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_satuanIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ItemPembelianTableTableFilterComposer
    extends Composer<_$AppDatabase, $ItemPembelianTableTable> {
  $$ItemPembelianTableTableFilterComposer({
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

  ColumnFilters<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hargaSatuan => $composableBuilder(
    column: $table.hargaSatuan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get konversi => $composableBuilder(
    column: $table.konversi,
    builder: (column) => ColumnFilters(column),
  );

  $$PembelianTableTableFilterComposer get pembelianId {
    final $$PembelianTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pembelianId,
      referencedTable: $db.pembelianTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PembelianTableTableFilterComposer(
            $db: $db,
            $table: $db.pembelianTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProdukTableTableFilterComposer get produkId {
    final $$ProdukTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produkTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdukTableTableFilterComposer(
            $db: $db,
            $table: $db.produkTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SatuanProdukTableTableFilterComposer get satuanId {
    final $$SatuanProdukTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.satuanId,
      referencedTable: $db.satuanProdukTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SatuanProdukTableTableFilterComposer(
            $db: $db,
            $table: $db.satuanProdukTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItemPembelianTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ItemPembelianTableTable> {
  $$ItemPembelianTableTableOrderingComposer({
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

  ColumnOrderings<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hargaSatuan => $composableBuilder(
    column: $table.hargaSatuan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get konversi => $composableBuilder(
    column: $table.konversi,
    builder: (column) => ColumnOrderings(column),
  );

  $$PembelianTableTableOrderingComposer get pembelianId {
    final $$PembelianTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pembelianId,
      referencedTable: $db.pembelianTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PembelianTableTableOrderingComposer(
            $db: $db,
            $table: $db.pembelianTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProdukTableTableOrderingComposer get produkId {
    final $$ProdukTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produkTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdukTableTableOrderingComposer(
            $db: $db,
            $table: $db.produkTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SatuanProdukTableTableOrderingComposer get satuanId {
    final $$SatuanProdukTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.satuanId,
      referencedTable: $db.satuanProdukTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SatuanProdukTableTableOrderingComposer(
            $db: $db,
            $table: $db.satuanProdukTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItemPembelianTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ItemPembelianTableTable> {
  $$ItemPembelianTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<double> get hargaSatuan => $composableBuilder(
    column: $table.hargaSatuan,
    builder: (column) => column,
  );

  GeneratedColumn<double> get subtotal =>
      $composableBuilder(column: $table.subtotal, builder: (column) => column);

  GeneratedColumn<double> get konversi =>
      $composableBuilder(column: $table.konversi, builder: (column) => column);

  $$PembelianTableTableAnnotationComposer get pembelianId {
    final $$PembelianTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pembelianId,
      referencedTable: $db.pembelianTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PembelianTableTableAnnotationComposer(
            $db: $db,
            $table: $db.pembelianTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProdukTableTableAnnotationComposer get produkId {
    final $$ProdukTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produkTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdukTableTableAnnotationComposer(
            $db: $db,
            $table: $db.produkTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SatuanProdukTableTableAnnotationComposer get satuanId {
    final $$SatuanProdukTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.satuanId,
          referencedTable: $db.satuanProdukTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SatuanProdukTableTableAnnotationComposer(
                $db: $db,
                $table: $db.satuanProdukTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ItemPembelianTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItemPembelianTableTable,
          ItemPembelianTableData,
          $$ItemPembelianTableTableFilterComposer,
          $$ItemPembelianTableTableOrderingComposer,
          $$ItemPembelianTableTableAnnotationComposer,
          $$ItemPembelianTableTableCreateCompanionBuilder,
          $$ItemPembelianTableTableUpdateCompanionBuilder,
          (ItemPembelianTableData, $$ItemPembelianTableTableReferences),
          ItemPembelianTableData,
          PrefetchHooks Function({
            bool pembelianId,
            bool produkId,
            bool satuanId,
          })
        > {
  $$ItemPembelianTableTableTableManager(
    _$AppDatabase db,
    $ItemPembelianTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemPembelianTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItemPembelianTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ItemPembelianTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> pembelianId = const Value.absent(),
                Value<int> produkId = const Value.absent(),
                Value<int> qty = const Value.absent(),
                Value<double> hargaSatuan = const Value.absent(),
                Value<double> subtotal = const Value.absent(),
                Value<int?> satuanId = const Value.absent(),
                Value<double> konversi = const Value.absent(),
              }) => ItemPembelianTableCompanion(
                id: id,
                pembelianId: pembelianId,
                produkId: produkId,
                qty: qty,
                hargaSatuan: hargaSatuan,
                subtotal: subtotal,
                satuanId: satuanId,
                konversi: konversi,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int pembelianId,
                required int produkId,
                required int qty,
                required double hargaSatuan,
                required double subtotal,
                Value<int?> satuanId = const Value.absent(),
                Value<double> konversi = const Value.absent(),
              }) => ItemPembelianTableCompanion.insert(
                id: id,
                pembelianId: pembelianId,
                produkId: produkId,
                qty: qty,
                hargaSatuan: hargaSatuan,
                subtotal: subtotal,
                satuanId: satuanId,
                konversi: konversi,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ItemPembelianTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({pembelianId = false, produkId = false, satuanId = false}) {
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
                        if (pembelianId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.pembelianId,
                                    referencedTable:
                                        $$ItemPembelianTableTableReferences
                                            ._pembelianIdTable(db),
                                    referencedColumn:
                                        $$ItemPembelianTableTableReferences
                                            ._pembelianIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (produkId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.produkId,
                                    referencedTable:
                                        $$ItemPembelianTableTableReferences
                                            ._produkIdTable(db),
                                    referencedColumn:
                                        $$ItemPembelianTableTableReferences
                                            ._produkIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (satuanId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.satuanId,
                                    referencedTable:
                                        $$ItemPembelianTableTableReferences
                                            ._satuanIdTable(db),
                                    referencedColumn:
                                        $$ItemPembelianTableTableReferences
                                            ._satuanIdTable(db)
                                            .id,
                                  )
                                  as T;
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

typedef $$ItemPembelianTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItemPembelianTableTable,
      ItemPembelianTableData,
      $$ItemPembelianTableTableFilterComposer,
      $$ItemPembelianTableTableOrderingComposer,
      $$ItemPembelianTableTableAnnotationComposer,
      $$ItemPembelianTableTableCreateCompanionBuilder,
      $$ItemPembelianTableTableUpdateCompanionBuilder,
      (ItemPembelianTableData, $$ItemPembelianTableTableReferences),
      ItemPembelianTableData,
      PrefetchHooks Function({bool pembelianId, bool produkId, bool satuanId})
    >;
typedef $$PendingPembelianTableTableCreateCompanionBuilder =
    PendingPembelianTableCompanion Function({
      Value<int> id,
      required int supplierId,
      required double total,
      Value<String?> diskonTipe,
      Value<double?> diskonPersen,
      Value<double?> diskonNominal,
      Value<bool> isPpnEnabled,
      Value<double> ppnPercent,
      required DateTime createdAt,
    });
typedef $$PendingPembelianTableTableUpdateCompanionBuilder =
    PendingPembelianTableCompanion Function({
      Value<int> id,
      Value<int> supplierId,
      Value<double> total,
      Value<String?> diskonTipe,
      Value<double?> diskonPersen,
      Value<double?> diskonNominal,
      Value<bool> isPpnEnabled,
      Value<double> ppnPercent,
      Value<DateTime> createdAt,
    });

final class $$PendingPembelianTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PendingPembelianTableTable,
          PendingPembelianTableData
        > {
  $$PendingPembelianTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SupplierTableTable _supplierIdTable(_$AppDatabase db) =>
      db.supplierTable.createAlias(
        $_aliasNameGenerator(
          db.pendingPembelianTable.supplierId,
          db.supplierTable.id,
        ),
      );

  $$SupplierTableTableProcessedTableManager get supplierId {
    final $_column = $_itemColumn<int>('supplier_id')!;

    final manager = $$SupplierTableTableTableManager(
      $_db,
      $_db.supplierTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $PendingPembelianItemTableTable,
    List<PendingPembelianItemTableData>
  >
  _pendingPembelianItemTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.pendingPembelianItemTable,
        aliasName: $_aliasNameGenerator(
          db.pendingPembelianTable.id,
          db.pendingPembelianItemTable.pendingId,
        ),
      );

  $$PendingPembelianItemTableTableProcessedTableManager
  get pendingPembelianItemTableRefs {
    final manager = $$PendingPembelianItemTableTableTableManager(
      $_db,
      $_db.pendingPembelianItemTable,
    ).filter((f) => f.pendingId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _pendingPembelianItemTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PendingPembelianTableTableFilterComposer
    extends Composer<_$AppDatabase, $PendingPembelianTableTable> {
  $$PendingPembelianTableTableFilterComposer({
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

  ColumnFilters<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diskonTipe => $composableBuilder(
    column: $table.diskonTipe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get diskonPersen => $composableBuilder(
    column: $table.diskonPersen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get diskonNominal => $composableBuilder(
    column: $table.diskonNominal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPpnEnabled => $composableBuilder(
    column: $table.isPpnEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ppnPercent => $composableBuilder(
    column: $table.ppnPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SupplierTableTableFilterComposer get supplierId {
    final $$SupplierTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.supplierTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierTableTableFilterComposer(
            $db: $db,
            $table: $db.supplierTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> pendingPembelianItemTableRefs(
    Expression<bool> Function($$PendingPembelianItemTableTableFilterComposer f)
    f,
  ) {
    final $$PendingPembelianItemTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.pendingPembelianItemTable,
          getReferencedColumn: (t) => t.pendingId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PendingPembelianItemTableTableFilterComposer(
                $db: $db,
                $table: $db.pendingPembelianItemTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PendingPembelianTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PendingPembelianTableTable> {
  $$PendingPembelianTableTableOrderingComposer({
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

  ColumnOrderings<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diskonTipe => $composableBuilder(
    column: $table.diskonTipe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get diskonPersen => $composableBuilder(
    column: $table.diskonPersen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get diskonNominal => $composableBuilder(
    column: $table.diskonNominal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPpnEnabled => $composableBuilder(
    column: $table.isPpnEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ppnPercent => $composableBuilder(
    column: $table.ppnPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SupplierTableTableOrderingComposer get supplierId {
    final $$SupplierTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.supplierTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierTableTableOrderingComposer(
            $db: $db,
            $table: $db.supplierTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PendingPembelianTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PendingPembelianTableTable> {
  $$PendingPembelianTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<String> get diskonTipe => $composableBuilder(
    column: $table.diskonTipe,
    builder: (column) => column,
  );

  GeneratedColumn<double> get diskonPersen => $composableBuilder(
    column: $table.diskonPersen,
    builder: (column) => column,
  );

  GeneratedColumn<double> get diskonNominal => $composableBuilder(
    column: $table.diskonNominal,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPpnEnabled => $composableBuilder(
    column: $table.isPpnEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<double> get ppnPercent => $composableBuilder(
    column: $table.ppnPercent,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$SupplierTableTableAnnotationComposer get supplierId {
    final $$SupplierTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.supplierTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierTableTableAnnotationComposer(
            $db: $db,
            $table: $db.supplierTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> pendingPembelianItemTableRefs<T extends Object>(
    Expression<T> Function($$PendingPembelianItemTableTableAnnotationComposer a)
    f,
  ) {
    final $$PendingPembelianItemTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.pendingPembelianItemTable,
          getReferencedColumn: (t) => t.pendingId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PendingPembelianItemTableTableAnnotationComposer(
                $db: $db,
                $table: $db.pendingPembelianItemTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PendingPembelianTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PendingPembelianTableTable,
          PendingPembelianTableData,
          $$PendingPembelianTableTableFilterComposer,
          $$PendingPembelianTableTableOrderingComposer,
          $$PendingPembelianTableTableAnnotationComposer,
          $$PendingPembelianTableTableCreateCompanionBuilder,
          $$PendingPembelianTableTableUpdateCompanionBuilder,
          (PendingPembelianTableData, $$PendingPembelianTableTableReferences),
          PendingPembelianTableData,
          PrefetchHooks Function({
            bool supplierId,
            bool pendingPembelianItemTableRefs,
          })
        > {
  $$PendingPembelianTableTableTableManager(
    _$AppDatabase db,
    $PendingPembelianTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingPembelianTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PendingPembelianTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PendingPembelianTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> supplierId = const Value.absent(),
                Value<double> total = const Value.absent(),
                Value<String?> diskonTipe = const Value.absent(),
                Value<double?> diskonPersen = const Value.absent(),
                Value<double?> diskonNominal = const Value.absent(),
                Value<bool> isPpnEnabled = const Value.absent(),
                Value<double> ppnPercent = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => PendingPembelianTableCompanion(
                id: id,
                supplierId: supplierId,
                total: total,
                diskonTipe: diskonTipe,
                diskonPersen: diskonPersen,
                diskonNominal: diskonNominal,
                isPpnEnabled: isPpnEnabled,
                ppnPercent: ppnPercent,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int supplierId,
                required double total,
                Value<String?> diskonTipe = const Value.absent(),
                Value<double?> diskonPersen = const Value.absent(),
                Value<double?> diskonNominal = const Value.absent(),
                Value<bool> isPpnEnabled = const Value.absent(),
                Value<double> ppnPercent = const Value.absent(),
                required DateTime createdAt,
              }) => PendingPembelianTableCompanion.insert(
                id: id,
                supplierId: supplierId,
                total: total,
                diskonTipe: diskonTipe,
                diskonPersen: diskonPersen,
                diskonNominal: diskonNominal,
                isPpnEnabled: isPpnEnabled,
                ppnPercent: ppnPercent,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PendingPembelianTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({supplierId = false, pendingPembelianItemTableRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (pendingPembelianItemTableRefs)
                      db.pendingPembelianItemTable,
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
                        if (supplierId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.supplierId,
                                    referencedTable:
                                        $$PendingPembelianTableTableReferences
                                            ._supplierIdTable(db),
                                    referencedColumn:
                                        $$PendingPembelianTableTableReferences
                                            ._supplierIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (pendingPembelianItemTableRefs)
                        await $_getPrefetchedData<
                          PendingPembelianTableData,
                          $PendingPembelianTableTable,
                          PendingPembelianItemTableData
                        >(
                          currentTable: table,
                          referencedTable:
                              $$PendingPembelianTableTableReferences
                                  ._pendingPembelianItemTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PendingPembelianTableTableReferences(
                                db,
                                table,
                                p0,
                              ).pendingPembelianItemTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.pendingId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PendingPembelianTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PendingPembelianTableTable,
      PendingPembelianTableData,
      $$PendingPembelianTableTableFilterComposer,
      $$PendingPembelianTableTableOrderingComposer,
      $$PendingPembelianTableTableAnnotationComposer,
      $$PendingPembelianTableTableCreateCompanionBuilder,
      $$PendingPembelianTableTableUpdateCompanionBuilder,
      (PendingPembelianTableData, $$PendingPembelianTableTableReferences),
      PendingPembelianTableData,
      PrefetchHooks Function({
        bool supplierId,
        bool pendingPembelianItemTableRefs,
      })
    >;
typedef $$PendingPembelianItemTableTableCreateCompanionBuilder =
    PendingPembelianItemTableCompanion Function({
      Value<int> id,
      required int pendingId,
      required int produkId,
      required int qty,
      required double hargaSatuan,
      required double subtotal,
      Value<int?> satuanId,
      Value<double> konversi,
    });
typedef $$PendingPembelianItemTableTableUpdateCompanionBuilder =
    PendingPembelianItemTableCompanion Function({
      Value<int> id,
      Value<int> pendingId,
      Value<int> produkId,
      Value<int> qty,
      Value<double> hargaSatuan,
      Value<double> subtotal,
      Value<int?> satuanId,
      Value<double> konversi,
    });

final class $$PendingPembelianItemTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PendingPembelianItemTableTable,
          PendingPembelianItemTableData
        > {
  $$PendingPembelianItemTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PendingPembelianTableTable _pendingIdTable(_$AppDatabase db) =>
      db.pendingPembelianTable.createAlias(
        $_aliasNameGenerator(
          db.pendingPembelianItemTable.pendingId,
          db.pendingPembelianTable.id,
        ),
      );

  $$PendingPembelianTableTableProcessedTableManager get pendingId {
    final $_column = $_itemColumn<int>('pending_id')!;

    final manager = $$PendingPembelianTableTableTableManager(
      $_db,
      $_db.pendingPembelianTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pendingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProdukTableTable _produkIdTable(_$AppDatabase db) =>
      db.produkTable.createAlias(
        $_aliasNameGenerator(
          db.pendingPembelianItemTable.produkId,
          db.produkTable.id,
        ),
      );

  $$ProdukTableTableProcessedTableManager get produkId {
    final $_column = $_itemColumn<int>('produk_id')!;

    final manager = $$ProdukTableTableTableManager(
      $_db,
      $_db.produkTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_produkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SatuanProdukTableTable _satuanIdTable(_$AppDatabase db) =>
      db.satuanProdukTable.createAlias(
        $_aliasNameGenerator(
          db.pendingPembelianItemTable.satuanId,
          db.satuanProdukTable.id,
        ),
      );

  $$SatuanProdukTableTableProcessedTableManager? get satuanId {
    final $_column = $_itemColumn<int>('satuan_id');
    if ($_column == null) return null;
    final manager = $$SatuanProdukTableTableTableManager(
      $_db,
      $_db.satuanProdukTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_satuanIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PendingPembelianItemTableTableFilterComposer
    extends Composer<_$AppDatabase, $PendingPembelianItemTableTable> {
  $$PendingPembelianItemTableTableFilterComposer({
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

  ColumnFilters<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hargaSatuan => $composableBuilder(
    column: $table.hargaSatuan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get konversi => $composableBuilder(
    column: $table.konversi,
    builder: (column) => ColumnFilters(column),
  );

  $$PendingPembelianTableTableFilterComposer get pendingId {
    final $$PendingPembelianTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.pendingId,
          referencedTable: $db.pendingPembelianTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PendingPembelianTableTableFilterComposer(
                $db: $db,
                $table: $db.pendingPembelianTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$ProdukTableTableFilterComposer get produkId {
    final $$ProdukTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produkTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdukTableTableFilterComposer(
            $db: $db,
            $table: $db.produkTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SatuanProdukTableTableFilterComposer get satuanId {
    final $$SatuanProdukTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.satuanId,
      referencedTable: $db.satuanProdukTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SatuanProdukTableTableFilterComposer(
            $db: $db,
            $table: $db.satuanProdukTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PendingPembelianItemTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PendingPembelianItemTableTable> {
  $$PendingPembelianItemTableTableOrderingComposer({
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

  ColumnOrderings<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hargaSatuan => $composableBuilder(
    column: $table.hargaSatuan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get konversi => $composableBuilder(
    column: $table.konversi,
    builder: (column) => ColumnOrderings(column),
  );

  $$PendingPembelianTableTableOrderingComposer get pendingId {
    final $$PendingPembelianTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.pendingId,
          referencedTable: $db.pendingPembelianTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PendingPembelianTableTableOrderingComposer(
                $db: $db,
                $table: $db.pendingPembelianTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$ProdukTableTableOrderingComposer get produkId {
    final $$ProdukTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produkTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdukTableTableOrderingComposer(
            $db: $db,
            $table: $db.produkTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SatuanProdukTableTableOrderingComposer get satuanId {
    final $$SatuanProdukTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.satuanId,
      referencedTable: $db.satuanProdukTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SatuanProdukTableTableOrderingComposer(
            $db: $db,
            $table: $db.satuanProdukTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PendingPembelianItemTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PendingPembelianItemTableTable> {
  $$PendingPembelianItemTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<double> get hargaSatuan => $composableBuilder(
    column: $table.hargaSatuan,
    builder: (column) => column,
  );

  GeneratedColumn<double> get subtotal =>
      $composableBuilder(column: $table.subtotal, builder: (column) => column);

  GeneratedColumn<double> get konversi =>
      $composableBuilder(column: $table.konversi, builder: (column) => column);

  $$PendingPembelianTableTableAnnotationComposer get pendingId {
    final $$PendingPembelianTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.pendingId,
          referencedTable: $db.pendingPembelianTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PendingPembelianTableTableAnnotationComposer(
                $db: $db,
                $table: $db.pendingPembelianTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$ProdukTableTableAnnotationComposer get produkId {
    final $$ProdukTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produkTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProdukTableTableAnnotationComposer(
            $db: $db,
            $table: $db.produkTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SatuanProdukTableTableAnnotationComposer get satuanId {
    final $$SatuanProdukTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.satuanId,
          referencedTable: $db.satuanProdukTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SatuanProdukTableTableAnnotationComposer(
                $db: $db,
                $table: $db.satuanProdukTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PendingPembelianItemTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PendingPembelianItemTableTable,
          PendingPembelianItemTableData,
          $$PendingPembelianItemTableTableFilterComposer,
          $$PendingPembelianItemTableTableOrderingComposer,
          $$PendingPembelianItemTableTableAnnotationComposer,
          $$PendingPembelianItemTableTableCreateCompanionBuilder,
          $$PendingPembelianItemTableTableUpdateCompanionBuilder,
          (
            PendingPembelianItemTableData,
            $$PendingPembelianItemTableTableReferences,
          ),
          PendingPembelianItemTableData,
          PrefetchHooks Function({bool pendingId, bool produkId, bool satuanId})
        > {
  $$PendingPembelianItemTableTableTableManager(
    _$AppDatabase db,
    $PendingPembelianItemTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingPembelianItemTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PendingPembelianItemTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PendingPembelianItemTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> pendingId = const Value.absent(),
                Value<int> produkId = const Value.absent(),
                Value<int> qty = const Value.absent(),
                Value<double> hargaSatuan = const Value.absent(),
                Value<double> subtotal = const Value.absent(),
                Value<int?> satuanId = const Value.absent(),
                Value<double> konversi = const Value.absent(),
              }) => PendingPembelianItemTableCompanion(
                id: id,
                pendingId: pendingId,
                produkId: produkId,
                qty: qty,
                hargaSatuan: hargaSatuan,
                subtotal: subtotal,
                satuanId: satuanId,
                konversi: konversi,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int pendingId,
                required int produkId,
                required int qty,
                required double hargaSatuan,
                required double subtotal,
                Value<int?> satuanId = const Value.absent(),
                Value<double> konversi = const Value.absent(),
              }) => PendingPembelianItemTableCompanion.insert(
                id: id,
                pendingId: pendingId,
                produkId: produkId,
                qty: qty,
                hargaSatuan: hargaSatuan,
                subtotal: subtotal,
                satuanId: satuanId,
                konversi: konversi,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PendingPembelianItemTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pendingId = false, produkId = false, satuanId = false}) {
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
                    if (pendingId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.pendingId,
                                referencedTable:
                                    $$PendingPembelianItemTableTableReferences
                                        ._pendingIdTable(db),
                                referencedColumn:
                                    $$PendingPembelianItemTableTableReferences
                                        ._pendingIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (produkId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.produkId,
                                referencedTable:
                                    $$PendingPembelianItemTableTableReferences
                                        ._produkIdTable(db),
                                referencedColumn:
                                    $$PendingPembelianItemTableTableReferences
                                        ._produkIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (satuanId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.satuanId,
                                referencedTable:
                                    $$PendingPembelianItemTableTableReferences
                                        ._satuanIdTable(db),
                                referencedColumn:
                                    $$PendingPembelianItemTableTableReferences
                                        ._satuanIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$PendingPembelianItemTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PendingPembelianItemTableTable,
      PendingPembelianItemTableData,
      $$PendingPembelianItemTableTableFilterComposer,
      $$PendingPembelianItemTableTableOrderingComposer,
      $$PendingPembelianItemTableTableAnnotationComposer,
      $$PendingPembelianItemTableTableCreateCompanionBuilder,
      $$PendingPembelianItemTableTableUpdateCompanionBuilder,
      (
        PendingPembelianItemTableData,
        $$PendingPembelianItemTableTableReferences,
      ),
      PendingPembelianItemTableData,
      PrefetchHooks Function({bool pendingId, bool produkId, bool satuanId})
    >;
typedef $$HutangPiutangTableTableCreateCompanionBuilder =
    HutangPiutangTableCompanion Function({
      Value<int> id,
      Value<int?> transaksiId,
      Value<int?> supplierId,
      Value<int?> pelangganId,
      required double jumlah,
      required String status,
      Value<DateTime?> jatuhTempo,
      required DateTime createdAt,
    });
typedef $$HutangPiutangTableTableUpdateCompanionBuilder =
    HutangPiutangTableCompanion Function({
      Value<int> id,
      Value<int?> transaksiId,
      Value<int?> supplierId,
      Value<int?> pelangganId,
      Value<double> jumlah,
      Value<String> status,
      Value<DateTime?> jatuhTempo,
      Value<DateTime> createdAt,
    });

final class $$HutangPiutangTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $HutangPiutangTableTable,
          HutangPiutangTableData
        > {
  $$HutangPiutangTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SupplierTableTable _supplierIdTable(_$AppDatabase db) =>
      db.supplierTable.createAlias(
        $_aliasNameGenerator(
          db.hutangPiutangTable.supplierId,
          db.supplierTable.id,
        ),
      );

  $$SupplierTableTableProcessedTableManager? get supplierId {
    final $_column = $_itemColumn<int>('supplier_id');
    if ($_column == null) return null;
    final manager = $$SupplierTableTableTableManager(
      $_db,
      $_db.supplierTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PelangganTableTable _pelangganIdTable(_$AppDatabase db) =>
      db.pelangganTable.createAlias(
        $_aliasNameGenerator(
          db.hutangPiutangTable.pelangganId,
          db.pelangganTable.id,
        ),
      );

  $$PelangganTableTableProcessedTableManager? get pelangganId {
    final $_column = $_itemColumn<int>('pelanggan_id');
    if ($_column == null) return null;
    final manager = $$PelangganTableTableTableManager(
      $_db,
      $_db.pelangganTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pelangganIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HutangPiutangTableTableFilterComposer
    extends Composer<_$AppDatabase, $HutangPiutangTableTable> {
  $$HutangPiutangTableTableFilterComposer({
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

  ColumnFilters<int> get transaksiId => $composableBuilder(
    column: $table.transaksiId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get jumlah => $composableBuilder(
    column: $table.jumlah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get jatuhTempo => $composableBuilder(
    column: $table.jatuhTempo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SupplierTableTableFilterComposer get supplierId {
    final $$SupplierTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.supplierTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierTableTableFilterComposer(
            $db: $db,
            $table: $db.supplierTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PelangganTableTableFilterComposer get pelangganId {
    final $$PelangganTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pelangganId,
      referencedTable: $db.pelangganTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PelangganTableTableFilterComposer(
            $db: $db,
            $table: $db.pelangganTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HutangPiutangTableTableOrderingComposer
    extends Composer<_$AppDatabase, $HutangPiutangTableTable> {
  $$HutangPiutangTableTableOrderingComposer({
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

  ColumnOrderings<int> get transaksiId => $composableBuilder(
    column: $table.transaksiId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get jumlah => $composableBuilder(
    column: $table.jumlah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get jatuhTempo => $composableBuilder(
    column: $table.jatuhTempo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SupplierTableTableOrderingComposer get supplierId {
    final $$SupplierTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.supplierTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierTableTableOrderingComposer(
            $db: $db,
            $table: $db.supplierTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PelangganTableTableOrderingComposer get pelangganId {
    final $$PelangganTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pelangganId,
      referencedTable: $db.pelangganTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PelangganTableTableOrderingComposer(
            $db: $db,
            $table: $db.pelangganTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HutangPiutangTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $HutangPiutangTableTable> {
  $$HutangPiutangTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get transaksiId => $composableBuilder(
    column: $table.transaksiId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get jumlah =>
      $composableBuilder(column: $table.jumlah, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get jatuhTempo => $composableBuilder(
    column: $table.jatuhTempo,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$SupplierTableTableAnnotationComposer get supplierId {
    final $$SupplierTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.supplierTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierTableTableAnnotationComposer(
            $db: $db,
            $table: $db.supplierTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PelangganTableTableAnnotationComposer get pelangganId {
    final $$PelangganTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pelangganId,
      referencedTable: $db.pelangganTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PelangganTableTableAnnotationComposer(
            $db: $db,
            $table: $db.pelangganTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HutangPiutangTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HutangPiutangTableTable,
          HutangPiutangTableData,
          $$HutangPiutangTableTableFilterComposer,
          $$HutangPiutangTableTableOrderingComposer,
          $$HutangPiutangTableTableAnnotationComposer,
          $$HutangPiutangTableTableCreateCompanionBuilder,
          $$HutangPiutangTableTableUpdateCompanionBuilder,
          (HutangPiutangTableData, $$HutangPiutangTableTableReferences),
          HutangPiutangTableData,
          PrefetchHooks Function({bool supplierId, bool pelangganId})
        > {
  $$HutangPiutangTableTableTableManager(
    _$AppDatabase db,
    $HutangPiutangTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HutangPiutangTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HutangPiutangTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HutangPiutangTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> transaksiId = const Value.absent(),
                Value<int?> supplierId = const Value.absent(),
                Value<int?> pelangganId = const Value.absent(),
                Value<double> jumlah = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> jatuhTempo = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => HutangPiutangTableCompanion(
                id: id,
                transaksiId: transaksiId,
                supplierId: supplierId,
                pelangganId: pelangganId,
                jumlah: jumlah,
                status: status,
                jatuhTempo: jatuhTempo,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> transaksiId = const Value.absent(),
                Value<int?> supplierId = const Value.absent(),
                Value<int?> pelangganId = const Value.absent(),
                required double jumlah,
                required String status,
                Value<DateTime?> jatuhTempo = const Value.absent(),
                required DateTime createdAt,
              }) => HutangPiutangTableCompanion.insert(
                id: id,
                transaksiId: transaksiId,
                supplierId: supplierId,
                pelangganId: pelangganId,
                jumlah: jumlah,
                status: status,
                jatuhTempo: jatuhTempo,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HutangPiutangTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({supplierId = false, pelangganId = false}) {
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
                    if (supplierId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.supplierId,
                                referencedTable:
                                    $$HutangPiutangTableTableReferences
                                        ._supplierIdTable(db),
                                referencedColumn:
                                    $$HutangPiutangTableTableReferences
                                        ._supplierIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (pelangganId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.pelangganId,
                                referencedTable:
                                    $$HutangPiutangTableTableReferences
                                        ._pelangganIdTable(db),
                                referencedColumn:
                                    $$HutangPiutangTableTableReferences
                                        ._pelangganIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$HutangPiutangTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HutangPiutangTableTable,
      HutangPiutangTableData,
      $$HutangPiutangTableTableFilterComposer,
      $$HutangPiutangTableTableOrderingComposer,
      $$HutangPiutangTableTableAnnotationComposer,
      $$HutangPiutangTableTableCreateCompanionBuilder,
      $$HutangPiutangTableTableUpdateCompanionBuilder,
      (HutangPiutangTableData, $$HutangPiutangTableTableReferences),
      HutangPiutangTableData,
      PrefetchHooks Function({bool supplierId, bool pelangganId})
    >;
typedef $$NotifikasiTableTableCreateCompanionBuilder =
    NotifikasiTableCompanion Function({
      Value<int> id,
      required String judul,
      required String pesan,
      Value<bool> dibaca,
      required DateTime createdAt,
    });
typedef $$NotifikasiTableTableUpdateCompanionBuilder =
    NotifikasiTableCompanion Function({
      Value<int> id,
      Value<String> judul,
      Value<String> pesan,
      Value<bool> dibaca,
      Value<DateTime> createdAt,
    });

class $$NotifikasiTableTableFilterComposer
    extends Composer<_$AppDatabase, $NotifikasiTableTable> {
  $$NotifikasiTableTableFilterComposer({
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

  ColumnFilters<String> get judul => $composableBuilder(
    column: $table.judul,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pesan => $composableBuilder(
    column: $table.pesan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dibaca => $composableBuilder(
    column: $table.dibaca,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NotifikasiTableTableOrderingComposer
    extends Composer<_$AppDatabase, $NotifikasiTableTable> {
  $$NotifikasiTableTableOrderingComposer({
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

  ColumnOrderings<String> get judul => $composableBuilder(
    column: $table.judul,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pesan => $composableBuilder(
    column: $table.pesan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dibaca => $composableBuilder(
    column: $table.dibaca,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NotifikasiTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $NotifikasiTableTable> {
  $$NotifikasiTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get judul =>
      $composableBuilder(column: $table.judul, builder: (column) => column);

  GeneratedColumn<String> get pesan =>
      $composableBuilder(column: $table.pesan, builder: (column) => column);

  GeneratedColumn<bool> get dibaca =>
      $composableBuilder(column: $table.dibaca, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$NotifikasiTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NotifikasiTableTable,
          NotifikasiTableData,
          $$NotifikasiTableTableFilterComposer,
          $$NotifikasiTableTableOrderingComposer,
          $$NotifikasiTableTableAnnotationComposer,
          $$NotifikasiTableTableCreateCompanionBuilder,
          $$NotifikasiTableTableUpdateCompanionBuilder,
          (
            NotifikasiTableData,
            BaseReferences<
              _$AppDatabase,
              $NotifikasiTableTable,
              NotifikasiTableData
            >,
          ),
          NotifikasiTableData,
          PrefetchHooks Function()
        > {
  $$NotifikasiTableTableTableManager(
    _$AppDatabase db,
    $NotifikasiTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotifikasiTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NotifikasiTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NotifikasiTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> judul = const Value.absent(),
                Value<String> pesan = const Value.absent(),
                Value<bool> dibaca = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => NotifikasiTableCompanion(
                id: id,
                judul: judul,
                pesan: pesan,
                dibaca: dibaca,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String judul,
                required String pesan,
                Value<bool> dibaca = const Value.absent(),
                required DateTime createdAt,
              }) => NotifikasiTableCompanion.insert(
                id: id,
                judul: judul,
                pesan: pesan,
                dibaca: dibaca,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NotifikasiTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NotifikasiTableTable,
      NotifikasiTableData,
      $$NotifikasiTableTableFilterComposer,
      $$NotifikasiTableTableOrderingComposer,
      $$NotifikasiTableTableAnnotationComposer,
      $$NotifikasiTableTableCreateCompanionBuilder,
      $$NotifikasiTableTableUpdateCompanionBuilder,
      (
        NotifikasiTableData,
        BaseReferences<
          _$AppDatabase,
          $NotifikasiTableTable,
          NotifikasiTableData
        >,
      ),
      NotifikasiTableData,
      PrefetchHooks Function()
    >;
typedef $$SyncRecordTableTableCreateCompanionBuilder =
    SyncRecordTableCompanion Function({
      Value<int> id,
      required String namaTable,
      required int localId,
      required String uuid,
      required int tokoId,
      required DateTime lastSyncedAt,
    });
typedef $$SyncRecordTableTableUpdateCompanionBuilder =
    SyncRecordTableCompanion Function({
      Value<int> id,
      Value<String> namaTable,
      Value<int> localId,
      Value<String> uuid,
      Value<int> tokoId,
      Value<DateTime> lastSyncedAt,
    });

class $$SyncRecordTableTableFilterComposer
    extends Composer<_$AppDatabase, $SyncRecordTableTable> {
  $$SyncRecordTableTableFilterComposer({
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

  ColumnFilters<String> get namaTable => $composableBuilder(
    column: $table.namaTable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get localId => $composableBuilder(
    column: $table.localId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tokoId => $composableBuilder(
    column: $table.tokoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncRecordTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncRecordTableTable> {
  $$SyncRecordTableTableOrderingComposer({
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

  ColumnOrderings<String> get namaTable => $composableBuilder(
    column: $table.namaTable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get localId => $composableBuilder(
    column: $table.localId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tokoId => $composableBuilder(
    column: $table.tokoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncRecordTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncRecordTableTable> {
  $$SyncRecordTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get namaTable =>
      $composableBuilder(column: $table.namaTable, builder: (column) => column);

  GeneratedColumn<int> get localId =>
      $composableBuilder(column: $table.localId, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<int> get tokoId =>
      $composableBuilder(column: $table.tokoId, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => column,
  );
}

class $$SyncRecordTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncRecordTableTable,
          SyncRecordTableData,
          $$SyncRecordTableTableFilterComposer,
          $$SyncRecordTableTableOrderingComposer,
          $$SyncRecordTableTableAnnotationComposer,
          $$SyncRecordTableTableCreateCompanionBuilder,
          $$SyncRecordTableTableUpdateCompanionBuilder,
          (
            SyncRecordTableData,
            BaseReferences<
              _$AppDatabase,
              $SyncRecordTableTable,
              SyncRecordTableData
            >,
          ),
          SyncRecordTableData,
          PrefetchHooks Function()
        > {
  $$SyncRecordTableTableTableManager(
    _$AppDatabase db,
    $SyncRecordTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncRecordTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncRecordTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncRecordTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> namaTable = const Value.absent(),
                Value<int> localId = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<int> tokoId = const Value.absent(),
                Value<DateTime> lastSyncedAt = const Value.absent(),
              }) => SyncRecordTableCompanion(
                id: id,
                namaTable: namaTable,
                localId: localId,
                uuid: uuid,
                tokoId: tokoId,
                lastSyncedAt: lastSyncedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String namaTable,
                required int localId,
                required String uuid,
                required int tokoId,
                required DateTime lastSyncedAt,
              }) => SyncRecordTableCompanion.insert(
                id: id,
                namaTable: namaTable,
                localId: localId,
                uuid: uuid,
                tokoId: tokoId,
                lastSyncedAt: lastSyncedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncRecordTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncRecordTableTable,
      SyncRecordTableData,
      $$SyncRecordTableTableFilterComposer,
      $$SyncRecordTableTableOrderingComposer,
      $$SyncRecordTableTableAnnotationComposer,
      $$SyncRecordTableTableCreateCompanionBuilder,
      $$SyncRecordTableTableUpdateCompanionBuilder,
      (
        SyncRecordTableData,
        BaseReferences<
          _$AppDatabase,
          $SyncRecordTableTable,
          SyncRecordTableData
        >,
      ),
      SyncRecordTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UserTableTableTableManager get userTable =>
      $$UserTableTableTableManager(_db, _db.userTable);
  $$TokoTableTableTableManager get tokoTable =>
      $$TokoTableTableTableManager(_db, _db.tokoTable);
  $$KategoriTableTableTableManager get kategoriTable =>
      $$KategoriTableTableTableManager(_db, _db.kategoriTable);
  $$ProdukTableTableTableManager get produkTable =>
      $$ProdukTableTableTableManager(_db, _db.produkTable);
  $$SatuanProdukTableTableTableManager get satuanProdukTable =>
      $$SatuanProdukTableTableTableManager(_db, _db.satuanProdukTable);
  $$SupplierTableTableTableManager get supplierTable =>
      $$SupplierTableTableTableManager(_db, _db.supplierTable);
  $$SupplierProdukTableTableTableManager get supplierProdukTable =>
      $$SupplierProdukTableTableTableManager(_db, _db.supplierProdukTable);
  $$PelangganTableTableTableManager get pelangganTable =>
      $$PelangganTableTableTableManager(_db, _db.pelangganTable);
  $$TransaksiTableTableTableManager get transaksiTable =>
      $$TransaksiTableTableTableManager(_db, _db.transaksiTable);
  $$TransaksiItemTableTableTableManager get transaksiItemTable =>
      $$TransaksiItemTableTableTableManager(_db, _db.transaksiItemTable);
  $$PembelianTableTableTableManager get pembelianTable =>
      $$PembelianTableTableTableManager(_db, _db.pembelianTable);
  $$ItemPembelianTableTableTableManager get itemPembelianTable =>
      $$ItemPembelianTableTableTableManager(_db, _db.itemPembelianTable);
  $$PendingPembelianTableTableTableManager get pendingPembelianTable =>
      $$PendingPembelianTableTableTableManager(_db, _db.pendingPembelianTable);
  $$PendingPembelianItemTableTableTableManager get pendingPembelianItemTable =>
      $$PendingPembelianItemTableTableTableManager(
        _db,
        _db.pendingPembelianItemTable,
      );
  $$HutangPiutangTableTableTableManager get hutangPiutangTable =>
      $$HutangPiutangTableTableTableManager(_db, _db.hutangPiutangTable);
  $$NotifikasiTableTableTableManager get notifikasiTable =>
      $$NotifikasiTableTableTableManager(_db, _db.notifikasiTable);
  $$SyncRecordTableTableTableManager get syncRecordTable =>
      $$SyncRecordTableTableTableManager(_db, _db.syncRecordTable);
}
