// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $TripsTable extends Trips with TableInfo<$TripsTable, Trip> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TripsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clientUuidMeta = const VerificationMeta(
    'clientUuid',
  );
  @override
  late final GeneratedColumn<String> clientUuid = GeneratedColumn<String>(
    'client_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMillisMeta = const VerificationMeta(
    'startDateMillis',
  );
  @override
  late final GeneratedColumn<int> startDateMillis = GeneratedColumn<int>(
    'start_date_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMillisMeta = const VerificationMeta(
    'endDateMillis',
  );
  @override
  late final GeneratedColumn<int> endDateMillis = GeneratedColumn<int>(
    'end_date_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('CNY'),
  );
  static const VerificationMeta _totalBudgetMinorMeta = const VerificationMeta(
    'totalBudgetMinor',
  );
  @override
  late final GeneratedColumn<int> totalBudgetMinor = GeneratedColumn<int>(
    'total_budget_minor',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _planOutboundTravelModeMeta =
      const VerificationMeta('planOutboundTravelMode');
  @override
  late final GeneratedColumn<String> planOutboundTravelMode =
      GeneratedColumn<String>(
        'plan_outbound_travel_mode',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _planReturnTravelModeMeta =
      const VerificationMeta('planReturnTravelMode');
  @override
  late final GeneratedColumn<String> planReturnTravelMode =
      GeneratedColumn<String>(
        'plan_return_travel_mode',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _planOutboundAtMillisMeta =
      const VerificationMeta('planOutboundAtMillis');
  @override
  late final GeneratedColumn<int> planOutboundAtMillis = GeneratedColumn<int>(
    'plan_outbound_at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _planReturnAtMillisMeta =
      const VerificationMeta('planReturnAtMillis');
  @override
  late final GeneratedColumn<int> planReturnAtMillis = GeneratedColumn<int>(
    'plan_return_at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMillisMeta = const VerificationMeta(
    'updatedAtMillis',
  );
  @override
  late final GeneratedColumn<int> updatedAtMillis = GeneratedColumn<int>(
    'updated_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _deletedAtMillisMeta = const VerificationMeta(
    'deletedAtMillis',
  );
  @override
  late final GeneratedColumn<int> deletedAtMillis = GeneratedColumn<int>(
    'deleted_at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tripSourceMeta = const VerificationMeta(
    'tripSource',
  );
  @override
  late final GeneratedColumn<int> tripSource = GeneratedColumn<int>(
    'trip_source',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncId,
    clientUuid,
    name,
    startDateMillis,
    endDateMillis,
    currency,
    totalBudgetMinor,
    planOutboundTravelMode,
    planReturnTravelMode,
    planOutboundAtMillis,
    planReturnAtMillis,
    updatedAtMillis,
    deletedAtMillis,
    tripSource,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trips';
  @override
  VerificationContext validateIntegrity(
    Insertable<Trip> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    }
    if (data.containsKey('client_uuid')) {
      context.handle(
        _clientUuidMeta,
        clientUuid.isAcceptableOrUnknown(data['client_uuid']!, _clientUuidMeta),
      );
    } else if (isInserting) {
      context.missing(_clientUuidMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('start_date_millis')) {
      context.handle(
        _startDateMillisMeta,
        startDateMillis.isAcceptableOrUnknown(
          data['start_date_millis']!,
          _startDateMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startDateMillisMeta);
    }
    if (data.containsKey('end_date_millis')) {
      context.handle(
        _endDateMillisMeta,
        endDateMillis.isAcceptableOrUnknown(
          data['end_date_millis']!,
          _endDateMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_endDateMillisMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    }
    if (data.containsKey('total_budget_minor')) {
      context.handle(
        _totalBudgetMinorMeta,
        totalBudgetMinor.isAcceptableOrUnknown(
          data['total_budget_minor']!,
          _totalBudgetMinorMeta,
        ),
      );
    }
    if (data.containsKey('plan_outbound_travel_mode')) {
      context.handle(
        _planOutboundTravelModeMeta,
        planOutboundTravelMode.isAcceptableOrUnknown(
          data['plan_outbound_travel_mode']!,
          _planOutboundTravelModeMeta,
        ),
      );
    }
    if (data.containsKey('plan_return_travel_mode')) {
      context.handle(
        _planReturnTravelModeMeta,
        planReturnTravelMode.isAcceptableOrUnknown(
          data['plan_return_travel_mode']!,
          _planReturnTravelModeMeta,
        ),
      );
    }
    if (data.containsKey('plan_outbound_at_millis')) {
      context.handle(
        _planOutboundAtMillisMeta,
        planOutboundAtMillis.isAcceptableOrUnknown(
          data['plan_outbound_at_millis']!,
          _planOutboundAtMillisMeta,
        ),
      );
    }
    if (data.containsKey('plan_return_at_millis')) {
      context.handle(
        _planReturnAtMillisMeta,
        planReturnAtMillis.isAcceptableOrUnknown(
          data['plan_return_at_millis']!,
          _planReturnAtMillisMeta,
        ),
      );
    }
    if (data.containsKey('updated_at_millis')) {
      context.handle(
        _updatedAtMillisMeta,
        updatedAtMillis.isAcceptableOrUnknown(
          data['updated_at_millis']!,
          _updatedAtMillisMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at_millis')) {
      context.handle(
        _deletedAtMillisMeta,
        deletedAtMillis.isAcceptableOrUnknown(
          data['deleted_at_millis']!,
          _deletedAtMillisMeta,
        ),
      );
    }
    if (data.containsKey('trip_source')) {
      context.handle(
        _tripSourceMeta,
        tripSource.isAcceptableOrUnknown(data['trip_source']!, _tripSourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Trip map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Trip(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      ),
      clientUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_uuid'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      startDateMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_date_millis'],
      )!,
      endDateMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_date_millis'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      totalBudgetMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_budget_minor'],
      ),
      planOutboundTravelMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_outbound_travel_mode'],
      ),
      planReturnTravelMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_return_travel_mode'],
      ),
      planOutboundAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plan_outbound_at_millis'],
      ),
      planReturnAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plan_return_at_millis'],
      ),
      updatedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_millis'],
      )!,
      deletedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at_millis'],
      ),
      tripSource: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}trip_source'],
      )!,
    );
  }

  @override
  $TripsTable createAlias(String alias) {
    return $TripsTable(attachedDatabase, alias);
  }
}

class Trip extends DataClass implements Insertable<Trip> {
  final int id;
  final String? syncId;
  final String clientUuid;
  final String name;
  final int startDateMillis;
  final int endDateMillis;
  final String currency;
  final int? totalBudgetMinor;

  /// Whole-trip plan: transport for outbound leg (see plan_travel_modes keys).
  final String? planOutboundTravelMode;

  /// Whole-trip plan: transport for return leg.
  final String? planReturnTravelMode;

  /// Whole-trip plan: outbound date-time (epoch millis).
  final int? planOutboundAtMillis;

  /// Whole-trip plan: return date-time (epoch millis).
  final int? planReturnAtMillis;
  final int updatedAtMillis;
  final int? deletedAtMillis;

  /// 0 = created here; 1 = imported JSON; 2 = joined via invite (协作). All may sync when signed in.
  final int tripSource;
  const Trip({
    required this.id,
    this.syncId,
    required this.clientUuid,
    required this.name,
    required this.startDateMillis,
    required this.endDateMillis,
    required this.currency,
    this.totalBudgetMinor,
    this.planOutboundTravelMode,
    this.planReturnTravelMode,
    this.planOutboundAtMillis,
    this.planReturnAtMillis,
    required this.updatedAtMillis,
    this.deletedAtMillis,
    required this.tripSource,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || syncId != null) {
      map['sync_id'] = Variable<String>(syncId);
    }
    map['client_uuid'] = Variable<String>(clientUuid);
    map['name'] = Variable<String>(name);
    map['start_date_millis'] = Variable<int>(startDateMillis);
    map['end_date_millis'] = Variable<int>(endDateMillis);
    map['currency'] = Variable<String>(currency);
    if (!nullToAbsent || totalBudgetMinor != null) {
      map['total_budget_minor'] = Variable<int>(totalBudgetMinor);
    }
    if (!nullToAbsent || planOutboundTravelMode != null) {
      map['plan_outbound_travel_mode'] = Variable<String>(
        planOutboundTravelMode,
      );
    }
    if (!nullToAbsent || planReturnTravelMode != null) {
      map['plan_return_travel_mode'] = Variable<String>(planReturnTravelMode);
    }
    if (!nullToAbsent || planOutboundAtMillis != null) {
      map['plan_outbound_at_millis'] = Variable<int>(planOutboundAtMillis);
    }
    if (!nullToAbsent || planReturnAtMillis != null) {
      map['plan_return_at_millis'] = Variable<int>(planReturnAtMillis);
    }
    map['updated_at_millis'] = Variable<int>(updatedAtMillis);
    if (!nullToAbsent || deletedAtMillis != null) {
      map['deleted_at_millis'] = Variable<int>(deletedAtMillis);
    }
    map['trip_source'] = Variable<int>(tripSource);
    return map;
  }

  TripsCompanion toCompanion(bool nullToAbsent) {
    return TripsCompanion(
      id: Value(id),
      syncId: syncId == null && nullToAbsent
          ? const Value.absent()
          : Value(syncId),
      clientUuid: Value(clientUuid),
      name: Value(name),
      startDateMillis: Value(startDateMillis),
      endDateMillis: Value(endDateMillis),
      currency: Value(currency),
      totalBudgetMinor: totalBudgetMinor == null && nullToAbsent
          ? const Value.absent()
          : Value(totalBudgetMinor),
      planOutboundTravelMode: planOutboundTravelMode == null && nullToAbsent
          ? const Value.absent()
          : Value(planOutboundTravelMode),
      planReturnTravelMode: planReturnTravelMode == null && nullToAbsent
          ? const Value.absent()
          : Value(planReturnTravelMode),
      planOutboundAtMillis: planOutboundAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(planOutboundAtMillis),
      planReturnAtMillis: planReturnAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(planReturnAtMillis),
      updatedAtMillis: Value(updatedAtMillis),
      deletedAtMillis: deletedAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAtMillis),
      tripSource: Value(tripSource),
    );
  }

  factory Trip.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Trip(
      id: serializer.fromJson<int>(json['id']),
      syncId: serializer.fromJson<String?>(json['syncId']),
      clientUuid: serializer.fromJson<String>(json['clientUuid']),
      name: serializer.fromJson<String>(json['name']),
      startDateMillis: serializer.fromJson<int>(json['startDateMillis']),
      endDateMillis: serializer.fromJson<int>(json['endDateMillis']),
      currency: serializer.fromJson<String>(json['currency']),
      totalBudgetMinor: serializer.fromJson<int?>(json['totalBudgetMinor']),
      planOutboundTravelMode: serializer.fromJson<String?>(
        json['planOutboundTravelMode'],
      ),
      planReturnTravelMode: serializer.fromJson<String?>(
        json['planReturnTravelMode'],
      ),
      planOutboundAtMillis: serializer.fromJson<int?>(
        json['planOutboundAtMillis'],
      ),
      planReturnAtMillis: serializer.fromJson<int?>(json['planReturnAtMillis']),
      updatedAtMillis: serializer.fromJson<int>(json['updatedAtMillis']),
      deletedAtMillis: serializer.fromJson<int?>(json['deletedAtMillis']),
      tripSource: serializer.fromJson<int>(json['tripSource']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'syncId': serializer.toJson<String?>(syncId),
      'clientUuid': serializer.toJson<String>(clientUuid),
      'name': serializer.toJson<String>(name),
      'startDateMillis': serializer.toJson<int>(startDateMillis),
      'endDateMillis': serializer.toJson<int>(endDateMillis),
      'currency': serializer.toJson<String>(currency),
      'totalBudgetMinor': serializer.toJson<int?>(totalBudgetMinor),
      'planOutboundTravelMode': serializer.toJson<String?>(
        planOutboundTravelMode,
      ),
      'planReturnTravelMode': serializer.toJson<String?>(planReturnTravelMode),
      'planOutboundAtMillis': serializer.toJson<int?>(planOutboundAtMillis),
      'planReturnAtMillis': serializer.toJson<int?>(planReturnAtMillis),
      'updatedAtMillis': serializer.toJson<int>(updatedAtMillis),
      'deletedAtMillis': serializer.toJson<int?>(deletedAtMillis),
      'tripSource': serializer.toJson<int>(tripSource),
    };
  }

  Trip copyWith({
    int? id,
    Value<String?> syncId = const Value.absent(),
    String? clientUuid,
    String? name,
    int? startDateMillis,
    int? endDateMillis,
    String? currency,
    Value<int?> totalBudgetMinor = const Value.absent(),
    Value<String?> planOutboundTravelMode = const Value.absent(),
    Value<String?> planReturnTravelMode = const Value.absent(),
    Value<int?> planOutboundAtMillis = const Value.absent(),
    Value<int?> planReturnAtMillis = const Value.absent(),
    int? updatedAtMillis,
    Value<int?> deletedAtMillis = const Value.absent(),
    int? tripSource,
  }) => Trip(
    id: id ?? this.id,
    syncId: syncId.present ? syncId.value : this.syncId,
    clientUuid: clientUuid ?? this.clientUuid,
    name: name ?? this.name,
    startDateMillis: startDateMillis ?? this.startDateMillis,
    endDateMillis: endDateMillis ?? this.endDateMillis,
    currency: currency ?? this.currency,
    totalBudgetMinor: totalBudgetMinor.present
        ? totalBudgetMinor.value
        : this.totalBudgetMinor,
    planOutboundTravelMode: planOutboundTravelMode.present
        ? planOutboundTravelMode.value
        : this.planOutboundTravelMode,
    planReturnTravelMode: planReturnTravelMode.present
        ? planReturnTravelMode.value
        : this.planReturnTravelMode,
    planOutboundAtMillis: planOutboundAtMillis.present
        ? planOutboundAtMillis.value
        : this.planOutboundAtMillis,
    planReturnAtMillis: planReturnAtMillis.present
        ? planReturnAtMillis.value
        : this.planReturnAtMillis,
    updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
    deletedAtMillis: deletedAtMillis.present
        ? deletedAtMillis.value
        : this.deletedAtMillis,
    tripSource: tripSource ?? this.tripSource,
  );
  Trip copyWithCompanion(TripsCompanion data) {
    return Trip(
      id: data.id.present ? data.id.value : this.id,
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      clientUuid: data.clientUuid.present
          ? data.clientUuid.value
          : this.clientUuid,
      name: data.name.present ? data.name.value : this.name,
      startDateMillis: data.startDateMillis.present
          ? data.startDateMillis.value
          : this.startDateMillis,
      endDateMillis: data.endDateMillis.present
          ? data.endDateMillis.value
          : this.endDateMillis,
      currency: data.currency.present ? data.currency.value : this.currency,
      totalBudgetMinor: data.totalBudgetMinor.present
          ? data.totalBudgetMinor.value
          : this.totalBudgetMinor,
      planOutboundTravelMode: data.planOutboundTravelMode.present
          ? data.planOutboundTravelMode.value
          : this.planOutboundTravelMode,
      planReturnTravelMode: data.planReturnTravelMode.present
          ? data.planReturnTravelMode.value
          : this.planReturnTravelMode,
      planOutboundAtMillis: data.planOutboundAtMillis.present
          ? data.planOutboundAtMillis.value
          : this.planOutboundAtMillis,
      planReturnAtMillis: data.planReturnAtMillis.present
          ? data.planReturnAtMillis.value
          : this.planReturnAtMillis,
      updatedAtMillis: data.updatedAtMillis.present
          ? data.updatedAtMillis.value
          : this.updatedAtMillis,
      deletedAtMillis: data.deletedAtMillis.present
          ? data.deletedAtMillis.value
          : this.deletedAtMillis,
      tripSource: data.tripSource.present
          ? data.tripSource.value
          : this.tripSource,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Trip(')
          ..write('id: $id, ')
          ..write('syncId: $syncId, ')
          ..write('clientUuid: $clientUuid, ')
          ..write('name: $name, ')
          ..write('startDateMillis: $startDateMillis, ')
          ..write('endDateMillis: $endDateMillis, ')
          ..write('currency: $currency, ')
          ..write('totalBudgetMinor: $totalBudgetMinor, ')
          ..write('planOutboundTravelMode: $planOutboundTravelMode, ')
          ..write('planReturnTravelMode: $planReturnTravelMode, ')
          ..write('planOutboundAtMillis: $planOutboundAtMillis, ')
          ..write('planReturnAtMillis: $planReturnAtMillis, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('deletedAtMillis: $deletedAtMillis, ')
          ..write('tripSource: $tripSource')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncId,
    clientUuid,
    name,
    startDateMillis,
    endDateMillis,
    currency,
    totalBudgetMinor,
    planOutboundTravelMode,
    planReturnTravelMode,
    planOutboundAtMillis,
    planReturnAtMillis,
    updatedAtMillis,
    deletedAtMillis,
    tripSource,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Trip &&
          other.id == this.id &&
          other.syncId == this.syncId &&
          other.clientUuid == this.clientUuid &&
          other.name == this.name &&
          other.startDateMillis == this.startDateMillis &&
          other.endDateMillis == this.endDateMillis &&
          other.currency == this.currency &&
          other.totalBudgetMinor == this.totalBudgetMinor &&
          other.planOutboundTravelMode == this.planOutboundTravelMode &&
          other.planReturnTravelMode == this.planReturnTravelMode &&
          other.planOutboundAtMillis == this.planOutboundAtMillis &&
          other.planReturnAtMillis == this.planReturnAtMillis &&
          other.updatedAtMillis == this.updatedAtMillis &&
          other.deletedAtMillis == this.deletedAtMillis &&
          other.tripSource == this.tripSource);
}

class TripsCompanion extends UpdateCompanion<Trip> {
  final Value<int> id;
  final Value<String?> syncId;
  final Value<String> clientUuid;
  final Value<String> name;
  final Value<int> startDateMillis;
  final Value<int> endDateMillis;
  final Value<String> currency;
  final Value<int?> totalBudgetMinor;
  final Value<String?> planOutboundTravelMode;
  final Value<String?> planReturnTravelMode;
  final Value<int?> planOutboundAtMillis;
  final Value<int?> planReturnAtMillis;
  final Value<int> updatedAtMillis;
  final Value<int?> deletedAtMillis;
  final Value<int> tripSource;
  const TripsCompanion({
    this.id = const Value.absent(),
    this.syncId = const Value.absent(),
    this.clientUuid = const Value.absent(),
    this.name = const Value.absent(),
    this.startDateMillis = const Value.absent(),
    this.endDateMillis = const Value.absent(),
    this.currency = const Value.absent(),
    this.totalBudgetMinor = const Value.absent(),
    this.planOutboundTravelMode = const Value.absent(),
    this.planReturnTravelMode = const Value.absent(),
    this.planOutboundAtMillis = const Value.absent(),
    this.planReturnAtMillis = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.deletedAtMillis = const Value.absent(),
    this.tripSource = const Value.absent(),
  });
  TripsCompanion.insert({
    this.id = const Value.absent(),
    this.syncId = const Value.absent(),
    required String clientUuid,
    required String name,
    required int startDateMillis,
    required int endDateMillis,
    this.currency = const Value.absent(),
    this.totalBudgetMinor = const Value.absent(),
    this.planOutboundTravelMode = const Value.absent(),
    this.planReturnTravelMode = const Value.absent(),
    this.planOutboundAtMillis = const Value.absent(),
    this.planReturnAtMillis = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.deletedAtMillis = const Value.absent(),
    this.tripSource = const Value.absent(),
  }) : clientUuid = Value(clientUuid),
       name = Value(name),
       startDateMillis = Value(startDateMillis),
       endDateMillis = Value(endDateMillis);
  static Insertable<Trip> custom({
    Expression<int>? id,
    Expression<String>? syncId,
    Expression<String>? clientUuid,
    Expression<String>? name,
    Expression<int>? startDateMillis,
    Expression<int>? endDateMillis,
    Expression<String>? currency,
    Expression<int>? totalBudgetMinor,
    Expression<String>? planOutboundTravelMode,
    Expression<String>? planReturnTravelMode,
    Expression<int>? planOutboundAtMillis,
    Expression<int>? planReturnAtMillis,
    Expression<int>? updatedAtMillis,
    Expression<int>? deletedAtMillis,
    Expression<int>? tripSource,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncId != null) 'sync_id': syncId,
      if (clientUuid != null) 'client_uuid': clientUuid,
      if (name != null) 'name': name,
      if (startDateMillis != null) 'start_date_millis': startDateMillis,
      if (endDateMillis != null) 'end_date_millis': endDateMillis,
      if (currency != null) 'currency': currency,
      if (totalBudgetMinor != null) 'total_budget_minor': totalBudgetMinor,
      if (planOutboundTravelMode != null)
        'plan_outbound_travel_mode': planOutboundTravelMode,
      if (planReturnTravelMode != null)
        'plan_return_travel_mode': planReturnTravelMode,
      if (planOutboundAtMillis != null)
        'plan_outbound_at_millis': planOutboundAtMillis,
      if (planReturnAtMillis != null)
        'plan_return_at_millis': planReturnAtMillis,
      if (updatedAtMillis != null) 'updated_at_millis': updatedAtMillis,
      if (deletedAtMillis != null) 'deleted_at_millis': deletedAtMillis,
      if (tripSource != null) 'trip_source': tripSource,
    });
  }

  TripsCompanion copyWith({
    Value<int>? id,
    Value<String?>? syncId,
    Value<String>? clientUuid,
    Value<String>? name,
    Value<int>? startDateMillis,
    Value<int>? endDateMillis,
    Value<String>? currency,
    Value<int?>? totalBudgetMinor,
    Value<String?>? planOutboundTravelMode,
    Value<String?>? planReturnTravelMode,
    Value<int?>? planOutboundAtMillis,
    Value<int?>? planReturnAtMillis,
    Value<int>? updatedAtMillis,
    Value<int?>? deletedAtMillis,
    Value<int>? tripSource,
  }) {
    return TripsCompanion(
      id: id ?? this.id,
      syncId: syncId ?? this.syncId,
      clientUuid: clientUuid ?? this.clientUuid,
      name: name ?? this.name,
      startDateMillis: startDateMillis ?? this.startDateMillis,
      endDateMillis: endDateMillis ?? this.endDateMillis,
      currency: currency ?? this.currency,
      totalBudgetMinor: totalBudgetMinor ?? this.totalBudgetMinor,
      planOutboundTravelMode:
          planOutboundTravelMode ?? this.planOutboundTravelMode,
      planReturnTravelMode: planReturnTravelMode ?? this.planReturnTravelMode,
      planOutboundAtMillis: planOutboundAtMillis ?? this.planOutboundAtMillis,
      planReturnAtMillis: planReturnAtMillis ?? this.planReturnAtMillis,
      updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
      deletedAtMillis: deletedAtMillis ?? this.deletedAtMillis,
      tripSource: tripSource ?? this.tripSource,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (clientUuid.present) {
      map['client_uuid'] = Variable<String>(clientUuid.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (startDateMillis.present) {
      map['start_date_millis'] = Variable<int>(startDateMillis.value);
    }
    if (endDateMillis.present) {
      map['end_date_millis'] = Variable<int>(endDateMillis.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (totalBudgetMinor.present) {
      map['total_budget_minor'] = Variable<int>(totalBudgetMinor.value);
    }
    if (planOutboundTravelMode.present) {
      map['plan_outbound_travel_mode'] = Variable<String>(
        planOutboundTravelMode.value,
      );
    }
    if (planReturnTravelMode.present) {
      map['plan_return_travel_mode'] = Variable<String>(
        planReturnTravelMode.value,
      );
    }
    if (planOutboundAtMillis.present) {
      map['plan_outbound_at_millis'] = Variable<int>(
        planOutboundAtMillis.value,
      );
    }
    if (planReturnAtMillis.present) {
      map['plan_return_at_millis'] = Variable<int>(planReturnAtMillis.value);
    }
    if (updatedAtMillis.present) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis.value);
    }
    if (deletedAtMillis.present) {
      map['deleted_at_millis'] = Variable<int>(deletedAtMillis.value);
    }
    if (tripSource.present) {
      map['trip_source'] = Variable<int>(tripSource.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TripsCompanion(')
          ..write('id: $id, ')
          ..write('syncId: $syncId, ')
          ..write('clientUuid: $clientUuid, ')
          ..write('name: $name, ')
          ..write('startDateMillis: $startDateMillis, ')
          ..write('endDateMillis: $endDateMillis, ')
          ..write('currency: $currency, ')
          ..write('totalBudgetMinor: $totalBudgetMinor, ')
          ..write('planOutboundTravelMode: $planOutboundTravelMode, ')
          ..write('planReturnTravelMode: $planReturnTravelMode, ')
          ..write('planOutboundAtMillis: $planOutboundAtMillis, ')
          ..write('planReturnAtMillis: $planReturnAtMillis, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('deletedAtMillis: $deletedAtMillis, ')
          ..write('tripSource: $tripSource')
          ..write(')'))
        .toString();
  }
}

class $PersonsTable extends Persons with TableInfo<$PersonsTable, Person> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PersonsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<int> tripId = GeneratedColumn<int>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES trips (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorArgbMeta = const VerificationMeta(
    'colorArgb',
  );
  @override
  late final GeneratedColumn<int> colorArgb = GeneratedColumn<int>(
    'color_argb',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0xFF0D9488),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _updatedAtMillisMeta = const VerificationMeta(
    'updatedAtMillis',
  );
  @override
  late final GeneratedColumn<int> updatedAtMillis = GeneratedColumn<int>(
    'updated_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _deletedAtMillisMeta = const VerificationMeta(
    'deletedAtMillis',
  );
  @override
  late final GeneratedColumn<int> deletedAtMillis = GeneratedColumn<int>(
    'deleted_at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncId,
    tripId,
    name,
    colorArgb,
    sortOrder,
    updatedAtMillis,
    deletedAtMillis,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'persons';
  @override
  VerificationContext validateIntegrity(
    Insertable<Person> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color_argb')) {
      context.handle(
        _colorArgbMeta,
        colorArgb.isAcceptableOrUnknown(data['color_argb']!, _colorArgbMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('updated_at_millis')) {
      context.handle(
        _updatedAtMillisMeta,
        updatedAtMillis.isAcceptableOrUnknown(
          data['updated_at_millis']!,
          _updatedAtMillisMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at_millis')) {
      context.handle(
        _deletedAtMillisMeta,
        deletedAtMillis.isAcceptableOrUnknown(
          data['deleted_at_millis']!,
          _deletedAtMillisMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Person map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Person(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      ),
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}trip_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      colorArgb: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_argb'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      updatedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_millis'],
      )!,
      deletedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at_millis'],
      ),
    );
  }

  @override
  $PersonsTable createAlias(String alias) {
    return $PersonsTable(attachedDatabase, alias);
  }
}

class Person extends DataClass implements Insertable<Person> {
  final int id;
  final String? syncId;
  final int tripId;
  final String name;
  final int colorArgb;
  final int sortOrder;
  final int updatedAtMillis;
  final int? deletedAtMillis;
  const Person({
    required this.id,
    this.syncId,
    required this.tripId,
    required this.name,
    required this.colorArgb,
    required this.sortOrder,
    required this.updatedAtMillis,
    this.deletedAtMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || syncId != null) {
      map['sync_id'] = Variable<String>(syncId);
    }
    map['trip_id'] = Variable<int>(tripId);
    map['name'] = Variable<String>(name);
    map['color_argb'] = Variable<int>(colorArgb);
    map['sort_order'] = Variable<int>(sortOrder);
    map['updated_at_millis'] = Variable<int>(updatedAtMillis);
    if (!nullToAbsent || deletedAtMillis != null) {
      map['deleted_at_millis'] = Variable<int>(deletedAtMillis);
    }
    return map;
  }

  PersonsCompanion toCompanion(bool nullToAbsent) {
    return PersonsCompanion(
      id: Value(id),
      syncId: syncId == null && nullToAbsent
          ? const Value.absent()
          : Value(syncId),
      tripId: Value(tripId),
      name: Value(name),
      colorArgb: Value(colorArgb),
      sortOrder: Value(sortOrder),
      updatedAtMillis: Value(updatedAtMillis),
      deletedAtMillis: deletedAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAtMillis),
    );
  }

  factory Person.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Person(
      id: serializer.fromJson<int>(json['id']),
      syncId: serializer.fromJson<String?>(json['syncId']),
      tripId: serializer.fromJson<int>(json['tripId']),
      name: serializer.fromJson<String>(json['name']),
      colorArgb: serializer.fromJson<int>(json['colorArgb']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      updatedAtMillis: serializer.fromJson<int>(json['updatedAtMillis']),
      deletedAtMillis: serializer.fromJson<int?>(json['deletedAtMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'syncId': serializer.toJson<String?>(syncId),
      'tripId': serializer.toJson<int>(tripId),
      'name': serializer.toJson<String>(name),
      'colorArgb': serializer.toJson<int>(colorArgb),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'updatedAtMillis': serializer.toJson<int>(updatedAtMillis),
      'deletedAtMillis': serializer.toJson<int?>(deletedAtMillis),
    };
  }

  Person copyWith({
    int? id,
    Value<String?> syncId = const Value.absent(),
    int? tripId,
    String? name,
    int? colorArgb,
    int? sortOrder,
    int? updatedAtMillis,
    Value<int?> deletedAtMillis = const Value.absent(),
  }) => Person(
    id: id ?? this.id,
    syncId: syncId.present ? syncId.value : this.syncId,
    tripId: tripId ?? this.tripId,
    name: name ?? this.name,
    colorArgb: colorArgb ?? this.colorArgb,
    sortOrder: sortOrder ?? this.sortOrder,
    updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
    deletedAtMillis: deletedAtMillis.present
        ? deletedAtMillis.value
        : this.deletedAtMillis,
  );
  Person copyWithCompanion(PersonsCompanion data) {
    return Person(
      id: data.id.present ? data.id.value : this.id,
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      name: data.name.present ? data.name.value : this.name,
      colorArgb: data.colorArgb.present ? data.colorArgb.value : this.colorArgb,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      updatedAtMillis: data.updatedAtMillis.present
          ? data.updatedAtMillis.value
          : this.updatedAtMillis,
      deletedAtMillis: data.deletedAtMillis.present
          ? data.deletedAtMillis.value
          : this.deletedAtMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Person(')
          ..write('id: $id, ')
          ..write('syncId: $syncId, ')
          ..write('tripId: $tripId, ')
          ..write('name: $name, ')
          ..write('colorArgb: $colorArgb, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('deletedAtMillis: $deletedAtMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncId,
    tripId,
    name,
    colorArgb,
    sortOrder,
    updatedAtMillis,
    deletedAtMillis,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Person &&
          other.id == this.id &&
          other.syncId == this.syncId &&
          other.tripId == this.tripId &&
          other.name == this.name &&
          other.colorArgb == this.colorArgb &&
          other.sortOrder == this.sortOrder &&
          other.updatedAtMillis == this.updatedAtMillis &&
          other.deletedAtMillis == this.deletedAtMillis);
}

class PersonsCompanion extends UpdateCompanion<Person> {
  final Value<int> id;
  final Value<String?> syncId;
  final Value<int> tripId;
  final Value<String> name;
  final Value<int> colorArgb;
  final Value<int> sortOrder;
  final Value<int> updatedAtMillis;
  final Value<int?> deletedAtMillis;
  const PersonsCompanion({
    this.id = const Value.absent(),
    this.syncId = const Value.absent(),
    this.tripId = const Value.absent(),
    this.name = const Value.absent(),
    this.colorArgb = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.deletedAtMillis = const Value.absent(),
  });
  PersonsCompanion.insert({
    this.id = const Value.absent(),
    this.syncId = const Value.absent(),
    required int tripId,
    required String name,
    this.colorArgb = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.deletedAtMillis = const Value.absent(),
  }) : tripId = Value(tripId),
       name = Value(name);
  static Insertable<Person> custom({
    Expression<int>? id,
    Expression<String>? syncId,
    Expression<int>? tripId,
    Expression<String>? name,
    Expression<int>? colorArgb,
    Expression<int>? sortOrder,
    Expression<int>? updatedAtMillis,
    Expression<int>? deletedAtMillis,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncId != null) 'sync_id': syncId,
      if (tripId != null) 'trip_id': tripId,
      if (name != null) 'name': name,
      if (colorArgb != null) 'color_argb': colorArgb,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (updatedAtMillis != null) 'updated_at_millis': updatedAtMillis,
      if (deletedAtMillis != null) 'deleted_at_millis': deletedAtMillis,
    });
  }

  PersonsCompanion copyWith({
    Value<int>? id,
    Value<String?>? syncId,
    Value<int>? tripId,
    Value<String>? name,
    Value<int>? colorArgb,
    Value<int>? sortOrder,
    Value<int>? updatedAtMillis,
    Value<int?>? deletedAtMillis,
  }) {
    return PersonsCompanion(
      id: id ?? this.id,
      syncId: syncId ?? this.syncId,
      tripId: tripId ?? this.tripId,
      name: name ?? this.name,
      colorArgb: colorArgb ?? this.colorArgb,
      sortOrder: sortOrder ?? this.sortOrder,
      updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
      deletedAtMillis: deletedAtMillis ?? this.deletedAtMillis,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<int>(tripId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (colorArgb.present) {
      map['color_argb'] = Variable<int>(colorArgb.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (updatedAtMillis.present) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis.value);
    }
    if (deletedAtMillis.present) {
      map['deleted_at_millis'] = Variable<int>(deletedAtMillis.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PersonsCompanion(')
          ..write('id: $id, ')
          ..write('syncId: $syncId, ')
          ..write('tripId: $tripId, ')
          ..write('name: $name, ')
          ..write('colorArgb: $colorArgb, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('deletedAtMillis: $deletedAtMillis')
          ..write(')'))
        .toString();
  }
}

class $ExpensesTable extends Expenses with TableInfo<$ExpensesTable, Expense> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpensesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<int> tripId = GeneratedColumn<int>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES trips (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _clientUuidMeta = const VerificationMeta(
    'clientUuid',
  );
  @override
  late final GeneratedColumn<String> clientUuid = GeneratedColumn<String>(
    'client_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dayIndexMeta = const VerificationMeta(
    'dayIndex',
  );
  @override
  late final GeneratedColumn<int> dayIndex = GeneratedColumn<int>(
    'day_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payerPersonIdMeta = const VerificationMeta(
    'payerPersonId',
  );
  @override
  late final GeneratedColumn<int> payerPersonId = GeneratedColumn<int>(
    'payer_person_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _splitTypeMeta = const VerificationMeta(
    'splitType',
  );
  @override
  late final GeneratedColumn<int> splitType = GeneratedColumn<int>(
    'split_type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _selectedPersonIdsJsonMeta =
      const VerificationMeta('selectedPersonIdsJson');
  @override
  late final GeneratedColumn<String> selectedPersonIdsJson =
      GeneratedColumn<String>(
        'selected_person_ids_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtMillisMeta = const VerificationMeta(
    'createdAtMillis',
  );
  @override
  late final GeneratedColumn<int> createdAtMillis = GeneratedColumn<int>(
    'created_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMillisMeta = const VerificationMeta(
    'updatedAtMillis',
  );
  @override
  late final GeneratedColumn<int> updatedAtMillis = GeneratedColumn<int>(
    'updated_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMillisMeta = const VerificationMeta(
    'deletedAtMillis',
  );
  @override
  late final GeneratedColumn<int> deletedAtMillis = GeneratedColumn<int>(
    'deleted_at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByUserIdMeta = const VerificationMeta(
    'updatedByUserId',
  );
  @override
  late final GeneratedColumn<String> updatedByUserId = GeneratedColumn<String>(
    'updated_by_user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncId,
    tripId,
    clientUuid,
    title,
    category,
    amountMinor,
    dayIndex,
    payerPersonId,
    splitType,
    selectedPersonIdsJson,
    createdAtMillis,
    updatedAtMillis,
    deletedAtMillis,
    updatedByUserId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expenses';
  @override
  VerificationContext validateIntegrity(
    Insertable<Expense> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('client_uuid')) {
      context.handle(
        _clientUuidMeta,
        clientUuid.isAcceptableOrUnknown(data['client_uuid']!, _clientUuidMeta),
      );
    } else if (isInserting) {
      context.missing(_clientUuidMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    if (data.containsKey('day_index')) {
      context.handle(
        _dayIndexMeta,
        dayIndex.isAcceptableOrUnknown(data['day_index']!, _dayIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_dayIndexMeta);
    }
    if (data.containsKey('payer_person_id')) {
      context.handle(
        _payerPersonIdMeta,
        payerPersonId.isAcceptableOrUnknown(
          data['payer_person_id']!,
          _payerPersonIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payerPersonIdMeta);
    }
    if (data.containsKey('split_type')) {
      context.handle(
        _splitTypeMeta,
        splitType.isAcceptableOrUnknown(data['split_type']!, _splitTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_splitTypeMeta);
    }
    if (data.containsKey('selected_person_ids_json')) {
      context.handle(
        _selectedPersonIdsJsonMeta,
        selectedPersonIdsJson.isAcceptableOrUnknown(
          data['selected_person_ids_json']!,
          _selectedPersonIdsJsonMeta,
        ),
      );
    }
    if (data.containsKey('created_at_millis')) {
      context.handle(
        _createdAtMillisMeta,
        createdAtMillis.isAcceptableOrUnknown(
          data['created_at_millis']!,
          _createdAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtMillisMeta);
    }
    if (data.containsKey('updated_at_millis')) {
      context.handle(
        _updatedAtMillisMeta,
        updatedAtMillis.isAcceptableOrUnknown(
          data['updated_at_millis']!,
          _updatedAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMillisMeta);
    }
    if (data.containsKey('deleted_at_millis')) {
      context.handle(
        _deletedAtMillisMeta,
        deletedAtMillis.isAcceptableOrUnknown(
          data['deleted_at_millis']!,
          _deletedAtMillisMeta,
        ),
      );
    }
    if (data.containsKey('updated_by_user_id')) {
      context.handle(
        _updatedByUserIdMeta,
        updatedByUserId.isAcceptableOrUnknown(
          data['updated_by_user_id']!,
          _updatedByUserIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Expense map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Expense(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      ),
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}trip_id'],
      )!,
      clientUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_uuid'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
      dayIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_index'],
      )!,
      payerPersonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}payer_person_id'],
      )!,
      splitType: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}split_type'],
      )!,
      selectedPersonIdsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}selected_person_ids_json'],
      ),
      createdAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_millis'],
      )!,
      updatedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_millis'],
      )!,
      deletedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at_millis'],
      ),
      updatedByUserId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by_user_id'],
      ),
    );
  }

  @override
  $ExpensesTable createAlias(String alias) {
    return $ExpensesTable(attachedDatabase, alias);
  }
}

class Expense extends DataClass implements Insertable<Expense> {
  final int id;
  final String? syncId;
  final int tripId;
  final String clientUuid;
  final String title;
  final String category;
  final int amountMinor;
  final int dayIndex;
  final int payerPersonId;

  /// 0 = all trip members that day, 1 = selected ids in JSON, 2 = payer only
  final int splitType;
  final String? selectedPersonIdsJson;
  final int createdAtMillis;
  final int updatedAtMillis;
  final int? deletedAtMillis;

  /// Supabase auth user id (UUID string) who last changed this row; synced for collaboration.
  final String? updatedByUserId;
  const Expense({
    required this.id,
    this.syncId,
    required this.tripId,
    required this.clientUuid,
    required this.title,
    required this.category,
    required this.amountMinor,
    required this.dayIndex,
    required this.payerPersonId,
    required this.splitType,
    this.selectedPersonIdsJson,
    required this.createdAtMillis,
    required this.updatedAtMillis,
    this.deletedAtMillis,
    this.updatedByUserId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || syncId != null) {
      map['sync_id'] = Variable<String>(syncId);
    }
    map['trip_id'] = Variable<int>(tripId);
    map['client_uuid'] = Variable<String>(clientUuid);
    map['title'] = Variable<String>(title);
    map['category'] = Variable<String>(category);
    map['amount_minor'] = Variable<int>(amountMinor);
    map['day_index'] = Variable<int>(dayIndex);
    map['payer_person_id'] = Variable<int>(payerPersonId);
    map['split_type'] = Variable<int>(splitType);
    if (!nullToAbsent || selectedPersonIdsJson != null) {
      map['selected_person_ids_json'] = Variable<String>(selectedPersonIdsJson);
    }
    map['created_at_millis'] = Variable<int>(createdAtMillis);
    map['updated_at_millis'] = Variable<int>(updatedAtMillis);
    if (!nullToAbsent || deletedAtMillis != null) {
      map['deleted_at_millis'] = Variable<int>(deletedAtMillis);
    }
    if (!nullToAbsent || updatedByUserId != null) {
      map['updated_by_user_id'] = Variable<String>(updatedByUserId);
    }
    return map;
  }

  ExpensesCompanion toCompanion(bool nullToAbsent) {
    return ExpensesCompanion(
      id: Value(id),
      syncId: syncId == null && nullToAbsent
          ? const Value.absent()
          : Value(syncId),
      tripId: Value(tripId),
      clientUuid: Value(clientUuid),
      title: Value(title),
      category: Value(category),
      amountMinor: Value(amountMinor),
      dayIndex: Value(dayIndex),
      payerPersonId: Value(payerPersonId),
      splitType: Value(splitType),
      selectedPersonIdsJson: selectedPersonIdsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(selectedPersonIdsJson),
      createdAtMillis: Value(createdAtMillis),
      updatedAtMillis: Value(updatedAtMillis),
      deletedAtMillis: deletedAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAtMillis),
      updatedByUserId: updatedByUserId == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedByUserId),
    );
  }

  factory Expense.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Expense(
      id: serializer.fromJson<int>(json['id']),
      syncId: serializer.fromJson<String?>(json['syncId']),
      tripId: serializer.fromJson<int>(json['tripId']),
      clientUuid: serializer.fromJson<String>(json['clientUuid']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      amountMinor: serializer.fromJson<int>(json['amountMinor']),
      dayIndex: serializer.fromJson<int>(json['dayIndex']),
      payerPersonId: serializer.fromJson<int>(json['payerPersonId']),
      splitType: serializer.fromJson<int>(json['splitType']),
      selectedPersonIdsJson: serializer.fromJson<String?>(
        json['selectedPersonIdsJson'],
      ),
      createdAtMillis: serializer.fromJson<int>(json['createdAtMillis']),
      updatedAtMillis: serializer.fromJson<int>(json['updatedAtMillis']),
      deletedAtMillis: serializer.fromJson<int?>(json['deletedAtMillis']),
      updatedByUserId: serializer.fromJson<String?>(json['updatedByUserId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'syncId': serializer.toJson<String?>(syncId),
      'tripId': serializer.toJson<int>(tripId),
      'clientUuid': serializer.toJson<String>(clientUuid),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(category),
      'amountMinor': serializer.toJson<int>(amountMinor),
      'dayIndex': serializer.toJson<int>(dayIndex),
      'payerPersonId': serializer.toJson<int>(payerPersonId),
      'splitType': serializer.toJson<int>(splitType),
      'selectedPersonIdsJson': serializer.toJson<String?>(
        selectedPersonIdsJson,
      ),
      'createdAtMillis': serializer.toJson<int>(createdAtMillis),
      'updatedAtMillis': serializer.toJson<int>(updatedAtMillis),
      'deletedAtMillis': serializer.toJson<int?>(deletedAtMillis),
      'updatedByUserId': serializer.toJson<String?>(updatedByUserId),
    };
  }

  Expense copyWith({
    int? id,
    Value<String?> syncId = const Value.absent(),
    int? tripId,
    String? clientUuid,
    String? title,
    String? category,
    int? amountMinor,
    int? dayIndex,
    int? payerPersonId,
    int? splitType,
    Value<String?> selectedPersonIdsJson = const Value.absent(),
    int? createdAtMillis,
    int? updatedAtMillis,
    Value<int?> deletedAtMillis = const Value.absent(),
    Value<String?> updatedByUserId = const Value.absent(),
  }) => Expense(
    id: id ?? this.id,
    syncId: syncId.present ? syncId.value : this.syncId,
    tripId: tripId ?? this.tripId,
    clientUuid: clientUuid ?? this.clientUuid,
    title: title ?? this.title,
    category: category ?? this.category,
    amountMinor: amountMinor ?? this.amountMinor,
    dayIndex: dayIndex ?? this.dayIndex,
    payerPersonId: payerPersonId ?? this.payerPersonId,
    splitType: splitType ?? this.splitType,
    selectedPersonIdsJson: selectedPersonIdsJson.present
        ? selectedPersonIdsJson.value
        : this.selectedPersonIdsJson,
    createdAtMillis: createdAtMillis ?? this.createdAtMillis,
    updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
    deletedAtMillis: deletedAtMillis.present
        ? deletedAtMillis.value
        : this.deletedAtMillis,
    updatedByUserId: updatedByUserId.present
        ? updatedByUserId.value
        : this.updatedByUserId,
  );
  Expense copyWithCompanion(ExpensesCompanion data) {
    return Expense(
      id: data.id.present ? data.id.value : this.id,
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      clientUuid: data.clientUuid.present
          ? data.clientUuid.value
          : this.clientUuid,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      dayIndex: data.dayIndex.present ? data.dayIndex.value : this.dayIndex,
      payerPersonId: data.payerPersonId.present
          ? data.payerPersonId.value
          : this.payerPersonId,
      splitType: data.splitType.present ? data.splitType.value : this.splitType,
      selectedPersonIdsJson: data.selectedPersonIdsJson.present
          ? data.selectedPersonIdsJson.value
          : this.selectedPersonIdsJson,
      createdAtMillis: data.createdAtMillis.present
          ? data.createdAtMillis.value
          : this.createdAtMillis,
      updatedAtMillis: data.updatedAtMillis.present
          ? data.updatedAtMillis.value
          : this.updatedAtMillis,
      deletedAtMillis: data.deletedAtMillis.present
          ? data.deletedAtMillis.value
          : this.deletedAtMillis,
      updatedByUserId: data.updatedByUserId.present
          ? data.updatedByUserId.value
          : this.updatedByUserId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Expense(')
          ..write('id: $id, ')
          ..write('syncId: $syncId, ')
          ..write('tripId: $tripId, ')
          ..write('clientUuid: $clientUuid, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('dayIndex: $dayIndex, ')
          ..write('payerPersonId: $payerPersonId, ')
          ..write('splitType: $splitType, ')
          ..write('selectedPersonIdsJson: $selectedPersonIdsJson, ')
          ..write('createdAtMillis: $createdAtMillis, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('deletedAtMillis: $deletedAtMillis, ')
          ..write('updatedByUserId: $updatedByUserId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncId,
    tripId,
    clientUuid,
    title,
    category,
    amountMinor,
    dayIndex,
    payerPersonId,
    splitType,
    selectedPersonIdsJson,
    createdAtMillis,
    updatedAtMillis,
    deletedAtMillis,
    updatedByUserId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Expense &&
          other.id == this.id &&
          other.syncId == this.syncId &&
          other.tripId == this.tripId &&
          other.clientUuid == this.clientUuid &&
          other.title == this.title &&
          other.category == this.category &&
          other.amountMinor == this.amountMinor &&
          other.dayIndex == this.dayIndex &&
          other.payerPersonId == this.payerPersonId &&
          other.splitType == this.splitType &&
          other.selectedPersonIdsJson == this.selectedPersonIdsJson &&
          other.createdAtMillis == this.createdAtMillis &&
          other.updatedAtMillis == this.updatedAtMillis &&
          other.deletedAtMillis == this.deletedAtMillis &&
          other.updatedByUserId == this.updatedByUserId);
}

class ExpensesCompanion extends UpdateCompanion<Expense> {
  final Value<int> id;
  final Value<String?> syncId;
  final Value<int> tripId;
  final Value<String> clientUuid;
  final Value<String> title;
  final Value<String> category;
  final Value<int> amountMinor;
  final Value<int> dayIndex;
  final Value<int> payerPersonId;
  final Value<int> splitType;
  final Value<String?> selectedPersonIdsJson;
  final Value<int> createdAtMillis;
  final Value<int> updatedAtMillis;
  final Value<int?> deletedAtMillis;
  final Value<String?> updatedByUserId;
  const ExpensesCompanion({
    this.id = const Value.absent(),
    this.syncId = const Value.absent(),
    this.tripId = const Value.absent(),
    this.clientUuid = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.dayIndex = const Value.absent(),
    this.payerPersonId = const Value.absent(),
    this.splitType = const Value.absent(),
    this.selectedPersonIdsJson = const Value.absent(),
    this.createdAtMillis = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.deletedAtMillis = const Value.absent(),
    this.updatedByUserId = const Value.absent(),
  });
  ExpensesCompanion.insert({
    this.id = const Value.absent(),
    this.syncId = const Value.absent(),
    required int tripId,
    required String clientUuid,
    required String title,
    required String category,
    required int amountMinor,
    required int dayIndex,
    required int payerPersonId,
    required int splitType,
    this.selectedPersonIdsJson = const Value.absent(),
    required int createdAtMillis,
    required int updatedAtMillis,
    this.deletedAtMillis = const Value.absent(),
    this.updatedByUserId = const Value.absent(),
  }) : tripId = Value(tripId),
       clientUuid = Value(clientUuid),
       title = Value(title),
       category = Value(category),
       amountMinor = Value(amountMinor),
       dayIndex = Value(dayIndex),
       payerPersonId = Value(payerPersonId),
       splitType = Value(splitType),
       createdAtMillis = Value(createdAtMillis),
       updatedAtMillis = Value(updatedAtMillis);
  static Insertable<Expense> custom({
    Expression<int>? id,
    Expression<String>? syncId,
    Expression<int>? tripId,
    Expression<String>? clientUuid,
    Expression<String>? title,
    Expression<String>? category,
    Expression<int>? amountMinor,
    Expression<int>? dayIndex,
    Expression<int>? payerPersonId,
    Expression<int>? splitType,
    Expression<String>? selectedPersonIdsJson,
    Expression<int>? createdAtMillis,
    Expression<int>? updatedAtMillis,
    Expression<int>? deletedAtMillis,
    Expression<String>? updatedByUserId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncId != null) 'sync_id': syncId,
      if (tripId != null) 'trip_id': tripId,
      if (clientUuid != null) 'client_uuid': clientUuid,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (dayIndex != null) 'day_index': dayIndex,
      if (payerPersonId != null) 'payer_person_id': payerPersonId,
      if (splitType != null) 'split_type': splitType,
      if (selectedPersonIdsJson != null)
        'selected_person_ids_json': selectedPersonIdsJson,
      if (createdAtMillis != null) 'created_at_millis': createdAtMillis,
      if (updatedAtMillis != null) 'updated_at_millis': updatedAtMillis,
      if (deletedAtMillis != null) 'deleted_at_millis': deletedAtMillis,
      if (updatedByUserId != null) 'updated_by_user_id': updatedByUserId,
    });
  }

  ExpensesCompanion copyWith({
    Value<int>? id,
    Value<String?>? syncId,
    Value<int>? tripId,
    Value<String>? clientUuid,
    Value<String>? title,
    Value<String>? category,
    Value<int>? amountMinor,
    Value<int>? dayIndex,
    Value<int>? payerPersonId,
    Value<int>? splitType,
    Value<String?>? selectedPersonIdsJson,
    Value<int>? createdAtMillis,
    Value<int>? updatedAtMillis,
    Value<int?>? deletedAtMillis,
    Value<String?>? updatedByUserId,
  }) {
    return ExpensesCompanion(
      id: id ?? this.id,
      syncId: syncId ?? this.syncId,
      tripId: tripId ?? this.tripId,
      clientUuid: clientUuid ?? this.clientUuid,
      title: title ?? this.title,
      category: category ?? this.category,
      amountMinor: amountMinor ?? this.amountMinor,
      dayIndex: dayIndex ?? this.dayIndex,
      payerPersonId: payerPersonId ?? this.payerPersonId,
      splitType: splitType ?? this.splitType,
      selectedPersonIdsJson:
          selectedPersonIdsJson ?? this.selectedPersonIdsJson,
      createdAtMillis: createdAtMillis ?? this.createdAtMillis,
      updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
      deletedAtMillis: deletedAtMillis ?? this.deletedAtMillis,
      updatedByUserId: updatedByUserId ?? this.updatedByUserId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<int>(tripId.value);
    }
    if (clientUuid.present) {
      map['client_uuid'] = Variable<String>(clientUuid.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (dayIndex.present) {
      map['day_index'] = Variable<int>(dayIndex.value);
    }
    if (payerPersonId.present) {
      map['payer_person_id'] = Variable<int>(payerPersonId.value);
    }
    if (splitType.present) {
      map['split_type'] = Variable<int>(splitType.value);
    }
    if (selectedPersonIdsJson.present) {
      map['selected_person_ids_json'] = Variable<String>(
        selectedPersonIdsJson.value,
      );
    }
    if (createdAtMillis.present) {
      map['created_at_millis'] = Variable<int>(createdAtMillis.value);
    }
    if (updatedAtMillis.present) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis.value);
    }
    if (deletedAtMillis.present) {
      map['deleted_at_millis'] = Variable<int>(deletedAtMillis.value);
    }
    if (updatedByUserId.present) {
      map['updated_by_user_id'] = Variable<String>(updatedByUserId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpensesCompanion(')
          ..write('id: $id, ')
          ..write('syncId: $syncId, ')
          ..write('tripId: $tripId, ')
          ..write('clientUuid: $clientUuid, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('dayIndex: $dayIndex, ')
          ..write('payerPersonId: $payerPersonId, ')
          ..write('splitType: $splitType, ')
          ..write('selectedPersonIdsJson: $selectedPersonIdsJson, ')
          ..write('createdAtMillis: $createdAtMillis, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('deletedAtMillis: $deletedAtMillis, ')
          ..write('updatedByUserId: $updatedByUserId')
          ..write(')'))
        .toString();
  }
}

class $ExpenseAllocationsTable extends ExpenseAllocations
    with TableInfo<$ExpenseAllocationsTable, ExpenseAllocation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpenseAllocationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _expenseIdMeta = const VerificationMeta(
    'expenseId',
  );
  @override
  late final GeneratedColumn<int> expenseId = GeneratedColumn<int>(
    'expense_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES expenses (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _personIdMeta = const VerificationMeta(
    'personId',
  );
  @override
  late final GeneratedColumn<int> personId = GeneratedColumn<int>(
    'person_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dayIndexMeta = const VerificationMeta(
    'dayIndex',
  );
  @override
  late final GeneratedColumn<int> dayIndex = GeneratedColumn<int>(
    'day_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    expenseId,
    personId,
    dayIndex,
    amountMinor,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expense_allocations';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExpenseAllocation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('expense_id')) {
      context.handle(
        _expenseIdMeta,
        expenseId.isAcceptableOrUnknown(data['expense_id']!, _expenseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_expenseIdMeta);
    }
    if (data.containsKey('person_id')) {
      context.handle(
        _personIdMeta,
        personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta),
      );
    } else if (isInserting) {
      context.missing(_personIdMeta);
    }
    if (data.containsKey('day_index')) {
      context.handle(
        _dayIndexMeta,
        dayIndex.isAcceptableOrUnknown(data['day_index']!, _dayIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_dayIndexMeta);
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExpenseAllocation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExpenseAllocation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      expenseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expense_id'],
      )!,
      personId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}person_id'],
      )!,
      dayIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_index'],
      )!,
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
    );
  }

  @override
  $ExpenseAllocationsTable createAlias(String alias) {
    return $ExpenseAllocationsTable(attachedDatabase, alias);
  }
}

class ExpenseAllocation extends DataClass
    implements Insertable<ExpenseAllocation> {
  final int id;
  final int expenseId;
  final int personId;
  final int dayIndex;
  final int amountMinor;
  const ExpenseAllocation({
    required this.id,
    required this.expenseId,
    required this.personId,
    required this.dayIndex,
    required this.amountMinor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['expense_id'] = Variable<int>(expenseId);
    map['person_id'] = Variable<int>(personId);
    map['day_index'] = Variable<int>(dayIndex);
    map['amount_minor'] = Variable<int>(amountMinor);
    return map;
  }

  ExpenseAllocationsCompanion toCompanion(bool nullToAbsent) {
    return ExpenseAllocationsCompanion(
      id: Value(id),
      expenseId: Value(expenseId),
      personId: Value(personId),
      dayIndex: Value(dayIndex),
      amountMinor: Value(amountMinor),
    );
  }

  factory ExpenseAllocation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExpenseAllocation(
      id: serializer.fromJson<int>(json['id']),
      expenseId: serializer.fromJson<int>(json['expenseId']),
      personId: serializer.fromJson<int>(json['personId']),
      dayIndex: serializer.fromJson<int>(json['dayIndex']),
      amountMinor: serializer.fromJson<int>(json['amountMinor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'expenseId': serializer.toJson<int>(expenseId),
      'personId': serializer.toJson<int>(personId),
      'dayIndex': serializer.toJson<int>(dayIndex),
      'amountMinor': serializer.toJson<int>(amountMinor),
    };
  }

  ExpenseAllocation copyWith({
    int? id,
    int? expenseId,
    int? personId,
    int? dayIndex,
    int? amountMinor,
  }) => ExpenseAllocation(
    id: id ?? this.id,
    expenseId: expenseId ?? this.expenseId,
    personId: personId ?? this.personId,
    dayIndex: dayIndex ?? this.dayIndex,
    amountMinor: amountMinor ?? this.amountMinor,
  );
  ExpenseAllocation copyWithCompanion(ExpenseAllocationsCompanion data) {
    return ExpenseAllocation(
      id: data.id.present ? data.id.value : this.id,
      expenseId: data.expenseId.present ? data.expenseId.value : this.expenseId,
      personId: data.personId.present ? data.personId.value : this.personId,
      dayIndex: data.dayIndex.present ? data.dayIndex.value : this.dayIndex,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseAllocation(')
          ..write('id: $id, ')
          ..write('expenseId: $expenseId, ')
          ..write('personId: $personId, ')
          ..write('dayIndex: $dayIndex, ')
          ..write('amountMinor: $amountMinor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, expenseId, personId, dayIndex, amountMinor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExpenseAllocation &&
          other.id == this.id &&
          other.expenseId == this.expenseId &&
          other.personId == this.personId &&
          other.dayIndex == this.dayIndex &&
          other.amountMinor == this.amountMinor);
}

class ExpenseAllocationsCompanion extends UpdateCompanion<ExpenseAllocation> {
  final Value<int> id;
  final Value<int> expenseId;
  final Value<int> personId;
  final Value<int> dayIndex;
  final Value<int> amountMinor;
  const ExpenseAllocationsCompanion({
    this.id = const Value.absent(),
    this.expenseId = const Value.absent(),
    this.personId = const Value.absent(),
    this.dayIndex = const Value.absent(),
    this.amountMinor = const Value.absent(),
  });
  ExpenseAllocationsCompanion.insert({
    this.id = const Value.absent(),
    required int expenseId,
    required int personId,
    required int dayIndex,
    required int amountMinor,
  }) : expenseId = Value(expenseId),
       personId = Value(personId),
       dayIndex = Value(dayIndex),
       amountMinor = Value(amountMinor);
  static Insertable<ExpenseAllocation> custom({
    Expression<int>? id,
    Expression<int>? expenseId,
    Expression<int>? personId,
    Expression<int>? dayIndex,
    Expression<int>? amountMinor,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (expenseId != null) 'expense_id': expenseId,
      if (personId != null) 'person_id': personId,
      if (dayIndex != null) 'day_index': dayIndex,
      if (amountMinor != null) 'amount_minor': amountMinor,
    });
  }

  ExpenseAllocationsCompanion copyWith({
    Value<int>? id,
    Value<int>? expenseId,
    Value<int>? personId,
    Value<int>? dayIndex,
    Value<int>? amountMinor,
  }) {
    return ExpenseAllocationsCompanion(
      id: id ?? this.id,
      expenseId: expenseId ?? this.expenseId,
      personId: personId ?? this.personId,
      dayIndex: dayIndex ?? this.dayIndex,
      amountMinor: amountMinor ?? this.amountMinor,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (expenseId.present) {
      map['expense_id'] = Variable<int>(expenseId.value);
    }
    if (personId.present) {
      map['person_id'] = Variable<int>(personId.value);
    }
    if (dayIndex.present) {
      map['day_index'] = Variable<int>(dayIndex.value);
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseAllocationsCompanion(')
          ..write('id: $id, ')
          ..write('expenseId: $expenseId, ')
          ..write('personId: $personId, ')
          ..write('dayIndex: $dayIndex, ')
          ..write('amountMinor: $amountMinor')
          ..write(')'))
        .toString();
  }
}

class $TripPackingItemsTable extends TripPackingItems
    with TableInfo<$TripPackingItemsTable, TripPackingItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TripPackingItemsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<int> tripId = GeneratedColumn<int>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES trips (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isRequiredMeta = const VerificationMeta(
    'isRequired',
  );
  @override
  late final GeneratedColumn<bool> isRequired = GeneratedColumn<bool>(
    'is_required',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_required" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMillisMeta = const VerificationMeta(
    'createdAtMillis',
  );
  @override
  late final GeneratedColumn<int> createdAtMillis = GeneratedColumn<int>(
    'created_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMillisMeta = const VerificationMeta(
    'updatedAtMillis',
  );
  @override
  late final GeneratedColumn<int> updatedAtMillis = GeneratedColumn<int>(
    'updated_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    name,
    note,
    isRequired,
    sortOrder,
    createdAtMillis,
    updatedAtMillis,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trip_packing_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<TripPackingItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('is_required')) {
      context.handle(
        _isRequiredMeta,
        isRequired.isAcceptableOrUnknown(data['is_required']!, _isRequiredMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('created_at_millis')) {
      context.handle(
        _createdAtMillisMeta,
        createdAtMillis.isAcceptableOrUnknown(
          data['created_at_millis']!,
          _createdAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtMillisMeta);
    }
    if (data.containsKey('updated_at_millis')) {
      context.handle(
        _updatedAtMillisMeta,
        updatedAtMillis.isAcceptableOrUnknown(
          data['updated_at_millis']!,
          _updatedAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMillisMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TripPackingItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TripPackingItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}trip_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      isRequired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_required'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_millis'],
      )!,
      updatedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_millis'],
      )!,
    );
  }

  @override
  $TripPackingItemsTable createAlias(String alias) {
    return $TripPackingItemsTable(attachedDatabase, alias);
  }
}

class TripPackingItem extends DataClass implements Insertable<TripPackingItem> {
  final int id;
  final int tripId;
  final String name;
  final String? note;
  final bool isRequired;
  final int sortOrder;
  final int createdAtMillis;
  final int updatedAtMillis;
  const TripPackingItem({
    required this.id,
    required this.tripId,
    required this.name,
    this.note,
    required this.isRequired,
    required this.sortOrder,
    required this.createdAtMillis,
    required this.updatedAtMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['trip_id'] = Variable<int>(tripId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['is_required'] = Variable<bool>(isRequired);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at_millis'] = Variable<int>(createdAtMillis);
    map['updated_at_millis'] = Variable<int>(updatedAtMillis);
    return map;
  }

  TripPackingItemsCompanion toCompanion(bool nullToAbsent) {
    return TripPackingItemsCompanion(
      id: Value(id),
      tripId: Value(tripId),
      name: Value(name),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      isRequired: Value(isRequired),
      sortOrder: Value(sortOrder),
      createdAtMillis: Value(createdAtMillis),
      updatedAtMillis: Value(updatedAtMillis),
    );
  }

  factory TripPackingItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TripPackingItem(
      id: serializer.fromJson<int>(json['id']),
      tripId: serializer.fromJson<int>(json['tripId']),
      name: serializer.fromJson<String>(json['name']),
      note: serializer.fromJson<String?>(json['note']),
      isRequired: serializer.fromJson<bool>(json['isRequired']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAtMillis: serializer.fromJson<int>(json['createdAtMillis']),
      updatedAtMillis: serializer.fromJson<int>(json['updatedAtMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tripId': serializer.toJson<int>(tripId),
      'name': serializer.toJson<String>(name),
      'note': serializer.toJson<String?>(note),
      'isRequired': serializer.toJson<bool>(isRequired),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAtMillis': serializer.toJson<int>(createdAtMillis),
      'updatedAtMillis': serializer.toJson<int>(updatedAtMillis),
    };
  }

  TripPackingItem copyWith({
    int? id,
    int? tripId,
    String? name,
    Value<String?> note = const Value.absent(),
    bool? isRequired,
    int? sortOrder,
    int? createdAtMillis,
    int? updatedAtMillis,
  }) => TripPackingItem(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    name: name ?? this.name,
    note: note.present ? note.value : this.note,
    isRequired: isRequired ?? this.isRequired,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAtMillis: createdAtMillis ?? this.createdAtMillis,
    updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
  );
  TripPackingItem copyWithCompanion(TripPackingItemsCompanion data) {
    return TripPackingItem(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      name: data.name.present ? data.name.value : this.name,
      note: data.note.present ? data.note.value : this.note,
      isRequired: data.isRequired.present
          ? data.isRequired.value
          : this.isRequired,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAtMillis: data.createdAtMillis.present
          ? data.createdAtMillis.value
          : this.createdAtMillis,
      updatedAtMillis: data.updatedAtMillis.present
          ? data.updatedAtMillis.value
          : this.updatedAtMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TripPackingItem(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('name: $name, ')
          ..write('note: $note, ')
          ..write('isRequired: $isRequired, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAtMillis: $createdAtMillis, ')
          ..write('updatedAtMillis: $updatedAtMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tripId,
    name,
    note,
    isRequired,
    sortOrder,
    createdAtMillis,
    updatedAtMillis,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TripPackingItem &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.name == this.name &&
          other.note == this.note &&
          other.isRequired == this.isRequired &&
          other.sortOrder == this.sortOrder &&
          other.createdAtMillis == this.createdAtMillis &&
          other.updatedAtMillis == this.updatedAtMillis);
}

class TripPackingItemsCompanion extends UpdateCompanion<TripPackingItem> {
  final Value<int> id;
  final Value<int> tripId;
  final Value<String> name;
  final Value<String?> note;
  final Value<bool> isRequired;
  final Value<int> sortOrder;
  final Value<int> createdAtMillis;
  final Value<int> updatedAtMillis;
  const TripPackingItemsCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.name = const Value.absent(),
    this.note = const Value.absent(),
    this.isRequired = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAtMillis = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
  });
  TripPackingItemsCompanion.insert({
    this.id = const Value.absent(),
    required int tripId,
    required String name,
    this.note = const Value.absent(),
    this.isRequired = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required int createdAtMillis,
    required int updatedAtMillis,
  }) : tripId = Value(tripId),
       name = Value(name),
       createdAtMillis = Value(createdAtMillis),
       updatedAtMillis = Value(updatedAtMillis);
  static Insertable<TripPackingItem> custom({
    Expression<int>? id,
    Expression<int>? tripId,
    Expression<String>? name,
    Expression<String>? note,
    Expression<bool>? isRequired,
    Expression<int>? sortOrder,
    Expression<int>? createdAtMillis,
    Expression<int>? updatedAtMillis,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (name != null) 'name': name,
      if (note != null) 'note': note,
      if (isRequired != null) 'is_required': isRequired,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAtMillis != null) 'created_at_millis': createdAtMillis,
      if (updatedAtMillis != null) 'updated_at_millis': updatedAtMillis,
    });
  }

  TripPackingItemsCompanion copyWith({
    Value<int>? id,
    Value<int>? tripId,
    Value<String>? name,
    Value<String?>? note,
    Value<bool>? isRequired,
    Value<int>? sortOrder,
    Value<int>? createdAtMillis,
    Value<int>? updatedAtMillis,
  }) {
    return TripPackingItemsCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      name: name ?? this.name,
      note: note ?? this.note,
      isRequired: isRequired ?? this.isRequired,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAtMillis: createdAtMillis ?? this.createdAtMillis,
      updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<int>(tripId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (isRequired.present) {
      map['is_required'] = Variable<bool>(isRequired.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAtMillis.present) {
      map['created_at_millis'] = Variable<int>(createdAtMillis.value);
    }
    if (updatedAtMillis.present) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TripPackingItemsCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('name: $name, ')
          ..write('note: $note, ')
          ..write('isRequired: $isRequired, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAtMillis: $createdAtMillis, ')
          ..write('updatedAtMillis: $updatedAtMillis')
          ..write(')'))
        .toString();
  }
}

class $TripChecklistItemsTable extends TripChecklistItems
    with TableInfo<$TripChecklistItemsTable, TripChecklistItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TripChecklistItemsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<int> tripId = GeneratedColumn<int>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES trips (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _packingItemIdMeta = const VerificationMeta(
    'packingItemId',
  );
  @override
  late final GeneratedColumn<int> packingItemId = GeneratedColumn<int>(
    'packing_item_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dayIndexMeta = const VerificationMeta(
    'dayIndex',
  );
  @override
  late final GeneratedColumn<int> dayIndex = GeneratedColumn<int>(
    'day_index',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCheckedMeta = const VerificationMeta(
    'isChecked',
  );
  @override
  late final GeneratedColumn<bool> isChecked = GeneratedColumn<bool>(
    'is_checked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_checked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _remindAtMillisMeta = const VerificationMeta(
    'remindAtMillis',
  );
  @override
  late final GeneratedColumn<int> remindAtMillis = GeneratedColumn<int>(
    'remind_at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _useDefaultReminderMeta =
      const VerificationMeta('useDefaultReminder');
  @override
  late final GeneratedColumn<bool> useDefaultReminder = GeneratedColumn<bool>(
    'use_default_reminder',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("use_default_reminder" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMillisMeta = const VerificationMeta(
    'createdAtMillis',
  );
  @override
  late final GeneratedColumn<int> createdAtMillis = GeneratedColumn<int>(
    'created_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMillisMeta = const VerificationMeta(
    'updatedAtMillis',
  );
  @override
  late final GeneratedColumn<int> updatedAtMillis = GeneratedColumn<int>(
    'updated_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    packingItemId,
    title,
    dayIndex,
    isChecked,
    remindAtMillis,
    useDefaultReminder,
    createdAtMillis,
    updatedAtMillis,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trip_checklist_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<TripChecklistItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('packing_item_id')) {
      context.handle(
        _packingItemIdMeta,
        packingItemId.isAcceptableOrUnknown(
          data['packing_item_id']!,
          _packingItemIdMeta,
        ),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('day_index')) {
      context.handle(
        _dayIndexMeta,
        dayIndex.isAcceptableOrUnknown(data['day_index']!, _dayIndexMeta),
      );
    }
    if (data.containsKey('is_checked')) {
      context.handle(
        _isCheckedMeta,
        isChecked.isAcceptableOrUnknown(data['is_checked']!, _isCheckedMeta),
      );
    }
    if (data.containsKey('remind_at_millis')) {
      context.handle(
        _remindAtMillisMeta,
        remindAtMillis.isAcceptableOrUnknown(
          data['remind_at_millis']!,
          _remindAtMillisMeta,
        ),
      );
    }
    if (data.containsKey('use_default_reminder')) {
      context.handle(
        _useDefaultReminderMeta,
        useDefaultReminder.isAcceptableOrUnknown(
          data['use_default_reminder']!,
          _useDefaultReminderMeta,
        ),
      );
    }
    if (data.containsKey('created_at_millis')) {
      context.handle(
        _createdAtMillisMeta,
        createdAtMillis.isAcceptableOrUnknown(
          data['created_at_millis']!,
          _createdAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtMillisMeta);
    }
    if (data.containsKey('updated_at_millis')) {
      context.handle(
        _updatedAtMillisMeta,
        updatedAtMillis.isAcceptableOrUnknown(
          data['updated_at_millis']!,
          _updatedAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMillisMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TripChecklistItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TripChecklistItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}trip_id'],
      )!,
      packingItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}packing_item_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      dayIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_index'],
      ),
      isChecked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_checked'],
      )!,
      remindAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}remind_at_millis'],
      ),
      useDefaultReminder: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}use_default_reminder'],
      )!,
      createdAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_millis'],
      )!,
      updatedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_millis'],
      )!,
    );
  }

  @override
  $TripChecklistItemsTable createAlias(String alias) {
    return $TripChecklistItemsTable(attachedDatabase, alias);
  }
}

class TripChecklistItem extends DataClass
    implements Insertable<TripChecklistItem> {
  final int id;
  final int tripId;
  final int? packingItemId;
  final String title;
  final int? dayIndex;
  final bool isChecked;
  final int? remindAtMillis;
  final bool useDefaultReminder;
  final int createdAtMillis;
  final int updatedAtMillis;
  const TripChecklistItem({
    required this.id,
    required this.tripId,
    this.packingItemId,
    required this.title,
    this.dayIndex,
    required this.isChecked,
    this.remindAtMillis,
    required this.useDefaultReminder,
    required this.createdAtMillis,
    required this.updatedAtMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['trip_id'] = Variable<int>(tripId);
    if (!nullToAbsent || packingItemId != null) {
      map['packing_item_id'] = Variable<int>(packingItemId);
    }
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || dayIndex != null) {
      map['day_index'] = Variable<int>(dayIndex);
    }
    map['is_checked'] = Variable<bool>(isChecked);
    if (!nullToAbsent || remindAtMillis != null) {
      map['remind_at_millis'] = Variable<int>(remindAtMillis);
    }
    map['use_default_reminder'] = Variable<bool>(useDefaultReminder);
    map['created_at_millis'] = Variable<int>(createdAtMillis);
    map['updated_at_millis'] = Variable<int>(updatedAtMillis);
    return map;
  }

  TripChecklistItemsCompanion toCompanion(bool nullToAbsent) {
    return TripChecklistItemsCompanion(
      id: Value(id),
      tripId: Value(tripId),
      packingItemId: packingItemId == null && nullToAbsent
          ? const Value.absent()
          : Value(packingItemId),
      title: Value(title),
      dayIndex: dayIndex == null && nullToAbsent
          ? const Value.absent()
          : Value(dayIndex),
      isChecked: Value(isChecked),
      remindAtMillis: remindAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(remindAtMillis),
      useDefaultReminder: Value(useDefaultReminder),
      createdAtMillis: Value(createdAtMillis),
      updatedAtMillis: Value(updatedAtMillis),
    );
  }

  factory TripChecklistItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TripChecklistItem(
      id: serializer.fromJson<int>(json['id']),
      tripId: serializer.fromJson<int>(json['tripId']),
      packingItemId: serializer.fromJson<int?>(json['packingItemId']),
      title: serializer.fromJson<String>(json['title']),
      dayIndex: serializer.fromJson<int?>(json['dayIndex']),
      isChecked: serializer.fromJson<bool>(json['isChecked']),
      remindAtMillis: serializer.fromJson<int?>(json['remindAtMillis']),
      useDefaultReminder: serializer.fromJson<bool>(json['useDefaultReminder']),
      createdAtMillis: serializer.fromJson<int>(json['createdAtMillis']),
      updatedAtMillis: serializer.fromJson<int>(json['updatedAtMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tripId': serializer.toJson<int>(tripId),
      'packingItemId': serializer.toJson<int?>(packingItemId),
      'title': serializer.toJson<String>(title),
      'dayIndex': serializer.toJson<int?>(dayIndex),
      'isChecked': serializer.toJson<bool>(isChecked),
      'remindAtMillis': serializer.toJson<int?>(remindAtMillis),
      'useDefaultReminder': serializer.toJson<bool>(useDefaultReminder),
      'createdAtMillis': serializer.toJson<int>(createdAtMillis),
      'updatedAtMillis': serializer.toJson<int>(updatedAtMillis),
    };
  }

  TripChecklistItem copyWith({
    int? id,
    int? tripId,
    Value<int?> packingItemId = const Value.absent(),
    String? title,
    Value<int?> dayIndex = const Value.absent(),
    bool? isChecked,
    Value<int?> remindAtMillis = const Value.absent(),
    bool? useDefaultReminder,
    int? createdAtMillis,
    int? updatedAtMillis,
  }) => TripChecklistItem(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    packingItemId: packingItemId.present
        ? packingItemId.value
        : this.packingItemId,
    title: title ?? this.title,
    dayIndex: dayIndex.present ? dayIndex.value : this.dayIndex,
    isChecked: isChecked ?? this.isChecked,
    remindAtMillis: remindAtMillis.present
        ? remindAtMillis.value
        : this.remindAtMillis,
    useDefaultReminder: useDefaultReminder ?? this.useDefaultReminder,
    createdAtMillis: createdAtMillis ?? this.createdAtMillis,
    updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
  );
  TripChecklistItem copyWithCompanion(TripChecklistItemsCompanion data) {
    return TripChecklistItem(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      packingItemId: data.packingItemId.present
          ? data.packingItemId.value
          : this.packingItemId,
      title: data.title.present ? data.title.value : this.title,
      dayIndex: data.dayIndex.present ? data.dayIndex.value : this.dayIndex,
      isChecked: data.isChecked.present ? data.isChecked.value : this.isChecked,
      remindAtMillis: data.remindAtMillis.present
          ? data.remindAtMillis.value
          : this.remindAtMillis,
      useDefaultReminder: data.useDefaultReminder.present
          ? data.useDefaultReminder.value
          : this.useDefaultReminder,
      createdAtMillis: data.createdAtMillis.present
          ? data.createdAtMillis.value
          : this.createdAtMillis,
      updatedAtMillis: data.updatedAtMillis.present
          ? data.updatedAtMillis.value
          : this.updatedAtMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TripChecklistItem(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('packingItemId: $packingItemId, ')
          ..write('title: $title, ')
          ..write('dayIndex: $dayIndex, ')
          ..write('isChecked: $isChecked, ')
          ..write('remindAtMillis: $remindAtMillis, ')
          ..write('useDefaultReminder: $useDefaultReminder, ')
          ..write('createdAtMillis: $createdAtMillis, ')
          ..write('updatedAtMillis: $updatedAtMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tripId,
    packingItemId,
    title,
    dayIndex,
    isChecked,
    remindAtMillis,
    useDefaultReminder,
    createdAtMillis,
    updatedAtMillis,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TripChecklistItem &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.packingItemId == this.packingItemId &&
          other.title == this.title &&
          other.dayIndex == this.dayIndex &&
          other.isChecked == this.isChecked &&
          other.remindAtMillis == this.remindAtMillis &&
          other.useDefaultReminder == this.useDefaultReminder &&
          other.createdAtMillis == this.createdAtMillis &&
          other.updatedAtMillis == this.updatedAtMillis);
}

class TripChecklistItemsCompanion extends UpdateCompanion<TripChecklistItem> {
  final Value<int> id;
  final Value<int> tripId;
  final Value<int?> packingItemId;
  final Value<String> title;
  final Value<int?> dayIndex;
  final Value<bool> isChecked;
  final Value<int?> remindAtMillis;
  final Value<bool> useDefaultReminder;
  final Value<int> createdAtMillis;
  final Value<int> updatedAtMillis;
  const TripChecklistItemsCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.packingItemId = const Value.absent(),
    this.title = const Value.absent(),
    this.dayIndex = const Value.absent(),
    this.isChecked = const Value.absent(),
    this.remindAtMillis = const Value.absent(),
    this.useDefaultReminder = const Value.absent(),
    this.createdAtMillis = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
  });
  TripChecklistItemsCompanion.insert({
    this.id = const Value.absent(),
    required int tripId,
    this.packingItemId = const Value.absent(),
    required String title,
    this.dayIndex = const Value.absent(),
    this.isChecked = const Value.absent(),
    this.remindAtMillis = const Value.absent(),
    this.useDefaultReminder = const Value.absent(),
    required int createdAtMillis,
    required int updatedAtMillis,
  }) : tripId = Value(tripId),
       title = Value(title),
       createdAtMillis = Value(createdAtMillis),
       updatedAtMillis = Value(updatedAtMillis);
  static Insertable<TripChecklistItem> custom({
    Expression<int>? id,
    Expression<int>? tripId,
    Expression<int>? packingItemId,
    Expression<String>? title,
    Expression<int>? dayIndex,
    Expression<bool>? isChecked,
    Expression<int>? remindAtMillis,
    Expression<bool>? useDefaultReminder,
    Expression<int>? createdAtMillis,
    Expression<int>? updatedAtMillis,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (packingItemId != null) 'packing_item_id': packingItemId,
      if (title != null) 'title': title,
      if (dayIndex != null) 'day_index': dayIndex,
      if (isChecked != null) 'is_checked': isChecked,
      if (remindAtMillis != null) 'remind_at_millis': remindAtMillis,
      if (useDefaultReminder != null)
        'use_default_reminder': useDefaultReminder,
      if (createdAtMillis != null) 'created_at_millis': createdAtMillis,
      if (updatedAtMillis != null) 'updated_at_millis': updatedAtMillis,
    });
  }

  TripChecklistItemsCompanion copyWith({
    Value<int>? id,
    Value<int>? tripId,
    Value<int?>? packingItemId,
    Value<String>? title,
    Value<int?>? dayIndex,
    Value<bool>? isChecked,
    Value<int?>? remindAtMillis,
    Value<bool>? useDefaultReminder,
    Value<int>? createdAtMillis,
    Value<int>? updatedAtMillis,
  }) {
    return TripChecklistItemsCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      packingItemId: packingItemId ?? this.packingItemId,
      title: title ?? this.title,
      dayIndex: dayIndex ?? this.dayIndex,
      isChecked: isChecked ?? this.isChecked,
      remindAtMillis: remindAtMillis ?? this.remindAtMillis,
      useDefaultReminder: useDefaultReminder ?? this.useDefaultReminder,
      createdAtMillis: createdAtMillis ?? this.createdAtMillis,
      updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<int>(tripId.value);
    }
    if (packingItemId.present) {
      map['packing_item_id'] = Variable<int>(packingItemId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (dayIndex.present) {
      map['day_index'] = Variable<int>(dayIndex.value);
    }
    if (isChecked.present) {
      map['is_checked'] = Variable<bool>(isChecked.value);
    }
    if (remindAtMillis.present) {
      map['remind_at_millis'] = Variable<int>(remindAtMillis.value);
    }
    if (useDefaultReminder.present) {
      map['use_default_reminder'] = Variable<bool>(useDefaultReminder.value);
    }
    if (createdAtMillis.present) {
      map['created_at_millis'] = Variable<int>(createdAtMillis.value);
    }
    if (updatedAtMillis.present) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TripChecklistItemsCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('packingItemId: $packingItemId, ')
          ..write('title: $title, ')
          ..write('dayIndex: $dayIndex, ')
          ..write('isChecked: $isChecked, ')
          ..write('remindAtMillis: $remindAtMillis, ')
          ..write('useDefaultReminder: $useDefaultReminder, ')
          ..write('createdAtMillis: $createdAtMillis, ')
          ..write('updatedAtMillis: $updatedAtMillis')
          ..write(')'))
        .toString();
  }
}

class $TripPlanDaysTable extends TripPlanDays
    with TableInfo<$TripPlanDaysTable, TripPlanDay> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TripPlanDaysTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clientUuidMeta = const VerificationMeta(
    'clientUuid',
  );
  @override
  late final GeneratedColumn<String> clientUuid = GeneratedColumn<String>(
    'client_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<int> tripId = GeneratedColumn<int>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES trips (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dayIndexMeta = const VerificationMeta(
    'dayIndex',
  );
  @override
  late final GeneratedColumn<int> dayIndex = GeneratedColumn<int>(
    'day_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _planTextMeta = const VerificationMeta(
    'planText',
  );
  @override
  late final GeneratedColumn<String> planText = GeneratedColumn<String>(
    'plan_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _travelModeMeta = const VerificationMeta(
    'travelMode',
  );
  @override
  late final GeneratedColumn<String> travelMode = GeneratedColumn<String>(
    'travel_mode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMillisMeta = const VerificationMeta(
    'updatedAtMillis',
  );
  @override
  late final GeneratedColumn<int> updatedAtMillis = GeneratedColumn<int>(
    'updated_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMillisMeta = const VerificationMeta(
    'deletedAtMillis',
  );
  @override
  late final GeneratedColumn<int> deletedAtMillis = GeneratedColumn<int>(
    'deleted_at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncId,
    clientUuid,
    tripId,
    dayIndex,
    planText,
    travelMode,
    updatedAtMillis,
    deletedAtMillis,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trip_plan_days';
  @override
  VerificationContext validateIntegrity(
    Insertable<TripPlanDay> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    }
    if (data.containsKey('client_uuid')) {
      context.handle(
        _clientUuidMeta,
        clientUuid.isAcceptableOrUnknown(data['client_uuid']!, _clientUuidMeta),
      );
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('day_index')) {
      context.handle(
        _dayIndexMeta,
        dayIndex.isAcceptableOrUnknown(data['day_index']!, _dayIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_dayIndexMeta);
    }
    if (data.containsKey('plan_text')) {
      context.handle(
        _planTextMeta,
        planText.isAcceptableOrUnknown(data['plan_text']!, _planTextMeta),
      );
    }
    if (data.containsKey('travel_mode')) {
      context.handle(
        _travelModeMeta,
        travelMode.isAcceptableOrUnknown(data['travel_mode']!, _travelModeMeta),
      );
    }
    if (data.containsKey('updated_at_millis')) {
      context.handle(
        _updatedAtMillisMeta,
        updatedAtMillis.isAcceptableOrUnknown(
          data['updated_at_millis']!,
          _updatedAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMillisMeta);
    }
    if (data.containsKey('deleted_at_millis')) {
      context.handle(
        _deletedAtMillisMeta,
        deletedAtMillis.isAcceptableOrUnknown(
          data['deleted_at_millis']!,
          _deletedAtMillisMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TripPlanDay map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TripPlanDay(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      ),
      clientUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_uuid'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}trip_id'],
      )!,
      dayIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_index'],
      )!,
      planText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_text'],
      ),
      travelMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}travel_mode'],
      ),
      updatedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_millis'],
      )!,
      deletedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at_millis'],
      ),
    );
  }

  @override
  $TripPlanDaysTable createAlias(String alias) {
    return $TripPlanDaysTable(attachedDatabase, alias);
  }
}

class TripPlanDay extends DataClass implements Insertable<TripPlanDay> {
  final int id;
  final String? syncId;
  final String clientUuid;
  final int tripId;
  final int dayIndex;
  final String? planText;

  /// Legacy per-day field; unused in UI — prefer [Trips.planOutboundTravelMode] / [Trips.planReturnTravelMode].
  final String? travelMode;
  final int updatedAtMillis;
  final int? deletedAtMillis;
  const TripPlanDay({
    required this.id,
    this.syncId,
    required this.clientUuid,
    required this.tripId,
    required this.dayIndex,
    this.planText,
    this.travelMode,
    required this.updatedAtMillis,
    this.deletedAtMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || syncId != null) {
      map['sync_id'] = Variable<String>(syncId);
    }
    map['client_uuid'] = Variable<String>(clientUuid);
    map['trip_id'] = Variable<int>(tripId);
    map['day_index'] = Variable<int>(dayIndex);
    if (!nullToAbsent || planText != null) {
      map['plan_text'] = Variable<String>(planText);
    }
    if (!nullToAbsent || travelMode != null) {
      map['travel_mode'] = Variable<String>(travelMode);
    }
    map['updated_at_millis'] = Variable<int>(updatedAtMillis);
    if (!nullToAbsent || deletedAtMillis != null) {
      map['deleted_at_millis'] = Variable<int>(deletedAtMillis);
    }
    return map;
  }

  TripPlanDaysCompanion toCompanion(bool nullToAbsent) {
    return TripPlanDaysCompanion(
      id: Value(id),
      syncId: syncId == null && nullToAbsent
          ? const Value.absent()
          : Value(syncId),
      clientUuid: Value(clientUuid),
      tripId: Value(tripId),
      dayIndex: Value(dayIndex),
      planText: planText == null && nullToAbsent
          ? const Value.absent()
          : Value(planText),
      travelMode: travelMode == null && nullToAbsent
          ? const Value.absent()
          : Value(travelMode),
      updatedAtMillis: Value(updatedAtMillis),
      deletedAtMillis: deletedAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAtMillis),
    );
  }

  factory TripPlanDay.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TripPlanDay(
      id: serializer.fromJson<int>(json['id']),
      syncId: serializer.fromJson<String?>(json['syncId']),
      clientUuid: serializer.fromJson<String>(json['clientUuid']),
      tripId: serializer.fromJson<int>(json['tripId']),
      dayIndex: serializer.fromJson<int>(json['dayIndex']),
      planText: serializer.fromJson<String?>(json['planText']),
      travelMode: serializer.fromJson<String?>(json['travelMode']),
      updatedAtMillis: serializer.fromJson<int>(json['updatedAtMillis']),
      deletedAtMillis: serializer.fromJson<int?>(json['deletedAtMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'syncId': serializer.toJson<String?>(syncId),
      'clientUuid': serializer.toJson<String>(clientUuid),
      'tripId': serializer.toJson<int>(tripId),
      'dayIndex': serializer.toJson<int>(dayIndex),
      'planText': serializer.toJson<String?>(planText),
      'travelMode': serializer.toJson<String?>(travelMode),
      'updatedAtMillis': serializer.toJson<int>(updatedAtMillis),
      'deletedAtMillis': serializer.toJson<int?>(deletedAtMillis),
    };
  }

  TripPlanDay copyWith({
    int? id,
    Value<String?> syncId = const Value.absent(),
    String? clientUuid,
    int? tripId,
    int? dayIndex,
    Value<String?> planText = const Value.absent(),
    Value<String?> travelMode = const Value.absent(),
    int? updatedAtMillis,
    Value<int?> deletedAtMillis = const Value.absent(),
  }) => TripPlanDay(
    id: id ?? this.id,
    syncId: syncId.present ? syncId.value : this.syncId,
    clientUuid: clientUuid ?? this.clientUuid,
    tripId: tripId ?? this.tripId,
    dayIndex: dayIndex ?? this.dayIndex,
    planText: planText.present ? planText.value : this.planText,
    travelMode: travelMode.present ? travelMode.value : this.travelMode,
    updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
    deletedAtMillis: deletedAtMillis.present
        ? deletedAtMillis.value
        : this.deletedAtMillis,
  );
  TripPlanDay copyWithCompanion(TripPlanDaysCompanion data) {
    return TripPlanDay(
      id: data.id.present ? data.id.value : this.id,
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      clientUuid: data.clientUuid.present
          ? data.clientUuid.value
          : this.clientUuid,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      dayIndex: data.dayIndex.present ? data.dayIndex.value : this.dayIndex,
      planText: data.planText.present ? data.planText.value : this.planText,
      travelMode: data.travelMode.present
          ? data.travelMode.value
          : this.travelMode,
      updatedAtMillis: data.updatedAtMillis.present
          ? data.updatedAtMillis.value
          : this.updatedAtMillis,
      deletedAtMillis: data.deletedAtMillis.present
          ? data.deletedAtMillis.value
          : this.deletedAtMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TripPlanDay(')
          ..write('id: $id, ')
          ..write('syncId: $syncId, ')
          ..write('clientUuid: $clientUuid, ')
          ..write('tripId: $tripId, ')
          ..write('dayIndex: $dayIndex, ')
          ..write('planText: $planText, ')
          ..write('travelMode: $travelMode, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('deletedAtMillis: $deletedAtMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncId,
    clientUuid,
    tripId,
    dayIndex,
    planText,
    travelMode,
    updatedAtMillis,
    deletedAtMillis,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TripPlanDay &&
          other.id == this.id &&
          other.syncId == this.syncId &&
          other.clientUuid == this.clientUuid &&
          other.tripId == this.tripId &&
          other.dayIndex == this.dayIndex &&
          other.planText == this.planText &&
          other.travelMode == this.travelMode &&
          other.updatedAtMillis == this.updatedAtMillis &&
          other.deletedAtMillis == this.deletedAtMillis);
}

class TripPlanDaysCompanion extends UpdateCompanion<TripPlanDay> {
  final Value<int> id;
  final Value<String?> syncId;
  final Value<String> clientUuid;
  final Value<int> tripId;
  final Value<int> dayIndex;
  final Value<String?> planText;
  final Value<String?> travelMode;
  final Value<int> updatedAtMillis;
  final Value<int?> deletedAtMillis;
  const TripPlanDaysCompanion({
    this.id = const Value.absent(),
    this.syncId = const Value.absent(),
    this.clientUuid = const Value.absent(),
    this.tripId = const Value.absent(),
    this.dayIndex = const Value.absent(),
    this.planText = const Value.absent(),
    this.travelMode = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.deletedAtMillis = const Value.absent(),
  });
  TripPlanDaysCompanion.insert({
    this.id = const Value.absent(),
    this.syncId = const Value.absent(),
    this.clientUuid = const Value.absent(),
    required int tripId,
    required int dayIndex,
    this.planText = const Value.absent(),
    this.travelMode = const Value.absent(),
    required int updatedAtMillis,
    this.deletedAtMillis = const Value.absent(),
  }) : tripId = Value(tripId),
       dayIndex = Value(dayIndex),
       updatedAtMillis = Value(updatedAtMillis);
  static Insertable<TripPlanDay> custom({
    Expression<int>? id,
    Expression<String>? syncId,
    Expression<String>? clientUuid,
    Expression<int>? tripId,
    Expression<int>? dayIndex,
    Expression<String>? planText,
    Expression<String>? travelMode,
    Expression<int>? updatedAtMillis,
    Expression<int>? deletedAtMillis,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncId != null) 'sync_id': syncId,
      if (clientUuid != null) 'client_uuid': clientUuid,
      if (tripId != null) 'trip_id': tripId,
      if (dayIndex != null) 'day_index': dayIndex,
      if (planText != null) 'plan_text': planText,
      if (travelMode != null) 'travel_mode': travelMode,
      if (updatedAtMillis != null) 'updated_at_millis': updatedAtMillis,
      if (deletedAtMillis != null) 'deleted_at_millis': deletedAtMillis,
    });
  }

  TripPlanDaysCompanion copyWith({
    Value<int>? id,
    Value<String?>? syncId,
    Value<String>? clientUuid,
    Value<int>? tripId,
    Value<int>? dayIndex,
    Value<String?>? planText,
    Value<String?>? travelMode,
    Value<int>? updatedAtMillis,
    Value<int?>? deletedAtMillis,
  }) {
    return TripPlanDaysCompanion(
      id: id ?? this.id,
      syncId: syncId ?? this.syncId,
      clientUuid: clientUuid ?? this.clientUuid,
      tripId: tripId ?? this.tripId,
      dayIndex: dayIndex ?? this.dayIndex,
      planText: planText ?? this.planText,
      travelMode: travelMode ?? this.travelMode,
      updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
      deletedAtMillis: deletedAtMillis ?? this.deletedAtMillis,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (clientUuid.present) {
      map['client_uuid'] = Variable<String>(clientUuid.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<int>(tripId.value);
    }
    if (dayIndex.present) {
      map['day_index'] = Variable<int>(dayIndex.value);
    }
    if (planText.present) {
      map['plan_text'] = Variable<String>(planText.value);
    }
    if (travelMode.present) {
      map['travel_mode'] = Variable<String>(travelMode.value);
    }
    if (updatedAtMillis.present) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis.value);
    }
    if (deletedAtMillis.present) {
      map['deleted_at_millis'] = Variable<int>(deletedAtMillis.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TripPlanDaysCompanion(')
          ..write('id: $id, ')
          ..write('syncId: $syncId, ')
          ..write('clientUuid: $clientUuid, ')
          ..write('tripId: $tripId, ')
          ..write('dayIndex: $dayIndex, ')
          ..write('planText: $planText, ')
          ..write('travelMode: $travelMode, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('deletedAtMillis: $deletedAtMillis')
          ..write(')'))
        .toString();
  }
}

class $TripPlanDayImagesTable extends TripPlanDayImages
    with TableInfo<$TripPlanDayImagesTable, TripPlanDayImage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TripPlanDayImagesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<int> tripId = GeneratedColumn<int>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES trips (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dayIndexMeta = const VerificationMeta(
    'dayIndex',
  );
  @override
  late final GeneratedColumn<int> dayIndex = GeneratedColumn<int>(
    'day_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localPathMeta = const VerificationMeta(
    'localPath',
  );
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
    'local_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMillisMeta = const VerificationMeta(
    'createdAtMillis',
  );
  @override
  late final GeneratedColumn<int> createdAtMillis = GeneratedColumn<int>(
    'created_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    dayIndex,
    localPath,
    sortOrder,
    createdAtMillis,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trip_plan_day_images';
  @override
  VerificationContext validateIntegrity(
    Insertable<TripPlanDayImage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('day_index')) {
      context.handle(
        _dayIndexMeta,
        dayIndex.isAcceptableOrUnknown(data['day_index']!, _dayIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_dayIndexMeta);
    }
    if (data.containsKey('local_path')) {
      context.handle(
        _localPathMeta,
        localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta),
      );
    } else if (isInserting) {
      context.missing(_localPathMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('created_at_millis')) {
      context.handle(
        _createdAtMillisMeta,
        createdAtMillis.isAcceptableOrUnknown(
          data['created_at_millis']!,
          _createdAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtMillisMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TripPlanDayImage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TripPlanDayImage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}trip_id'],
      )!,
      dayIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_index'],
      )!,
      localPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_path'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_millis'],
      )!,
    );
  }

  @override
  $TripPlanDayImagesTable createAlias(String alias) {
    return $TripPlanDayImagesTable(attachedDatabase, alias);
  }
}

class TripPlanDayImage extends DataClass
    implements Insertable<TripPlanDayImage> {
  final int id;
  final int tripId;
  final int dayIndex;
  final String localPath;
  final int sortOrder;
  final int createdAtMillis;
  const TripPlanDayImage({
    required this.id,
    required this.tripId,
    required this.dayIndex,
    required this.localPath,
    required this.sortOrder,
    required this.createdAtMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['trip_id'] = Variable<int>(tripId);
    map['day_index'] = Variable<int>(dayIndex);
    map['local_path'] = Variable<String>(localPath);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at_millis'] = Variable<int>(createdAtMillis);
    return map;
  }

  TripPlanDayImagesCompanion toCompanion(bool nullToAbsent) {
    return TripPlanDayImagesCompanion(
      id: Value(id),
      tripId: Value(tripId),
      dayIndex: Value(dayIndex),
      localPath: Value(localPath),
      sortOrder: Value(sortOrder),
      createdAtMillis: Value(createdAtMillis),
    );
  }

  factory TripPlanDayImage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TripPlanDayImage(
      id: serializer.fromJson<int>(json['id']),
      tripId: serializer.fromJson<int>(json['tripId']),
      dayIndex: serializer.fromJson<int>(json['dayIndex']),
      localPath: serializer.fromJson<String>(json['localPath']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAtMillis: serializer.fromJson<int>(json['createdAtMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tripId': serializer.toJson<int>(tripId),
      'dayIndex': serializer.toJson<int>(dayIndex),
      'localPath': serializer.toJson<String>(localPath),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAtMillis': serializer.toJson<int>(createdAtMillis),
    };
  }

  TripPlanDayImage copyWith({
    int? id,
    int? tripId,
    int? dayIndex,
    String? localPath,
    int? sortOrder,
    int? createdAtMillis,
  }) => TripPlanDayImage(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    dayIndex: dayIndex ?? this.dayIndex,
    localPath: localPath ?? this.localPath,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAtMillis: createdAtMillis ?? this.createdAtMillis,
  );
  TripPlanDayImage copyWithCompanion(TripPlanDayImagesCompanion data) {
    return TripPlanDayImage(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      dayIndex: data.dayIndex.present ? data.dayIndex.value : this.dayIndex,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAtMillis: data.createdAtMillis.present
          ? data.createdAtMillis.value
          : this.createdAtMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TripPlanDayImage(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('dayIndex: $dayIndex, ')
          ..write('localPath: $localPath, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAtMillis: $createdAtMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, tripId, dayIndex, localPath, sortOrder, createdAtMillis);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TripPlanDayImage &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.dayIndex == this.dayIndex &&
          other.localPath == this.localPath &&
          other.sortOrder == this.sortOrder &&
          other.createdAtMillis == this.createdAtMillis);
}

class TripPlanDayImagesCompanion extends UpdateCompanion<TripPlanDayImage> {
  final Value<int> id;
  final Value<int> tripId;
  final Value<int> dayIndex;
  final Value<String> localPath;
  final Value<int> sortOrder;
  final Value<int> createdAtMillis;
  const TripPlanDayImagesCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.dayIndex = const Value.absent(),
    this.localPath = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAtMillis = const Value.absent(),
  });
  TripPlanDayImagesCompanion.insert({
    this.id = const Value.absent(),
    required int tripId,
    required int dayIndex,
    required String localPath,
    this.sortOrder = const Value.absent(),
    required int createdAtMillis,
  }) : tripId = Value(tripId),
       dayIndex = Value(dayIndex),
       localPath = Value(localPath),
       createdAtMillis = Value(createdAtMillis);
  static Insertable<TripPlanDayImage> custom({
    Expression<int>? id,
    Expression<int>? tripId,
    Expression<int>? dayIndex,
    Expression<String>? localPath,
    Expression<int>? sortOrder,
    Expression<int>? createdAtMillis,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (dayIndex != null) 'day_index': dayIndex,
      if (localPath != null) 'local_path': localPath,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAtMillis != null) 'created_at_millis': createdAtMillis,
    });
  }

  TripPlanDayImagesCompanion copyWith({
    Value<int>? id,
    Value<int>? tripId,
    Value<int>? dayIndex,
    Value<String>? localPath,
    Value<int>? sortOrder,
    Value<int>? createdAtMillis,
  }) {
    return TripPlanDayImagesCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      dayIndex: dayIndex ?? this.dayIndex,
      localPath: localPath ?? this.localPath,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAtMillis: createdAtMillis ?? this.createdAtMillis,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<int>(tripId.value);
    }
    if (dayIndex.present) {
      map['day_index'] = Variable<int>(dayIndex.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAtMillis.present) {
      map['created_at_millis'] = Variable<int>(createdAtMillis.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TripPlanDayImagesCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('dayIndex: $dayIndex, ')
          ..write('localPath: $localPath, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAtMillis: $createdAtMillis')
          ..write(')'))
        .toString();
  }
}

class $TripPlanSettingsTable extends TripPlanSettings
    with TableInfo<$TripPlanSettingsTable, TripPlanSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TripPlanSettingsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<int> tripId = GeneratedColumn<int>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES trips (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _defaultReminderEnabledMeta =
      const VerificationMeta('defaultReminderEnabled');
  @override
  late final GeneratedColumn<bool> defaultReminderEnabled =
      GeneratedColumn<bool>(
        'default_reminder_enabled',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("default_reminder_enabled" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _defaultReminderHourMeta =
      const VerificationMeta('defaultReminderHour');
  @override
  late final GeneratedColumn<int> defaultReminderHour = GeneratedColumn<int>(
    'default_reminder_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(20),
  );
  static const VerificationMeta _defaultReminderMinuteMeta =
      const VerificationMeta('defaultReminderMinute');
  @override
  late final GeneratedColumn<int> defaultReminderMinute = GeneratedColumn<int>(
    'default_reminder_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _updatedAtMillisMeta = const VerificationMeta(
    'updatedAtMillis',
  );
  @override
  late final GeneratedColumn<int> updatedAtMillis = GeneratedColumn<int>(
    'updated_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncId,
    tripId,
    defaultReminderEnabled,
    defaultReminderHour,
    defaultReminderMinute,
    updatedAtMillis,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trip_plan_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<TripPlanSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('default_reminder_enabled')) {
      context.handle(
        _defaultReminderEnabledMeta,
        defaultReminderEnabled.isAcceptableOrUnknown(
          data['default_reminder_enabled']!,
          _defaultReminderEnabledMeta,
        ),
      );
    }
    if (data.containsKey('default_reminder_hour')) {
      context.handle(
        _defaultReminderHourMeta,
        defaultReminderHour.isAcceptableOrUnknown(
          data['default_reminder_hour']!,
          _defaultReminderHourMeta,
        ),
      );
    }
    if (data.containsKey('default_reminder_minute')) {
      context.handle(
        _defaultReminderMinuteMeta,
        defaultReminderMinute.isAcceptableOrUnknown(
          data['default_reminder_minute']!,
          _defaultReminderMinuteMeta,
        ),
      );
    }
    if (data.containsKey('updated_at_millis')) {
      context.handle(
        _updatedAtMillisMeta,
        updatedAtMillis.isAcceptableOrUnknown(
          data['updated_at_millis']!,
          _updatedAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMillisMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TripPlanSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TripPlanSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      ),
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}trip_id'],
      )!,
      defaultReminderEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}default_reminder_enabled'],
      )!,
      defaultReminderHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_reminder_hour'],
      )!,
      defaultReminderMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_reminder_minute'],
      )!,
      updatedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_millis'],
      )!,
    );
  }

  @override
  $TripPlanSettingsTable createAlias(String alias) {
    return $TripPlanSettingsTable(attachedDatabase, alias);
  }
}

class TripPlanSetting extends DataClass implements Insertable<TripPlanSetting> {
  final int id;
  final String? syncId;
  final int tripId;
  final bool defaultReminderEnabled;
  final int defaultReminderHour;
  final int defaultReminderMinute;
  final int updatedAtMillis;
  const TripPlanSetting({
    required this.id,
    this.syncId,
    required this.tripId,
    required this.defaultReminderEnabled,
    required this.defaultReminderHour,
    required this.defaultReminderMinute,
    required this.updatedAtMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || syncId != null) {
      map['sync_id'] = Variable<String>(syncId);
    }
    map['trip_id'] = Variable<int>(tripId);
    map['default_reminder_enabled'] = Variable<bool>(defaultReminderEnabled);
    map['default_reminder_hour'] = Variable<int>(defaultReminderHour);
    map['default_reminder_minute'] = Variable<int>(defaultReminderMinute);
    map['updated_at_millis'] = Variable<int>(updatedAtMillis);
    return map;
  }

  TripPlanSettingsCompanion toCompanion(bool nullToAbsent) {
    return TripPlanSettingsCompanion(
      id: Value(id),
      syncId: syncId == null && nullToAbsent
          ? const Value.absent()
          : Value(syncId),
      tripId: Value(tripId),
      defaultReminderEnabled: Value(defaultReminderEnabled),
      defaultReminderHour: Value(defaultReminderHour),
      defaultReminderMinute: Value(defaultReminderMinute),
      updatedAtMillis: Value(updatedAtMillis),
    );
  }

  factory TripPlanSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TripPlanSetting(
      id: serializer.fromJson<int>(json['id']),
      syncId: serializer.fromJson<String?>(json['syncId']),
      tripId: serializer.fromJson<int>(json['tripId']),
      defaultReminderEnabled: serializer.fromJson<bool>(
        json['defaultReminderEnabled'],
      ),
      defaultReminderHour: serializer.fromJson<int>(
        json['defaultReminderHour'],
      ),
      defaultReminderMinute: serializer.fromJson<int>(
        json['defaultReminderMinute'],
      ),
      updatedAtMillis: serializer.fromJson<int>(json['updatedAtMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'syncId': serializer.toJson<String?>(syncId),
      'tripId': serializer.toJson<int>(tripId),
      'defaultReminderEnabled': serializer.toJson<bool>(defaultReminderEnabled),
      'defaultReminderHour': serializer.toJson<int>(defaultReminderHour),
      'defaultReminderMinute': serializer.toJson<int>(defaultReminderMinute),
      'updatedAtMillis': serializer.toJson<int>(updatedAtMillis),
    };
  }

  TripPlanSetting copyWith({
    int? id,
    Value<String?> syncId = const Value.absent(),
    int? tripId,
    bool? defaultReminderEnabled,
    int? defaultReminderHour,
    int? defaultReminderMinute,
    int? updatedAtMillis,
  }) => TripPlanSetting(
    id: id ?? this.id,
    syncId: syncId.present ? syncId.value : this.syncId,
    tripId: tripId ?? this.tripId,
    defaultReminderEnabled:
        defaultReminderEnabled ?? this.defaultReminderEnabled,
    defaultReminderHour: defaultReminderHour ?? this.defaultReminderHour,
    defaultReminderMinute: defaultReminderMinute ?? this.defaultReminderMinute,
    updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
  );
  TripPlanSetting copyWithCompanion(TripPlanSettingsCompanion data) {
    return TripPlanSetting(
      id: data.id.present ? data.id.value : this.id,
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      defaultReminderEnabled: data.defaultReminderEnabled.present
          ? data.defaultReminderEnabled.value
          : this.defaultReminderEnabled,
      defaultReminderHour: data.defaultReminderHour.present
          ? data.defaultReminderHour.value
          : this.defaultReminderHour,
      defaultReminderMinute: data.defaultReminderMinute.present
          ? data.defaultReminderMinute.value
          : this.defaultReminderMinute,
      updatedAtMillis: data.updatedAtMillis.present
          ? data.updatedAtMillis.value
          : this.updatedAtMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TripPlanSetting(')
          ..write('id: $id, ')
          ..write('syncId: $syncId, ')
          ..write('tripId: $tripId, ')
          ..write('defaultReminderEnabled: $defaultReminderEnabled, ')
          ..write('defaultReminderHour: $defaultReminderHour, ')
          ..write('defaultReminderMinute: $defaultReminderMinute, ')
          ..write('updatedAtMillis: $updatedAtMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncId,
    tripId,
    defaultReminderEnabled,
    defaultReminderHour,
    defaultReminderMinute,
    updatedAtMillis,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TripPlanSetting &&
          other.id == this.id &&
          other.syncId == this.syncId &&
          other.tripId == this.tripId &&
          other.defaultReminderEnabled == this.defaultReminderEnabled &&
          other.defaultReminderHour == this.defaultReminderHour &&
          other.defaultReminderMinute == this.defaultReminderMinute &&
          other.updatedAtMillis == this.updatedAtMillis);
}

class TripPlanSettingsCompanion extends UpdateCompanion<TripPlanSetting> {
  final Value<int> id;
  final Value<String?> syncId;
  final Value<int> tripId;
  final Value<bool> defaultReminderEnabled;
  final Value<int> defaultReminderHour;
  final Value<int> defaultReminderMinute;
  final Value<int> updatedAtMillis;
  const TripPlanSettingsCompanion({
    this.id = const Value.absent(),
    this.syncId = const Value.absent(),
    this.tripId = const Value.absent(),
    this.defaultReminderEnabled = const Value.absent(),
    this.defaultReminderHour = const Value.absent(),
    this.defaultReminderMinute = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
  });
  TripPlanSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.syncId = const Value.absent(),
    required int tripId,
    this.defaultReminderEnabled = const Value.absent(),
    this.defaultReminderHour = const Value.absent(),
    this.defaultReminderMinute = const Value.absent(),
    required int updatedAtMillis,
  }) : tripId = Value(tripId),
       updatedAtMillis = Value(updatedAtMillis);
  static Insertable<TripPlanSetting> custom({
    Expression<int>? id,
    Expression<String>? syncId,
    Expression<int>? tripId,
    Expression<bool>? defaultReminderEnabled,
    Expression<int>? defaultReminderHour,
    Expression<int>? defaultReminderMinute,
    Expression<int>? updatedAtMillis,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncId != null) 'sync_id': syncId,
      if (tripId != null) 'trip_id': tripId,
      if (defaultReminderEnabled != null)
        'default_reminder_enabled': defaultReminderEnabled,
      if (defaultReminderHour != null)
        'default_reminder_hour': defaultReminderHour,
      if (defaultReminderMinute != null)
        'default_reminder_minute': defaultReminderMinute,
      if (updatedAtMillis != null) 'updated_at_millis': updatedAtMillis,
    });
  }

  TripPlanSettingsCompanion copyWith({
    Value<int>? id,
    Value<String?>? syncId,
    Value<int>? tripId,
    Value<bool>? defaultReminderEnabled,
    Value<int>? defaultReminderHour,
    Value<int>? defaultReminderMinute,
    Value<int>? updatedAtMillis,
  }) {
    return TripPlanSettingsCompanion(
      id: id ?? this.id,
      syncId: syncId ?? this.syncId,
      tripId: tripId ?? this.tripId,
      defaultReminderEnabled:
          defaultReminderEnabled ?? this.defaultReminderEnabled,
      defaultReminderHour: defaultReminderHour ?? this.defaultReminderHour,
      defaultReminderMinute:
          defaultReminderMinute ?? this.defaultReminderMinute,
      updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<int>(tripId.value);
    }
    if (defaultReminderEnabled.present) {
      map['default_reminder_enabled'] = Variable<bool>(
        defaultReminderEnabled.value,
      );
    }
    if (defaultReminderHour.present) {
      map['default_reminder_hour'] = Variable<int>(defaultReminderHour.value);
    }
    if (defaultReminderMinute.present) {
      map['default_reminder_minute'] = Variable<int>(
        defaultReminderMinute.value,
      );
    }
    if (updatedAtMillis.present) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TripPlanSettingsCompanion(')
          ..write('id: $id, ')
          ..write('syncId: $syncId, ')
          ..write('tripId: $tripId, ')
          ..write('defaultReminderEnabled: $defaultReminderEnabled, ')
          ..write('defaultReminderHour: $defaultReminderHour, ')
          ..write('defaultReminderMinute: $defaultReminderMinute, ')
          ..write('updatedAtMillis: $updatedAtMillis')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TripsTable trips = $TripsTable(this);
  late final $PersonsTable persons = $PersonsTable(this);
  late final $ExpensesTable expenses = $ExpensesTable(this);
  late final $ExpenseAllocationsTable expenseAllocations =
      $ExpenseAllocationsTable(this);
  late final $TripPackingItemsTable tripPackingItems = $TripPackingItemsTable(
    this,
  );
  late final $TripChecklistItemsTable tripChecklistItems =
      $TripChecklistItemsTable(this);
  late final $TripPlanDaysTable tripPlanDays = $TripPlanDaysTable(this);
  late final $TripPlanDayImagesTable tripPlanDayImages =
      $TripPlanDayImagesTable(this);
  late final $TripPlanSettingsTable tripPlanSettings = $TripPlanSettingsTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    trips,
    persons,
    expenses,
    expenseAllocations,
    tripPackingItems,
    tripChecklistItems,
    tripPlanDays,
    tripPlanDayImages,
    tripPlanSettings,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'trips',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('persons', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'trips',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('expenses', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'expenses',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('expense_allocations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'trips',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('trip_packing_items', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'trips',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('trip_checklist_items', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'trips',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('trip_plan_days', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'trips',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('trip_plan_day_images', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'trips',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('trip_plan_settings', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$TripsTableCreateCompanionBuilder =
    TripsCompanion Function({
      Value<int> id,
      Value<String?> syncId,
      required String clientUuid,
      required String name,
      required int startDateMillis,
      required int endDateMillis,
      Value<String> currency,
      Value<int?> totalBudgetMinor,
      Value<String?> planOutboundTravelMode,
      Value<String?> planReturnTravelMode,
      Value<int?> planOutboundAtMillis,
      Value<int?> planReturnAtMillis,
      Value<int> updatedAtMillis,
      Value<int?> deletedAtMillis,
      Value<int> tripSource,
    });
typedef $$TripsTableUpdateCompanionBuilder =
    TripsCompanion Function({
      Value<int> id,
      Value<String?> syncId,
      Value<String> clientUuid,
      Value<String> name,
      Value<int> startDateMillis,
      Value<int> endDateMillis,
      Value<String> currency,
      Value<int?> totalBudgetMinor,
      Value<String?> planOutboundTravelMode,
      Value<String?> planReturnTravelMode,
      Value<int?> planOutboundAtMillis,
      Value<int?> planReturnAtMillis,
      Value<int> updatedAtMillis,
      Value<int?> deletedAtMillis,
      Value<int> tripSource,
    });

final class $$TripsTableReferences
    extends BaseReferences<_$AppDatabase, $TripsTable, Trip> {
  $$TripsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PersonsTable, List<Person>> _personsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.persons,
    aliasName: $_aliasNameGenerator(db.trips.id, db.persons.tripId),
  );

  $$PersonsTableProcessedTableManager get personsRefs {
    final manager = $$PersonsTableTableManager(
      $_db,
      $_db.persons,
    ).filter((f) => f.tripId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_personsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ExpensesTable, List<Expense>> _expensesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.expenses,
    aliasName: $_aliasNameGenerator(db.trips.id, db.expenses.tripId),
  );

  $$ExpensesTableProcessedTableManager get expensesRefs {
    final manager = $$ExpensesTableTableManager(
      $_db,
      $_db.expenses,
    ).filter((f) => f.tripId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_expensesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TripPackingItemsTable, List<TripPackingItem>>
  _tripPackingItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.tripPackingItems,
    aliasName: $_aliasNameGenerator(db.trips.id, db.tripPackingItems.tripId),
  );

  $$TripPackingItemsTableProcessedTableManager get tripPackingItemsRefs {
    final manager = $$TripPackingItemsTableTableManager(
      $_db,
      $_db.tripPackingItems,
    ).filter((f) => f.tripId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _tripPackingItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TripChecklistItemsTable, List<TripChecklistItem>>
  _tripChecklistItemsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.tripChecklistItems,
        aliasName: $_aliasNameGenerator(
          db.trips.id,
          db.tripChecklistItems.tripId,
        ),
      );

  $$TripChecklistItemsTableProcessedTableManager get tripChecklistItemsRefs {
    final manager = $$TripChecklistItemsTableTableManager(
      $_db,
      $_db.tripChecklistItems,
    ).filter((f) => f.tripId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _tripChecklistItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TripPlanDaysTable, List<TripPlanDay>>
  _tripPlanDaysRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.tripPlanDays,
    aliasName: $_aliasNameGenerator(db.trips.id, db.tripPlanDays.tripId),
  );

  $$TripPlanDaysTableProcessedTableManager get tripPlanDaysRefs {
    final manager = $$TripPlanDaysTableTableManager(
      $_db,
      $_db.tripPlanDays,
    ).filter((f) => f.tripId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_tripPlanDaysRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TripPlanDayImagesTable, List<TripPlanDayImage>>
  _tripPlanDayImagesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.tripPlanDayImages,
        aliasName: $_aliasNameGenerator(
          db.trips.id,
          db.tripPlanDayImages.tripId,
        ),
      );

  $$TripPlanDayImagesTableProcessedTableManager get tripPlanDayImagesRefs {
    final manager = $$TripPlanDayImagesTableTableManager(
      $_db,
      $_db.tripPlanDayImages,
    ).filter((f) => f.tripId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _tripPlanDayImagesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TripPlanSettingsTable, List<TripPlanSetting>>
  _tripPlanSettingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.tripPlanSettings,
    aliasName: $_aliasNameGenerator(db.trips.id, db.tripPlanSettings.tripId),
  );

  $$TripPlanSettingsTableProcessedTableManager get tripPlanSettingsRefs {
    final manager = $$TripPlanSettingsTableTableManager(
      $_db,
      $_db.tripPlanSettings,
    ).filter((f) => f.tripId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _tripPlanSettingsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TripsTableFilterComposer extends Composer<_$AppDatabase, $TripsTable> {
  $$TripsTableFilterComposer({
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

  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startDateMillis => $composableBuilder(
    column: $table.startDateMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endDateMillis => $composableBuilder(
    column: $table.endDateMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalBudgetMinor => $composableBuilder(
    column: $table.totalBudgetMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planOutboundTravelMode => $composableBuilder(
    column: $table.planOutboundTravelMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planReturnTravelMode => $composableBuilder(
    column: $table.planReturnTravelMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get planOutboundAtMillis => $composableBuilder(
    column: $table.planOutboundAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get planReturnAtMillis => $composableBuilder(
    column: $table.planReturnAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAtMillis => $composableBuilder(
    column: $table.deletedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tripSource => $composableBuilder(
    column: $table.tripSource,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> personsRefs(
    Expression<bool> Function($$PersonsTableFilterComposer f) f,
  ) {
    final $$PersonsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.persons,
      getReferencedColumn: (t) => t.tripId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonsTableFilterComposer(
            $db: $db,
            $table: $db.persons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> expensesRefs(
    Expression<bool> Function($$ExpensesTableFilterComposer f) f,
  ) {
    final $$ExpensesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expenses,
      getReferencedColumn: (t) => t.tripId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpensesTableFilterComposer(
            $db: $db,
            $table: $db.expenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tripPackingItemsRefs(
    Expression<bool> Function($$TripPackingItemsTableFilterComposer f) f,
  ) {
    final $$TripPackingItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tripPackingItems,
      getReferencedColumn: (t) => t.tripId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripPackingItemsTableFilterComposer(
            $db: $db,
            $table: $db.tripPackingItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tripChecklistItemsRefs(
    Expression<bool> Function($$TripChecklistItemsTableFilterComposer f) f,
  ) {
    final $$TripChecklistItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tripChecklistItems,
      getReferencedColumn: (t) => t.tripId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripChecklistItemsTableFilterComposer(
            $db: $db,
            $table: $db.tripChecklistItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tripPlanDaysRefs(
    Expression<bool> Function($$TripPlanDaysTableFilterComposer f) f,
  ) {
    final $$TripPlanDaysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tripPlanDays,
      getReferencedColumn: (t) => t.tripId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripPlanDaysTableFilterComposer(
            $db: $db,
            $table: $db.tripPlanDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tripPlanDayImagesRefs(
    Expression<bool> Function($$TripPlanDayImagesTableFilterComposer f) f,
  ) {
    final $$TripPlanDayImagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tripPlanDayImages,
      getReferencedColumn: (t) => t.tripId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripPlanDayImagesTableFilterComposer(
            $db: $db,
            $table: $db.tripPlanDayImages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tripPlanSettingsRefs(
    Expression<bool> Function($$TripPlanSettingsTableFilterComposer f) f,
  ) {
    final $$TripPlanSettingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tripPlanSettings,
      getReferencedColumn: (t) => t.tripId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripPlanSettingsTableFilterComposer(
            $db: $db,
            $table: $db.tripPlanSettings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TripsTableOrderingComposer
    extends Composer<_$AppDatabase, $TripsTable> {
  $$TripsTableOrderingComposer({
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

  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startDateMillis => $composableBuilder(
    column: $table.startDateMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endDateMillis => $composableBuilder(
    column: $table.endDateMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalBudgetMinor => $composableBuilder(
    column: $table.totalBudgetMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planOutboundTravelMode => $composableBuilder(
    column: $table.planOutboundTravelMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planReturnTravelMode => $composableBuilder(
    column: $table.planReturnTravelMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get planOutboundAtMillis => $composableBuilder(
    column: $table.planOutboundAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get planReturnAtMillis => $composableBuilder(
    column: $table.planReturnAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAtMillis => $composableBuilder(
    column: $table.deletedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tripSource => $composableBuilder(
    column: $table.tripSource,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TripsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TripsTable> {
  $$TripsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get startDateMillis => $composableBuilder(
    column: $table.startDateMillis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endDateMillis => $composableBuilder(
    column: $table.endDateMillis,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<int> get totalBudgetMinor => $composableBuilder(
    column: $table.totalBudgetMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get planOutboundTravelMode => $composableBuilder(
    column: $table.planOutboundTravelMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get planReturnTravelMode => $composableBuilder(
    column: $table.planReturnTravelMode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get planOutboundAtMillis => $composableBuilder(
    column: $table.planOutboundAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get planReturnAtMillis => $composableBuilder(
    column: $table.planReturnAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAtMillis => $composableBuilder(
    column: $table.deletedAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tripSource => $composableBuilder(
    column: $table.tripSource,
    builder: (column) => column,
  );

  Expression<T> personsRefs<T extends Object>(
    Expression<T> Function($$PersonsTableAnnotationComposer a) f,
  ) {
    final $$PersonsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.persons,
      getReferencedColumn: (t) => t.tripId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonsTableAnnotationComposer(
            $db: $db,
            $table: $db.persons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> expensesRefs<T extends Object>(
    Expression<T> Function($$ExpensesTableAnnotationComposer a) f,
  ) {
    final $$ExpensesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expenses,
      getReferencedColumn: (t) => t.tripId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpensesTableAnnotationComposer(
            $db: $db,
            $table: $db.expenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> tripPackingItemsRefs<T extends Object>(
    Expression<T> Function($$TripPackingItemsTableAnnotationComposer a) f,
  ) {
    final $$TripPackingItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tripPackingItems,
      getReferencedColumn: (t) => t.tripId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripPackingItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.tripPackingItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> tripChecklistItemsRefs<T extends Object>(
    Expression<T> Function($$TripChecklistItemsTableAnnotationComposer a) f,
  ) {
    final $$TripChecklistItemsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.tripChecklistItems,
          getReferencedColumn: (t) => t.tripId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TripChecklistItemsTableAnnotationComposer(
                $db: $db,
                $table: $db.tripChecklistItems,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> tripPlanDaysRefs<T extends Object>(
    Expression<T> Function($$TripPlanDaysTableAnnotationComposer a) f,
  ) {
    final $$TripPlanDaysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tripPlanDays,
      getReferencedColumn: (t) => t.tripId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripPlanDaysTableAnnotationComposer(
            $db: $db,
            $table: $db.tripPlanDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> tripPlanDayImagesRefs<T extends Object>(
    Expression<T> Function($$TripPlanDayImagesTableAnnotationComposer a) f,
  ) {
    final $$TripPlanDayImagesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.tripPlanDayImages,
          getReferencedColumn: (t) => t.tripId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TripPlanDayImagesTableAnnotationComposer(
                $db: $db,
                $table: $db.tripPlanDayImages,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> tripPlanSettingsRefs<T extends Object>(
    Expression<T> Function($$TripPlanSettingsTableAnnotationComposer a) f,
  ) {
    final $$TripPlanSettingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tripPlanSettings,
      getReferencedColumn: (t) => t.tripId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripPlanSettingsTableAnnotationComposer(
            $db: $db,
            $table: $db.tripPlanSettings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TripsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TripsTable,
          Trip,
          $$TripsTableFilterComposer,
          $$TripsTableOrderingComposer,
          $$TripsTableAnnotationComposer,
          $$TripsTableCreateCompanionBuilder,
          $$TripsTableUpdateCompanionBuilder,
          (Trip, $$TripsTableReferences),
          Trip,
          PrefetchHooks Function({
            bool personsRefs,
            bool expensesRefs,
            bool tripPackingItemsRefs,
            bool tripChecklistItemsRefs,
            bool tripPlanDaysRefs,
            bool tripPlanDayImagesRefs,
            bool tripPlanSettingsRefs,
          })
        > {
  $$TripsTableTableManager(_$AppDatabase db, $TripsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TripsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TripsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TripsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> syncId = const Value.absent(),
                Value<String> clientUuid = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> startDateMillis = const Value.absent(),
                Value<int> endDateMillis = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<int?> totalBudgetMinor = const Value.absent(),
                Value<String?> planOutboundTravelMode = const Value.absent(),
                Value<String?> planReturnTravelMode = const Value.absent(),
                Value<int?> planOutboundAtMillis = const Value.absent(),
                Value<int?> planReturnAtMillis = const Value.absent(),
                Value<int> updatedAtMillis = const Value.absent(),
                Value<int?> deletedAtMillis = const Value.absent(),
                Value<int> tripSource = const Value.absent(),
              }) => TripsCompanion(
                id: id,
                syncId: syncId,
                clientUuid: clientUuid,
                name: name,
                startDateMillis: startDateMillis,
                endDateMillis: endDateMillis,
                currency: currency,
                totalBudgetMinor: totalBudgetMinor,
                planOutboundTravelMode: planOutboundTravelMode,
                planReturnTravelMode: planReturnTravelMode,
                planOutboundAtMillis: planOutboundAtMillis,
                planReturnAtMillis: planReturnAtMillis,
                updatedAtMillis: updatedAtMillis,
                deletedAtMillis: deletedAtMillis,
                tripSource: tripSource,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> syncId = const Value.absent(),
                required String clientUuid,
                required String name,
                required int startDateMillis,
                required int endDateMillis,
                Value<String> currency = const Value.absent(),
                Value<int?> totalBudgetMinor = const Value.absent(),
                Value<String?> planOutboundTravelMode = const Value.absent(),
                Value<String?> planReturnTravelMode = const Value.absent(),
                Value<int?> planOutboundAtMillis = const Value.absent(),
                Value<int?> planReturnAtMillis = const Value.absent(),
                Value<int> updatedAtMillis = const Value.absent(),
                Value<int?> deletedAtMillis = const Value.absent(),
                Value<int> tripSource = const Value.absent(),
              }) => TripsCompanion.insert(
                id: id,
                syncId: syncId,
                clientUuid: clientUuid,
                name: name,
                startDateMillis: startDateMillis,
                endDateMillis: endDateMillis,
                currency: currency,
                totalBudgetMinor: totalBudgetMinor,
                planOutboundTravelMode: planOutboundTravelMode,
                planReturnTravelMode: planReturnTravelMode,
                planOutboundAtMillis: planOutboundAtMillis,
                planReturnAtMillis: planReturnAtMillis,
                updatedAtMillis: updatedAtMillis,
                deletedAtMillis: deletedAtMillis,
                tripSource: tripSource,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$TripsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                personsRefs = false,
                expensesRefs = false,
                tripPackingItemsRefs = false,
                tripChecklistItemsRefs = false,
                tripPlanDaysRefs = false,
                tripPlanDayImagesRefs = false,
                tripPlanSettingsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (personsRefs) db.persons,
                    if (expensesRefs) db.expenses,
                    if (tripPackingItemsRefs) db.tripPackingItems,
                    if (tripChecklistItemsRefs) db.tripChecklistItems,
                    if (tripPlanDaysRefs) db.tripPlanDays,
                    if (tripPlanDayImagesRefs) db.tripPlanDayImages,
                    if (tripPlanSettingsRefs) db.tripPlanSettings,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (personsRefs)
                        await $_getPrefetchedData<Trip, $TripsTable, Person>(
                          currentTable: table,
                          referencedTable: $$TripsTableReferences
                              ._personsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TripsTableReferences(db, table, p0).personsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.tripId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (expensesRefs)
                        await $_getPrefetchedData<Trip, $TripsTable, Expense>(
                          currentTable: table,
                          referencedTable: $$TripsTableReferences
                              ._expensesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TripsTableReferences(
                                db,
                                table,
                                p0,
                              ).expensesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.tripId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (tripPackingItemsRefs)
                        await $_getPrefetchedData<
                          Trip,
                          $TripsTable,
                          TripPackingItem
                        >(
                          currentTable: table,
                          referencedTable: $$TripsTableReferences
                              ._tripPackingItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TripsTableReferences(
                                db,
                                table,
                                p0,
                              ).tripPackingItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.tripId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (tripChecklistItemsRefs)
                        await $_getPrefetchedData<
                          Trip,
                          $TripsTable,
                          TripChecklistItem
                        >(
                          currentTable: table,
                          referencedTable: $$TripsTableReferences
                              ._tripChecklistItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TripsTableReferences(
                                db,
                                table,
                                p0,
                              ).tripChecklistItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.tripId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (tripPlanDaysRefs)
                        await $_getPrefetchedData<
                          Trip,
                          $TripsTable,
                          TripPlanDay
                        >(
                          currentTable: table,
                          referencedTable: $$TripsTableReferences
                              ._tripPlanDaysRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TripsTableReferences(
                                db,
                                table,
                                p0,
                              ).tripPlanDaysRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.tripId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (tripPlanDayImagesRefs)
                        await $_getPrefetchedData<
                          Trip,
                          $TripsTable,
                          TripPlanDayImage
                        >(
                          currentTable: table,
                          referencedTable: $$TripsTableReferences
                              ._tripPlanDayImagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TripsTableReferences(
                                db,
                                table,
                                p0,
                              ).tripPlanDayImagesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.tripId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (tripPlanSettingsRefs)
                        await $_getPrefetchedData<
                          Trip,
                          $TripsTable,
                          TripPlanSetting
                        >(
                          currentTable: table,
                          referencedTable: $$TripsTableReferences
                              ._tripPlanSettingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TripsTableReferences(
                                db,
                                table,
                                p0,
                              ).tripPlanSettingsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.tripId == item.id,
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

typedef $$TripsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TripsTable,
      Trip,
      $$TripsTableFilterComposer,
      $$TripsTableOrderingComposer,
      $$TripsTableAnnotationComposer,
      $$TripsTableCreateCompanionBuilder,
      $$TripsTableUpdateCompanionBuilder,
      (Trip, $$TripsTableReferences),
      Trip,
      PrefetchHooks Function({
        bool personsRefs,
        bool expensesRefs,
        bool tripPackingItemsRefs,
        bool tripChecklistItemsRefs,
        bool tripPlanDaysRefs,
        bool tripPlanDayImagesRefs,
        bool tripPlanSettingsRefs,
      })
    >;
typedef $$PersonsTableCreateCompanionBuilder =
    PersonsCompanion Function({
      Value<int> id,
      Value<String?> syncId,
      required int tripId,
      required String name,
      Value<int> colorArgb,
      Value<int> sortOrder,
      Value<int> updatedAtMillis,
      Value<int?> deletedAtMillis,
    });
typedef $$PersonsTableUpdateCompanionBuilder =
    PersonsCompanion Function({
      Value<int> id,
      Value<String?> syncId,
      Value<int> tripId,
      Value<String> name,
      Value<int> colorArgb,
      Value<int> sortOrder,
      Value<int> updatedAtMillis,
      Value<int?> deletedAtMillis,
    });

final class $$PersonsTableReferences
    extends BaseReferences<_$AppDatabase, $PersonsTable, Person> {
  $$PersonsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TripsTable _tripIdTable(_$AppDatabase db) => db.trips.createAlias(
    $_aliasNameGenerator(db.persons.tripId, db.trips.id),
  );

  $$TripsTableProcessedTableManager get tripId {
    final $_column = $_itemColumn<int>('trip_id')!;

    final manager = $$TripsTableTableManager(
      $_db,
      $_db.trips,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tripIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PersonsTableFilterComposer
    extends Composer<_$AppDatabase, $PersonsTable> {
  $$PersonsTableFilterComposer({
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

  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorArgb => $composableBuilder(
    column: $table.colorArgb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAtMillis => $composableBuilder(
    column: $table.deletedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  $$TripsTableFilterComposer get tripId {
    final $$TripsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableFilterComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PersonsTableOrderingComposer
    extends Composer<_$AppDatabase, $PersonsTable> {
  $$PersonsTableOrderingComposer({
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

  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorArgb => $composableBuilder(
    column: $table.colorArgb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAtMillis => $composableBuilder(
    column: $table.deletedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  $$TripsTableOrderingComposer get tripId {
    final $$TripsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableOrderingComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PersonsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PersonsTable> {
  $$PersonsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get colorArgb =>
      $composableBuilder(column: $table.colorArgb, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAtMillis => $composableBuilder(
    column: $table.deletedAtMillis,
    builder: (column) => column,
  );

  $$TripsTableAnnotationComposer get tripId {
    final $$TripsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableAnnotationComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PersonsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PersonsTable,
          Person,
          $$PersonsTableFilterComposer,
          $$PersonsTableOrderingComposer,
          $$PersonsTableAnnotationComposer,
          $$PersonsTableCreateCompanionBuilder,
          $$PersonsTableUpdateCompanionBuilder,
          (Person, $$PersonsTableReferences),
          Person,
          PrefetchHooks Function({bool tripId})
        > {
  $$PersonsTableTableManager(_$AppDatabase db, $PersonsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PersonsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PersonsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PersonsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> syncId = const Value.absent(),
                Value<int> tripId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> colorArgb = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> updatedAtMillis = const Value.absent(),
                Value<int?> deletedAtMillis = const Value.absent(),
              }) => PersonsCompanion(
                id: id,
                syncId: syncId,
                tripId: tripId,
                name: name,
                colorArgb: colorArgb,
                sortOrder: sortOrder,
                updatedAtMillis: updatedAtMillis,
                deletedAtMillis: deletedAtMillis,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> syncId = const Value.absent(),
                required int tripId,
                required String name,
                Value<int> colorArgb = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> updatedAtMillis = const Value.absent(),
                Value<int?> deletedAtMillis = const Value.absent(),
              }) => PersonsCompanion.insert(
                id: id,
                syncId: syncId,
                tripId: tripId,
                name: name,
                colorArgb: colorArgb,
                sortOrder: sortOrder,
                updatedAtMillis: updatedAtMillis,
                deletedAtMillis: deletedAtMillis,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PersonsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tripId = false}) {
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
                    if (tripId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.tripId,
                                referencedTable: $$PersonsTableReferences
                                    ._tripIdTable(db),
                                referencedColumn: $$PersonsTableReferences
                                    ._tripIdTable(db)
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

typedef $$PersonsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PersonsTable,
      Person,
      $$PersonsTableFilterComposer,
      $$PersonsTableOrderingComposer,
      $$PersonsTableAnnotationComposer,
      $$PersonsTableCreateCompanionBuilder,
      $$PersonsTableUpdateCompanionBuilder,
      (Person, $$PersonsTableReferences),
      Person,
      PrefetchHooks Function({bool tripId})
    >;
typedef $$ExpensesTableCreateCompanionBuilder =
    ExpensesCompanion Function({
      Value<int> id,
      Value<String?> syncId,
      required int tripId,
      required String clientUuid,
      required String title,
      required String category,
      required int amountMinor,
      required int dayIndex,
      required int payerPersonId,
      required int splitType,
      Value<String?> selectedPersonIdsJson,
      required int createdAtMillis,
      required int updatedAtMillis,
      Value<int?> deletedAtMillis,
      Value<String?> updatedByUserId,
    });
typedef $$ExpensesTableUpdateCompanionBuilder =
    ExpensesCompanion Function({
      Value<int> id,
      Value<String?> syncId,
      Value<int> tripId,
      Value<String> clientUuid,
      Value<String> title,
      Value<String> category,
      Value<int> amountMinor,
      Value<int> dayIndex,
      Value<int> payerPersonId,
      Value<int> splitType,
      Value<String?> selectedPersonIdsJson,
      Value<int> createdAtMillis,
      Value<int> updatedAtMillis,
      Value<int?> deletedAtMillis,
      Value<String?> updatedByUserId,
    });

final class $$ExpensesTableReferences
    extends BaseReferences<_$AppDatabase, $ExpensesTable, Expense> {
  $$ExpensesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TripsTable _tripIdTable(_$AppDatabase db) => db.trips.createAlias(
    $_aliasNameGenerator(db.expenses.tripId, db.trips.id),
  );

  $$TripsTableProcessedTableManager get tripId {
    final $_column = $_itemColumn<int>('trip_id')!;

    final manager = $$TripsTableTableManager(
      $_db,
      $_db.trips,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tripIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ExpenseAllocationsTable, List<ExpenseAllocation>>
  _expenseAllocationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.expenseAllocations,
        aliasName: $_aliasNameGenerator(
          db.expenses.id,
          db.expenseAllocations.expenseId,
        ),
      );

  $$ExpenseAllocationsTableProcessedTableManager get expenseAllocationsRefs {
    final manager = $$ExpenseAllocationsTableTableManager(
      $_db,
      $_db.expenseAllocations,
    ).filter((f) => f.expenseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _expenseAllocationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExpensesTableFilterComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableFilterComposer({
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

  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayIndex => $composableBuilder(
    column: $table.dayIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get payerPersonId => $composableBuilder(
    column: $table.payerPersonId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get splitType => $composableBuilder(
    column: $table.splitType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get selectedPersonIdsJson => $composableBuilder(
    column: $table.selectedPersonIdsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtMillis => $composableBuilder(
    column: $table.createdAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAtMillis => $composableBuilder(
    column: $table.deletedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedByUserId => $composableBuilder(
    column: $table.updatedByUserId,
    builder: (column) => ColumnFilters(column),
  );

  $$TripsTableFilterComposer get tripId {
    final $$TripsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableFilterComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> expenseAllocationsRefs(
    Expression<bool> Function($$ExpenseAllocationsTableFilterComposer f) f,
  ) {
    final $$ExpenseAllocationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expenseAllocations,
      getReferencedColumn: (t) => t.expenseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpenseAllocationsTableFilterComposer(
            $db: $db,
            $table: $db.expenseAllocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExpensesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableOrderingComposer({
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

  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayIndex => $composableBuilder(
    column: $table.dayIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get payerPersonId => $composableBuilder(
    column: $table.payerPersonId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get splitType => $composableBuilder(
    column: $table.splitType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get selectedPersonIdsJson => $composableBuilder(
    column: $table.selectedPersonIdsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtMillis => $composableBuilder(
    column: $table.createdAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAtMillis => $composableBuilder(
    column: $table.deletedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedByUserId => $composableBuilder(
    column: $table.updatedByUserId,
    builder: (column) => ColumnOrderings(column),
  );

  $$TripsTableOrderingComposer get tripId {
    final $$TripsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableOrderingComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExpensesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dayIndex =>
      $composableBuilder(column: $table.dayIndex, builder: (column) => column);

  GeneratedColumn<int> get payerPersonId => $composableBuilder(
    column: $table.payerPersonId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get splitType =>
      $composableBuilder(column: $table.splitType, builder: (column) => column);

  GeneratedColumn<String> get selectedPersonIdsJson => $composableBuilder(
    column: $table.selectedPersonIdsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtMillis => $composableBuilder(
    column: $table.createdAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAtMillis => $composableBuilder(
    column: $table.deletedAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedByUserId => $composableBuilder(
    column: $table.updatedByUserId,
    builder: (column) => column,
  );

  $$TripsTableAnnotationComposer get tripId {
    final $$TripsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableAnnotationComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> expenseAllocationsRefs<T extends Object>(
    Expression<T> Function($$ExpenseAllocationsTableAnnotationComposer a) f,
  ) {
    final $$ExpenseAllocationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.expenseAllocations,
          getReferencedColumn: (t) => t.expenseId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExpenseAllocationsTableAnnotationComposer(
                $db: $db,
                $table: $db.expenseAllocations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ExpensesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExpensesTable,
          Expense,
          $$ExpensesTableFilterComposer,
          $$ExpensesTableOrderingComposer,
          $$ExpensesTableAnnotationComposer,
          $$ExpensesTableCreateCompanionBuilder,
          $$ExpensesTableUpdateCompanionBuilder,
          (Expense, $$ExpensesTableReferences),
          Expense,
          PrefetchHooks Function({bool tripId, bool expenseAllocationsRefs})
        > {
  $$ExpensesTableTableManager(_$AppDatabase db, $ExpensesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpensesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpensesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpensesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> syncId = const Value.absent(),
                Value<int> tripId = const Value.absent(),
                Value<String> clientUuid = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<int> dayIndex = const Value.absent(),
                Value<int> payerPersonId = const Value.absent(),
                Value<int> splitType = const Value.absent(),
                Value<String?> selectedPersonIdsJson = const Value.absent(),
                Value<int> createdAtMillis = const Value.absent(),
                Value<int> updatedAtMillis = const Value.absent(),
                Value<int?> deletedAtMillis = const Value.absent(),
                Value<String?> updatedByUserId = const Value.absent(),
              }) => ExpensesCompanion(
                id: id,
                syncId: syncId,
                tripId: tripId,
                clientUuid: clientUuid,
                title: title,
                category: category,
                amountMinor: amountMinor,
                dayIndex: dayIndex,
                payerPersonId: payerPersonId,
                splitType: splitType,
                selectedPersonIdsJson: selectedPersonIdsJson,
                createdAtMillis: createdAtMillis,
                updatedAtMillis: updatedAtMillis,
                deletedAtMillis: deletedAtMillis,
                updatedByUserId: updatedByUserId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> syncId = const Value.absent(),
                required int tripId,
                required String clientUuid,
                required String title,
                required String category,
                required int amountMinor,
                required int dayIndex,
                required int payerPersonId,
                required int splitType,
                Value<String?> selectedPersonIdsJson = const Value.absent(),
                required int createdAtMillis,
                required int updatedAtMillis,
                Value<int?> deletedAtMillis = const Value.absent(),
                Value<String?> updatedByUserId = const Value.absent(),
              }) => ExpensesCompanion.insert(
                id: id,
                syncId: syncId,
                tripId: tripId,
                clientUuid: clientUuid,
                title: title,
                category: category,
                amountMinor: amountMinor,
                dayIndex: dayIndex,
                payerPersonId: payerPersonId,
                splitType: splitType,
                selectedPersonIdsJson: selectedPersonIdsJson,
                createdAtMillis: createdAtMillis,
                updatedAtMillis: updatedAtMillis,
                deletedAtMillis: deletedAtMillis,
                updatedByUserId: updatedByUserId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ExpensesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({tripId = false, expenseAllocationsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (expenseAllocationsRefs) db.expenseAllocations,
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
                        if (tripId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.tripId,
                                    referencedTable: $$ExpensesTableReferences
                                        ._tripIdTable(db),
                                    referencedColumn: $$ExpensesTableReferences
                                        ._tripIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (expenseAllocationsRefs)
                        await $_getPrefetchedData<
                          Expense,
                          $ExpensesTable,
                          ExpenseAllocation
                        >(
                          currentTable: table,
                          referencedTable: $$ExpensesTableReferences
                              ._expenseAllocationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExpensesTableReferences(
                                db,
                                table,
                                p0,
                              ).expenseAllocationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.expenseId == item.id,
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

typedef $$ExpensesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExpensesTable,
      Expense,
      $$ExpensesTableFilterComposer,
      $$ExpensesTableOrderingComposer,
      $$ExpensesTableAnnotationComposer,
      $$ExpensesTableCreateCompanionBuilder,
      $$ExpensesTableUpdateCompanionBuilder,
      (Expense, $$ExpensesTableReferences),
      Expense,
      PrefetchHooks Function({bool tripId, bool expenseAllocationsRefs})
    >;
typedef $$ExpenseAllocationsTableCreateCompanionBuilder =
    ExpenseAllocationsCompanion Function({
      Value<int> id,
      required int expenseId,
      required int personId,
      required int dayIndex,
      required int amountMinor,
    });
typedef $$ExpenseAllocationsTableUpdateCompanionBuilder =
    ExpenseAllocationsCompanion Function({
      Value<int> id,
      Value<int> expenseId,
      Value<int> personId,
      Value<int> dayIndex,
      Value<int> amountMinor,
    });

final class $$ExpenseAllocationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ExpenseAllocationsTable,
          ExpenseAllocation
        > {
  $$ExpenseAllocationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ExpensesTable _expenseIdTable(_$AppDatabase db) =>
      db.expenses.createAlias(
        $_aliasNameGenerator(db.expenseAllocations.expenseId, db.expenses.id),
      );

  $$ExpensesTableProcessedTableManager get expenseId {
    final $_column = $_itemColumn<int>('expense_id')!;

    final manager = $$ExpensesTableTableManager(
      $_db,
      $_db.expenses,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_expenseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExpenseAllocationsTableFilterComposer
    extends Composer<_$AppDatabase, $ExpenseAllocationsTable> {
  $$ExpenseAllocationsTableFilterComposer({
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

  ColumnFilters<int> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayIndex => $composableBuilder(
    column: $table.dayIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  $$ExpensesTableFilterComposer get expenseId {
    final $$ExpensesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.expenseId,
      referencedTable: $db.expenses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpensesTableFilterComposer(
            $db: $db,
            $table: $db.expenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExpenseAllocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExpenseAllocationsTable> {
  $$ExpenseAllocationsTableOrderingComposer({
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

  ColumnOrderings<int> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayIndex => $composableBuilder(
    column: $table.dayIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExpensesTableOrderingComposer get expenseId {
    final $$ExpensesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.expenseId,
      referencedTable: $db.expenses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpensesTableOrderingComposer(
            $db: $db,
            $table: $db.expenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExpenseAllocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExpenseAllocationsTable> {
  $$ExpenseAllocationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get personId =>
      $composableBuilder(column: $table.personId, builder: (column) => column);

  GeneratedColumn<int> get dayIndex =>
      $composableBuilder(column: $table.dayIndex, builder: (column) => column);

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  $$ExpensesTableAnnotationComposer get expenseId {
    final $$ExpensesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.expenseId,
      referencedTable: $db.expenses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpensesTableAnnotationComposer(
            $db: $db,
            $table: $db.expenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExpenseAllocationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExpenseAllocationsTable,
          ExpenseAllocation,
          $$ExpenseAllocationsTableFilterComposer,
          $$ExpenseAllocationsTableOrderingComposer,
          $$ExpenseAllocationsTableAnnotationComposer,
          $$ExpenseAllocationsTableCreateCompanionBuilder,
          $$ExpenseAllocationsTableUpdateCompanionBuilder,
          (ExpenseAllocation, $$ExpenseAllocationsTableReferences),
          ExpenseAllocation,
          PrefetchHooks Function({bool expenseId})
        > {
  $$ExpenseAllocationsTableTableManager(
    _$AppDatabase db,
    $ExpenseAllocationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpenseAllocationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpenseAllocationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpenseAllocationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> expenseId = const Value.absent(),
                Value<int> personId = const Value.absent(),
                Value<int> dayIndex = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
              }) => ExpenseAllocationsCompanion(
                id: id,
                expenseId: expenseId,
                personId: personId,
                dayIndex: dayIndex,
                amountMinor: amountMinor,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int expenseId,
                required int personId,
                required int dayIndex,
                required int amountMinor,
              }) => ExpenseAllocationsCompanion.insert(
                id: id,
                expenseId: expenseId,
                personId: personId,
                dayIndex: dayIndex,
                amountMinor: amountMinor,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ExpenseAllocationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({expenseId = false}) {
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
                    if (expenseId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.expenseId,
                                referencedTable:
                                    $$ExpenseAllocationsTableReferences
                                        ._expenseIdTable(db),
                                referencedColumn:
                                    $$ExpenseAllocationsTableReferences
                                        ._expenseIdTable(db)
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

typedef $$ExpenseAllocationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExpenseAllocationsTable,
      ExpenseAllocation,
      $$ExpenseAllocationsTableFilterComposer,
      $$ExpenseAllocationsTableOrderingComposer,
      $$ExpenseAllocationsTableAnnotationComposer,
      $$ExpenseAllocationsTableCreateCompanionBuilder,
      $$ExpenseAllocationsTableUpdateCompanionBuilder,
      (ExpenseAllocation, $$ExpenseAllocationsTableReferences),
      ExpenseAllocation,
      PrefetchHooks Function({bool expenseId})
    >;
typedef $$TripPackingItemsTableCreateCompanionBuilder =
    TripPackingItemsCompanion Function({
      Value<int> id,
      required int tripId,
      required String name,
      Value<String?> note,
      Value<bool> isRequired,
      Value<int> sortOrder,
      required int createdAtMillis,
      required int updatedAtMillis,
    });
typedef $$TripPackingItemsTableUpdateCompanionBuilder =
    TripPackingItemsCompanion Function({
      Value<int> id,
      Value<int> tripId,
      Value<String> name,
      Value<String?> note,
      Value<bool> isRequired,
      Value<int> sortOrder,
      Value<int> createdAtMillis,
      Value<int> updatedAtMillis,
    });

final class $$TripPackingItemsTableReferences
    extends
        BaseReferences<_$AppDatabase, $TripPackingItemsTable, TripPackingItem> {
  $$TripPackingItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TripsTable _tripIdTable(_$AppDatabase db) => db.trips.createAlias(
    $_aliasNameGenerator(db.tripPackingItems.tripId, db.trips.id),
  );

  $$TripsTableProcessedTableManager get tripId {
    final $_column = $_itemColumn<int>('trip_id')!;

    final manager = $$TripsTableTableManager(
      $_db,
      $_db.trips,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tripIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TripPackingItemsTableFilterComposer
    extends Composer<_$AppDatabase, $TripPackingItemsTable> {
  $$TripPackingItemsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRequired => $composableBuilder(
    column: $table.isRequired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtMillis => $composableBuilder(
    column: $table.createdAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  $$TripsTableFilterComposer get tripId {
    final $$TripsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableFilterComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripPackingItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $TripPackingItemsTable> {
  $$TripPackingItemsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRequired => $composableBuilder(
    column: $table.isRequired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtMillis => $composableBuilder(
    column: $table.createdAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  $$TripsTableOrderingComposer get tripId {
    final $$TripsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableOrderingComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripPackingItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TripPackingItemsTable> {
  $$TripPackingItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get isRequired => $composableBuilder(
    column: $table.isRequired,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get createdAtMillis => $composableBuilder(
    column: $table.createdAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => column,
  );

  $$TripsTableAnnotationComposer get tripId {
    final $$TripsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableAnnotationComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripPackingItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TripPackingItemsTable,
          TripPackingItem,
          $$TripPackingItemsTableFilterComposer,
          $$TripPackingItemsTableOrderingComposer,
          $$TripPackingItemsTableAnnotationComposer,
          $$TripPackingItemsTableCreateCompanionBuilder,
          $$TripPackingItemsTableUpdateCompanionBuilder,
          (TripPackingItem, $$TripPackingItemsTableReferences),
          TripPackingItem,
          PrefetchHooks Function({bool tripId})
        > {
  $$TripPackingItemsTableTableManager(
    _$AppDatabase db,
    $TripPackingItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TripPackingItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TripPackingItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TripPackingItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> tripId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<bool> isRequired = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> createdAtMillis = const Value.absent(),
                Value<int> updatedAtMillis = const Value.absent(),
              }) => TripPackingItemsCompanion(
                id: id,
                tripId: tripId,
                name: name,
                note: note,
                isRequired: isRequired,
                sortOrder: sortOrder,
                createdAtMillis: createdAtMillis,
                updatedAtMillis: updatedAtMillis,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int tripId,
                required String name,
                Value<String?> note = const Value.absent(),
                Value<bool> isRequired = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required int createdAtMillis,
                required int updatedAtMillis,
              }) => TripPackingItemsCompanion.insert(
                id: id,
                tripId: tripId,
                name: name,
                note: note,
                isRequired: isRequired,
                sortOrder: sortOrder,
                createdAtMillis: createdAtMillis,
                updatedAtMillis: updatedAtMillis,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TripPackingItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tripId = false}) {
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
                    if (tripId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.tripId,
                                referencedTable:
                                    $$TripPackingItemsTableReferences
                                        ._tripIdTable(db),
                                referencedColumn:
                                    $$TripPackingItemsTableReferences
                                        ._tripIdTable(db)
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

typedef $$TripPackingItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TripPackingItemsTable,
      TripPackingItem,
      $$TripPackingItemsTableFilterComposer,
      $$TripPackingItemsTableOrderingComposer,
      $$TripPackingItemsTableAnnotationComposer,
      $$TripPackingItemsTableCreateCompanionBuilder,
      $$TripPackingItemsTableUpdateCompanionBuilder,
      (TripPackingItem, $$TripPackingItemsTableReferences),
      TripPackingItem,
      PrefetchHooks Function({bool tripId})
    >;
typedef $$TripChecklistItemsTableCreateCompanionBuilder =
    TripChecklistItemsCompanion Function({
      Value<int> id,
      required int tripId,
      Value<int?> packingItemId,
      required String title,
      Value<int?> dayIndex,
      Value<bool> isChecked,
      Value<int?> remindAtMillis,
      Value<bool> useDefaultReminder,
      required int createdAtMillis,
      required int updatedAtMillis,
    });
typedef $$TripChecklistItemsTableUpdateCompanionBuilder =
    TripChecklistItemsCompanion Function({
      Value<int> id,
      Value<int> tripId,
      Value<int?> packingItemId,
      Value<String> title,
      Value<int?> dayIndex,
      Value<bool> isChecked,
      Value<int?> remindAtMillis,
      Value<bool> useDefaultReminder,
      Value<int> createdAtMillis,
      Value<int> updatedAtMillis,
    });

final class $$TripChecklistItemsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TripChecklistItemsTable,
          TripChecklistItem
        > {
  $$TripChecklistItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TripsTable _tripIdTable(_$AppDatabase db) => db.trips.createAlias(
    $_aliasNameGenerator(db.tripChecklistItems.tripId, db.trips.id),
  );

  $$TripsTableProcessedTableManager get tripId {
    final $_column = $_itemColumn<int>('trip_id')!;

    final manager = $$TripsTableTableManager(
      $_db,
      $_db.trips,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tripIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TripChecklistItemsTableFilterComposer
    extends Composer<_$AppDatabase, $TripChecklistItemsTable> {
  $$TripChecklistItemsTableFilterComposer({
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

  ColumnFilters<int> get packingItemId => $composableBuilder(
    column: $table.packingItemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayIndex => $composableBuilder(
    column: $table.dayIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isChecked => $composableBuilder(
    column: $table.isChecked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get remindAtMillis => $composableBuilder(
    column: $table.remindAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get useDefaultReminder => $composableBuilder(
    column: $table.useDefaultReminder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtMillis => $composableBuilder(
    column: $table.createdAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  $$TripsTableFilterComposer get tripId {
    final $$TripsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableFilterComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripChecklistItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $TripChecklistItemsTable> {
  $$TripChecklistItemsTableOrderingComposer({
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

  ColumnOrderings<int> get packingItemId => $composableBuilder(
    column: $table.packingItemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayIndex => $composableBuilder(
    column: $table.dayIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isChecked => $composableBuilder(
    column: $table.isChecked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get remindAtMillis => $composableBuilder(
    column: $table.remindAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get useDefaultReminder => $composableBuilder(
    column: $table.useDefaultReminder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtMillis => $composableBuilder(
    column: $table.createdAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  $$TripsTableOrderingComposer get tripId {
    final $$TripsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableOrderingComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripChecklistItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TripChecklistItemsTable> {
  $$TripChecklistItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get packingItemId => $composableBuilder(
    column: $table.packingItemId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get dayIndex =>
      $composableBuilder(column: $table.dayIndex, builder: (column) => column);

  GeneratedColumn<bool> get isChecked =>
      $composableBuilder(column: $table.isChecked, builder: (column) => column);

  GeneratedColumn<int> get remindAtMillis => $composableBuilder(
    column: $table.remindAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get useDefaultReminder => $composableBuilder(
    column: $table.useDefaultReminder,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtMillis => $composableBuilder(
    column: $table.createdAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => column,
  );

  $$TripsTableAnnotationComposer get tripId {
    final $$TripsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableAnnotationComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripChecklistItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TripChecklistItemsTable,
          TripChecklistItem,
          $$TripChecklistItemsTableFilterComposer,
          $$TripChecklistItemsTableOrderingComposer,
          $$TripChecklistItemsTableAnnotationComposer,
          $$TripChecklistItemsTableCreateCompanionBuilder,
          $$TripChecklistItemsTableUpdateCompanionBuilder,
          (TripChecklistItem, $$TripChecklistItemsTableReferences),
          TripChecklistItem,
          PrefetchHooks Function({bool tripId})
        > {
  $$TripChecklistItemsTableTableManager(
    _$AppDatabase db,
    $TripChecklistItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TripChecklistItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TripChecklistItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TripChecklistItemsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> tripId = const Value.absent(),
                Value<int?> packingItemId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int?> dayIndex = const Value.absent(),
                Value<bool> isChecked = const Value.absent(),
                Value<int?> remindAtMillis = const Value.absent(),
                Value<bool> useDefaultReminder = const Value.absent(),
                Value<int> createdAtMillis = const Value.absent(),
                Value<int> updatedAtMillis = const Value.absent(),
              }) => TripChecklistItemsCompanion(
                id: id,
                tripId: tripId,
                packingItemId: packingItemId,
                title: title,
                dayIndex: dayIndex,
                isChecked: isChecked,
                remindAtMillis: remindAtMillis,
                useDefaultReminder: useDefaultReminder,
                createdAtMillis: createdAtMillis,
                updatedAtMillis: updatedAtMillis,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int tripId,
                Value<int?> packingItemId = const Value.absent(),
                required String title,
                Value<int?> dayIndex = const Value.absent(),
                Value<bool> isChecked = const Value.absent(),
                Value<int?> remindAtMillis = const Value.absent(),
                Value<bool> useDefaultReminder = const Value.absent(),
                required int createdAtMillis,
                required int updatedAtMillis,
              }) => TripChecklistItemsCompanion.insert(
                id: id,
                tripId: tripId,
                packingItemId: packingItemId,
                title: title,
                dayIndex: dayIndex,
                isChecked: isChecked,
                remindAtMillis: remindAtMillis,
                useDefaultReminder: useDefaultReminder,
                createdAtMillis: createdAtMillis,
                updatedAtMillis: updatedAtMillis,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TripChecklistItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tripId = false}) {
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
                    if (tripId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.tripId,
                                referencedTable:
                                    $$TripChecklistItemsTableReferences
                                        ._tripIdTable(db),
                                referencedColumn:
                                    $$TripChecklistItemsTableReferences
                                        ._tripIdTable(db)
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

typedef $$TripChecklistItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TripChecklistItemsTable,
      TripChecklistItem,
      $$TripChecklistItemsTableFilterComposer,
      $$TripChecklistItemsTableOrderingComposer,
      $$TripChecklistItemsTableAnnotationComposer,
      $$TripChecklistItemsTableCreateCompanionBuilder,
      $$TripChecklistItemsTableUpdateCompanionBuilder,
      (TripChecklistItem, $$TripChecklistItemsTableReferences),
      TripChecklistItem,
      PrefetchHooks Function({bool tripId})
    >;
typedef $$TripPlanDaysTableCreateCompanionBuilder =
    TripPlanDaysCompanion Function({
      Value<int> id,
      Value<String?> syncId,
      Value<String> clientUuid,
      required int tripId,
      required int dayIndex,
      Value<String?> planText,
      Value<String?> travelMode,
      required int updatedAtMillis,
      Value<int?> deletedAtMillis,
    });
typedef $$TripPlanDaysTableUpdateCompanionBuilder =
    TripPlanDaysCompanion Function({
      Value<int> id,
      Value<String?> syncId,
      Value<String> clientUuid,
      Value<int> tripId,
      Value<int> dayIndex,
      Value<String?> planText,
      Value<String?> travelMode,
      Value<int> updatedAtMillis,
      Value<int?> deletedAtMillis,
    });

final class $$TripPlanDaysTableReferences
    extends BaseReferences<_$AppDatabase, $TripPlanDaysTable, TripPlanDay> {
  $$TripPlanDaysTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TripsTable _tripIdTable(_$AppDatabase db) => db.trips.createAlias(
    $_aliasNameGenerator(db.tripPlanDays.tripId, db.trips.id),
  );

  $$TripsTableProcessedTableManager get tripId {
    final $_column = $_itemColumn<int>('trip_id')!;

    final manager = $$TripsTableTableManager(
      $_db,
      $_db.trips,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tripIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TripPlanDaysTableFilterComposer
    extends Composer<_$AppDatabase, $TripPlanDaysTable> {
  $$TripPlanDaysTableFilterComposer({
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

  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayIndex => $composableBuilder(
    column: $table.dayIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planText => $composableBuilder(
    column: $table.planText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get travelMode => $composableBuilder(
    column: $table.travelMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAtMillis => $composableBuilder(
    column: $table.deletedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  $$TripsTableFilterComposer get tripId {
    final $$TripsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableFilterComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripPlanDaysTableOrderingComposer
    extends Composer<_$AppDatabase, $TripPlanDaysTable> {
  $$TripPlanDaysTableOrderingComposer({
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

  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayIndex => $composableBuilder(
    column: $table.dayIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planText => $composableBuilder(
    column: $table.planText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get travelMode => $composableBuilder(
    column: $table.travelMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAtMillis => $composableBuilder(
    column: $table.deletedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  $$TripsTableOrderingComposer get tripId {
    final $$TripsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableOrderingComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripPlanDaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $TripPlanDaysTable> {
  $$TripPlanDaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dayIndex =>
      $composableBuilder(column: $table.dayIndex, builder: (column) => column);

  GeneratedColumn<String> get planText =>
      $composableBuilder(column: $table.planText, builder: (column) => column);

  GeneratedColumn<String> get travelMode => $composableBuilder(
    column: $table.travelMode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAtMillis => $composableBuilder(
    column: $table.deletedAtMillis,
    builder: (column) => column,
  );

  $$TripsTableAnnotationComposer get tripId {
    final $$TripsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableAnnotationComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripPlanDaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TripPlanDaysTable,
          TripPlanDay,
          $$TripPlanDaysTableFilterComposer,
          $$TripPlanDaysTableOrderingComposer,
          $$TripPlanDaysTableAnnotationComposer,
          $$TripPlanDaysTableCreateCompanionBuilder,
          $$TripPlanDaysTableUpdateCompanionBuilder,
          (TripPlanDay, $$TripPlanDaysTableReferences),
          TripPlanDay,
          PrefetchHooks Function({bool tripId})
        > {
  $$TripPlanDaysTableTableManager(_$AppDatabase db, $TripPlanDaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TripPlanDaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TripPlanDaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TripPlanDaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> syncId = const Value.absent(),
                Value<String> clientUuid = const Value.absent(),
                Value<int> tripId = const Value.absent(),
                Value<int> dayIndex = const Value.absent(),
                Value<String?> planText = const Value.absent(),
                Value<String?> travelMode = const Value.absent(),
                Value<int> updatedAtMillis = const Value.absent(),
                Value<int?> deletedAtMillis = const Value.absent(),
              }) => TripPlanDaysCompanion(
                id: id,
                syncId: syncId,
                clientUuid: clientUuid,
                tripId: tripId,
                dayIndex: dayIndex,
                planText: planText,
                travelMode: travelMode,
                updatedAtMillis: updatedAtMillis,
                deletedAtMillis: deletedAtMillis,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> syncId = const Value.absent(),
                Value<String> clientUuid = const Value.absent(),
                required int tripId,
                required int dayIndex,
                Value<String?> planText = const Value.absent(),
                Value<String?> travelMode = const Value.absent(),
                required int updatedAtMillis,
                Value<int?> deletedAtMillis = const Value.absent(),
              }) => TripPlanDaysCompanion.insert(
                id: id,
                syncId: syncId,
                clientUuid: clientUuid,
                tripId: tripId,
                dayIndex: dayIndex,
                planText: planText,
                travelMode: travelMode,
                updatedAtMillis: updatedAtMillis,
                deletedAtMillis: deletedAtMillis,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TripPlanDaysTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tripId = false}) {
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
                    if (tripId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.tripId,
                                referencedTable: $$TripPlanDaysTableReferences
                                    ._tripIdTable(db),
                                referencedColumn: $$TripPlanDaysTableReferences
                                    ._tripIdTable(db)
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

typedef $$TripPlanDaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TripPlanDaysTable,
      TripPlanDay,
      $$TripPlanDaysTableFilterComposer,
      $$TripPlanDaysTableOrderingComposer,
      $$TripPlanDaysTableAnnotationComposer,
      $$TripPlanDaysTableCreateCompanionBuilder,
      $$TripPlanDaysTableUpdateCompanionBuilder,
      (TripPlanDay, $$TripPlanDaysTableReferences),
      TripPlanDay,
      PrefetchHooks Function({bool tripId})
    >;
typedef $$TripPlanDayImagesTableCreateCompanionBuilder =
    TripPlanDayImagesCompanion Function({
      Value<int> id,
      required int tripId,
      required int dayIndex,
      required String localPath,
      Value<int> sortOrder,
      required int createdAtMillis,
    });
typedef $$TripPlanDayImagesTableUpdateCompanionBuilder =
    TripPlanDayImagesCompanion Function({
      Value<int> id,
      Value<int> tripId,
      Value<int> dayIndex,
      Value<String> localPath,
      Value<int> sortOrder,
      Value<int> createdAtMillis,
    });

final class $$TripPlanDayImagesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TripPlanDayImagesTable,
          TripPlanDayImage
        > {
  $$TripPlanDayImagesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TripsTable _tripIdTable(_$AppDatabase db) => db.trips.createAlias(
    $_aliasNameGenerator(db.tripPlanDayImages.tripId, db.trips.id),
  );

  $$TripsTableProcessedTableManager get tripId {
    final $_column = $_itemColumn<int>('trip_id')!;

    final manager = $$TripsTableTableManager(
      $_db,
      $_db.trips,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tripIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TripPlanDayImagesTableFilterComposer
    extends Composer<_$AppDatabase, $TripPlanDayImagesTable> {
  $$TripPlanDayImagesTableFilterComposer({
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

  ColumnFilters<int> get dayIndex => $composableBuilder(
    column: $table.dayIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtMillis => $composableBuilder(
    column: $table.createdAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  $$TripsTableFilterComposer get tripId {
    final $$TripsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableFilterComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripPlanDayImagesTableOrderingComposer
    extends Composer<_$AppDatabase, $TripPlanDayImagesTable> {
  $$TripPlanDayImagesTableOrderingComposer({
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

  ColumnOrderings<int> get dayIndex => $composableBuilder(
    column: $table.dayIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtMillis => $composableBuilder(
    column: $table.createdAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  $$TripsTableOrderingComposer get tripId {
    final $$TripsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableOrderingComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripPlanDayImagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TripPlanDayImagesTable> {
  $$TripPlanDayImagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dayIndex =>
      $composableBuilder(column: $table.dayIndex, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get createdAtMillis => $composableBuilder(
    column: $table.createdAtMillis,
    builder: (column) => column,
  );

  $$TripsTableAnnotationComposer get tripId {
    final $$TripsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableAnnotationComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripPlanDayImagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TripPlanDayImagesTable,
          TripPlanDayImage,
          $$TripPlanDayImagesTableFilterComposer,
          $$TripPlanDayImagesTableOrderingComposer,
          $$TripPlanDayImagesTableAnnotationComposer,
          $$TripPlanDayImagesTableCreateCompanionBuilder,
          $$TripPlanDayImagesTableUpdateCompanionBuilder,
          (TripPlanDayImage, $$TripPlanDayImagesTableReferences),
          TripPlanDayImage,
          PrefetchHooks Function({bool tripId})
        > {
  $$TripPlanDayImagesTableTableManager(
    _$AppDatabase db,
    $TripPlanDayImagesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TripPlanDayImagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TripPlanDayImagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TripPlanDayImagesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> tripId = const Value.absent(),
                Value<int> dayIndex = const Value.absent(),
                Value<String> localPath = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> createdAtMillis = const Value.absent(),
              }) => TripPlanDayImagesCompanion(
                id: id,
                tripId: tripId,
                dayIndex: dayIndex,
                localPath: localPath,
                sortOrder: sortOrder,
                createdAtMillis: createdAtMillis,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int tripId,
                required int dayIndex,
                required String localPath,
                Value<int> sortOrder = const Value.absent(),
                required int createdAtMillis,
              }) => TripPlanDayImagesCompanion.insert(
                id: id,
                tripId: tripId,
                dayIndex: dayIndex,
                localPath: localPath,
                sortOrder: sortOrder,
                createdAtMillis: createdAtMillis,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TripPlanDayImagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tripId = false}) {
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
                    if (tripId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.tripId,
                                referencedTable:
                                    $$TripPlanDayImagesTableReferences
                                        ._tripIdTable(db),
                                referencedColumn:
                                    $$TripPlanDayImagesTableReferences
                                        ._tripIdTable(db)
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

typedef $$TripPlanDayImagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TripPlanDayImagesTable,
      TripPlanDayImage,
      $$TripPlanDayImagesTableFilterComposer,
      $$TripPlanDayImagesTableOrderingComposer,
      $$TripPlanDayImagesTableAnnotationComposer,
      $$TripPlanDayImagesTableCreateCompanionBuilder,
      $$TripPlanDayImagesTableUpdateCompanionBuilder,
      (TripPlanDayImage, $$TripPlanDayImagesTableReferences),
      TripPlanDayImage,
      PrefetchHooks Function({bool tripId})
    >;
typedef $$TripPlanSettingsTableCreateCompanionBuilder =
    TripPlanSettingsCompanion Function({
      Value<int> id,
      Value<String?> syncId,
      required int tripId,
      Value<bool> defaultReminderEnabled,
      Value<int> defaultReminderHour,
      Value<int> defaultReminderMinute,
      required int updatedAtMillis,
    });
typedef $$TripPlanSettingsTableUpdateCompanionBuilder =
    TripPlanSettingsCompanion Function({
      Value<int> id,
      Value<String?> syncId,
      Value<int> tripId,
      Value<bool> defaultReminderEnabled,
      Value<int> defaultReminderHour,
      Value<int> defaultReminderMinute,
      Value<int> updatedAtMillis,
    });

final class $$TripPlanSettingsTableReferences
    extends
        BaseReferences<_$AppDatabase, $TripPlanSettingsTable, TripPlanSetting> {
  $$TripPlanSettingsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TripsTable _tripIdTable(_$AppDatabase db) => db.trips.createAlias(
    $_aliasNameGenerator(db.tripPlanSettings.tripId, db.trips.id),
  );

  $$TripsTableProcessedTableManager get tripId {
    final $_column = $_itemColumn<int>('trip_id')!;

    final manager = $$TripsTableTableManager(
      $_db,
      $_db.trips,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tripIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TripPlanSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $TripPlanSettingsTable> {
  $$TripPlanSettingsTableFilterComposer({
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

  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get defaultReminderEnabled => $composableBuilder(
    column: $table.defaultReminderEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultReminderHour => $composableBuilder(
    column: $table.defaultReminderHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultReminderMinute => $composableBuilder(
    column: $table.defaultReminderMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  $$TripsTableFilterComposer get tripId {
    final $$TripsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableFilterComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripPlanSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $TripPlanSettingsTable> {
  $$TripPlanSettingsTableOrderingComposer({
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

  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get defaultReminderEnabled => $composableBuilder(
    column: $table.defaultReminderEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultReminderHour => $composableBuilder(
    column: $table.defaultReminderHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultReminderMinute => $composableBuilder(
    column: $table.defaultReminderMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  $$TripsTableOrderingComposer get tripId {
    final $$TripsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableOrderingComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripPlanSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TripPlanSettingsTable> {
  $$TripPlanSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<bool> get defaultReminderEnabled => $composableBuilder(
    column: $table.defaultReminderEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultReminderHour => $composableBuilder(
    column: $table.defaultReminderHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultReminderMinute => $composableBuilder(
    column: $table.defaultReminderMinute,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => column,
  );

  $$TripsTableAnnotationComposer get tripId {
    final $$TripsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripsTableAnnotationComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripPlanSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TripPlanSettingsTable,
          TripPlanSetting,
          $$TripPlanSettingsTableFilterComposer,
          $$TripPlanSettingsTableOrderingComposer,
          $$TripPlanSettingsTableAnnotationComposer,
          $$TripPlanSettingsTableCreateCompanionBuilder,
          $$TripPlanSettingsTableUpdateCompanionBuilder,
          (TripPlanSetting, $$TripPlanSettingsTableReferences),
          TripPlanSetting,
          PrefetchHooks Function({bool tripId})
        > {
  $$TripPlanSettingsTableTableManager(
    _$AppDatabase db,
    $TripPlanSettingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TripPlanSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TripPlanSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TripPlanSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> syncId = const Value.absent(),
                Value<int> tripId = const Value.absent(),
                Value<bool> defaultReminderEnabled = const Value.absent(),
                Value<int> defaultReminderHour = const Value.absent(),
                Value<int> defaultReminderMinute = const Value.absent(),
                Value<int> updatedAtMillis = const Value.absent(),
              }) => TripPlanSettingsCompanion(
                id: id,
                syncId: syncId,
                tripId: tripId,
                defaultReminderEnabled: defaultReminderEnabled,
                defaultReminderHour: defaultReminderHour,
                defaultReminderMinute: defaultReminderMinute,
                updatedAtMillis: updatedAtMillis,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> syncId = const Value.absent(),
                required int tripId,
                Value<bool> defaultReminderEnabled = const Value.absent(),
                Value<int> defaultReminderHour = const Value.absent(),
                Value<int> defaultReminderMinute = const Value.absent(),
                required int updatedAtMillis,
              }) => TripPlanSettingsCompanion.insert(
                id: id,
                syncId: syncId,
                tripId: tripId,
                defaultReminderEnabled: defaultReminderEnabled,
                defaultReminderHour: defaultReminderHour,
                defaultReminderMinute: defaultReminderMinute,
                updatedAtMillis: updatedAtMillis,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TripPlanSettingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tripId = false}) {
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
                    if (tripId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.tripId,
                                referencedTable:
                                    $$TripPlanSettingsTableReferences
                                        ._tripIdTable(db),
                                referencedColumn:
                                    $$TripPlanSettingsTableReferences
                                        ._tripIdTable(db)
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

typedef $$TripPlanSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TripPlanSettingsTable,
      TripPlanSetting,
      $$TripPlanSettingsTableFilterComposer,
      $$TripPlanSettingsTableOrderingComposer,
      $$TripPlanSettingsTableAnnotationComposer,
      $$TripPlanSettingsTableCreateCompanionBuilder,
      $$TripPlanSettingsTableUpdateCompanionBuilder,
      (TripPlanSetting, $$TripPlanSettingsTableReferences),
      TripPlanSetting,
      PrefetchHooks Function({bool tripId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TripsTableTableManager get trips =>
      $$TripsTableTableManager(_db, _db.trips);
  $$PersonsTableTableManager get persons =>
      $$PersonsTableTableManager(_db, _db.persons);
  $$ExpensesTableTableManager get expenses =>
      $$ExpensesTableTableManager(_db, _db.expenses);
  $$ExpenseAllocationsTableTableManager get expenseAllocations =>
      $$ExpenseAllocationsTableTableManager(_db, _db.expenseAllocations);
  $$TripPackingItemsTableTableManager get tripPackingItems =>
      $$TripPackingItemsTableTableManager(_db, _db.tripPackingItems);
  $$TripChecklistItemsTableTableManager get tripChecklistItems =>
      $$TripChecklistItemsTableTableManager(_db, _db.tripChecklistItems);
  $$TripPlanDaysTableTableManager get tripPlanDays =>
      $$TripPlanDaysTableTableManager(_db, _db.tripPlanDays);
  $$TripPlanDayImagesTableTableManager get tripPlanDayImages =>
      $$TripPlanDayImagesTableTableManager(_db, _db.tripPlanDayImages);
  $$TripPlanSettingsTableTableManager get tripPlanSettings =>
      $$TripPlanSettingsTableTableManager(_db, _db.tripPlanSettings);
}
