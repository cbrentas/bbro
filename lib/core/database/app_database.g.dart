// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $EventLogTable extends EventLog
    with TableInfo<$EventLogTable, EventLogData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EventLogTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eventTypeMeta = const VerificationMeta(
    'eventType',
  );
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    eventType,
    occurredAt,
    payload,
    isSynced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'event_log';
  @override
  VerificationContext validateIntegrity(
    Insertable<EventLogData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('event_type')) {
      context.handle(
        _eventTypeMeta,
        eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EventLogData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EventLogData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      eventType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_type'],
      )!,
      occurredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}occurred_at'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
    );
  }

  @override
  $EventLogTable createAlias(String alias) {
    return $EventLogTable(attachedDatabase, alias);
  }
}

class EventLogData extends DataClass implements Insertable<EventLogData> {
  final int id;
  final String sessionId;
  final String eventType;
  final DateTime occurredAt;
  final String payload;
  final bool isSynced;
  const EventLogData({
    required this.id,
    required this.sessionId,
    required this.eventType,
    required this.occurredAt,
    required this.payload,
    required this.isSynced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['event_type'] = Variable<String>(eventType);
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    map['payload'] = Variable<String>(payload);
    map['is_synced'] = Variable<bool>(isSynced);
    return map;
  }

  EventLogCompanion toCompanion(bool nullToAbsent) {
    return EventLogCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      eventType: Value(eventType),
      occurredAt: Value(occurredAt),
      payload: Value(payload),
      isSynced: Value(isSynced),
    );
  }

  factory EventLogData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EventLogData(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      eventType: serializer.fromJson<String>(json['eventType']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
      payload: serializer.fromJson<String>(json['payload']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'eventType': serializer.toJson<String>(eventType),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
      'payload': serializer.toJson<String>(payload),
      'isSynced': serializer.toJson<bool>(isSynced),
    };
  }

  EventLogData copyWith({
    int? id,
    String? sessionId,
    String? eventType,
    DateTime? occurredAt,
    String? payload,
    bool? isSynced,
  }) => EventLogData(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    eventType: eventType ?? this.eventType,
    occurredAt: occurredAt ?? this.occurredAt,
    payload: payload ?? this.payload,
    isSynced: isSynced ?? this.isSynced,
  );
  EventLogData copyWithCompanion(EventLogCompanion data) {
    return EventLogData(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
      payload: data.payload.present ? data.payload.value : this.payload,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EventLogData(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('eventType: $eventType, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('payload: $payload, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, sessionId, eventType, occurredAt, payload, isSynced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EventLogData &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.eventType == this.eventType &&
          other.occurredAt == this.occurredAt &&
          other.payload == this.payload &&
          other.isSynced == this.isSynced);
}

class EventLogCompanion extends UpdateCompanion<EventLogData> {
  final Value<int> id;
  final Value<String> sessionId;
  final Value<String> eventType;
  final Value<DateTime> occurredAt;
  final Value<String> payload;
  final Value<bool> isSynced;
  const EventLogCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.eventType = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.payload = const Value.absent(),
    this.isSynced = const Value.absent(),
  });
  EventLogCompanion.insert({
    this.id = const Value.absent(),
    required String sessionId,
    required String eventType,
    required DateTime occurredAt,
    required String payload,
    this.isSynced = const Value.absent(),
  }) : sessionId = Value(sessionId),
       eventType = Value(eventType),
       occurredAt = Value(occurredAt),
       payload = Value(payload);
  static Insertable<EventLogData> custom({
    Expression<int>? id,
    Expression<String>? sessionId,
    Expression<String>? eventType,
    Expression<DateTime>? occurredAt,
    Expression<String>? payload,
    Expression<bool>? isSynced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (eventType != null) 'event_type': eventType,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (payload != null) 'payload': payload,
      if (isSynced != null) 'is_synced': isSynced,
    });
  }

  EventLogCompanion copyWith({
    Value<int>? id,
    Value<String>? sessionId,
    Value<String>? eventType,
    Value<DateTime>? occurredAt,
    Value<String>? payload,
    Value<bool>? isSynced,
  }) {
    return EventLogCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      eventType: eventType ?? this.eventType,
      occurredAt: occurredAt ?? this.occurredAt,
      payload: payload ?? this.payload,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EventLogCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('eventType: $eventType, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('payload: $payload, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }
}

class $SessionsTable extends Sessions with TableInfo<$SessionsTable, Session> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gymNameMeta = const VerificationMeta(
    'gymName',
  );
  @override
  late final GeneratedColumn<String> gymName = GeneratedColumn<String>(
    'gym_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalSendsMeta = const VerificationMeta(
    'totalSends',
  );
  @override
  late final GeneratedColumn<int> totalSends = GeneratedColumn<int>(
    'total_sends',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _maxGradeMeta = const VerificationMeta(
    'maxGrade',
  );
  @override
  late final GeneratedColumn<String> maxGrade = GeneratedColumn<String>(
    'max_grade',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _derivedVPointsMeta = const VerificationMeta(
    'derivedVPoints',
  );
  @override
  late final GeneratedColumn<int> derivedVPoints = GeneratedColumn<int>(
    'derived_v_points',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startedAt,
    endedAt,
    status,
    title,
    gymName,
    totalSends,
    maxGrade,
    derivedVPoints,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Session> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('gym_name')) {
      context.handle(
        _gymNameMeta,
        gymName.isAcceptableOrUnknown(data['gym_name']!, _gymNameMeta),
      );
    }
    if (data.containsKey('total_sends')) {
      context.handle(
        _totalSendsMeta,
        totalSends.isAcceptableOrUnknown(data['total_sends']!, _totalSendsMeta),
      );
    }
    if (data.containsKey('max_grade')) {
      context.handle(
        _maxGradeMeta,
        maxGrade.isAcceptableOrUnknown(data['max_grade']!, _maxGradeMeta),
      );
    }
    if (data.containsKey('derived_v_points')) {
      context.handle(
        _derivedVPointsMeta,
        derivedVPoints.isAcceptableOrUnknown(
          data['derived_v_points']!,
          _derivedVPointsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Session map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Session(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      gymName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gym_name'],
      ),
      totalSends: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_sends'],
      )!,
      maxGrade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}max_grade'],
      ),
      derivedVPoints: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}derived_v_points'],
      )!,
    );
  }

  @override
  $SessionsTable createAlias(String alias) {
    return $SessionsTable(attachedDatabase, alias);
  }
}

class Session extends DataClass implements Insertable<Session> {
  final String id;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String status;
  final String? title;
  final String? gymName;
  final int totalSends;
  final String? maxGrade;
  final int derivedVPoints;
  const Session({
    required this.id,
    required this.startedAt,
    this.endedAt,
    required this.status,
    this.title,
    this.gymName,
    required this.totalSends,
    this.maxGrade,
    required this.derivedVPoints,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || gymName != null) {
      map['gym_name'] = Variable<String>(gymName);
    }
    map['total_sends'] = Variable<int>(totalSends);
    if (!nullToAbsent || maxGrade != null) {
      map['max_grade'] = Variable<String>(maxGrade);
    }
    map['derived_v_points'] = Variable<int>(derivedVPoints);
    return map;
  }

  SessionsCompanion toCompanion(bool nullToAbsent) {
    return SessionsCompanion(
      id: Value(id),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      status: Value(status),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      gymName: gymName == null && nullToAbsent
          ? const Value.absent()
          : Value(gymName),
      totalSends: Value(totalSends),
      maxGrade: maxGrade == null && nullToAbsent
          ? const Value.absent()
          : Value(maxGrade),
      derivedVPoints: Value(derivedVPoints),
    );
  }

  factory Session.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Session(
      id: serializer.fromJson<String>(json['id']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      status: serializer.fromJson<String>(json['status']),
      title: serializer.fromJson<String?>(json['title']),
      gymName: serializer.fromJson<String?>(json['gymName']),
      totalSends: serializer.fromJson<int>(json['totalSends']),
      maxGrade: serializer.fromJson<String?>(json['maxGrade']),
      derivedVPoints: serializer.fromJson<int>(json['derivedVPoints']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'status': serializer.toJson<String>(status),
      'title': serializer.toJson<String?>(title),
      'gymName': serializer.toJson<String?>(gymName),
      'totalSends': serializer.toJson<int>(totalSends),
      'maxGrade': serializer.toJson<String?>(maxGrade),
      'derivedVPoints': serializer.toJson<int>(derivedVPoints),
    };
  }

  Session copyWith({
    String? id,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    String? status,
    Value<String?> title = const Value.absent(),
    Value<String?> gymName = const Value.absent(),
    int? totalSends,
    Value<String?> maxGrade = const Value.absent(),
    int? derivedVPoints,
  }) => Session(
    id: id ?? this.id,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    status: status ?? this.status,
    title: title.present ? title.value : this.title,
    gymName: gymName.present ? gymName.value : this.gymName,
    totalSends: totalSends ?? this.totalSends,
    maxGrade: maxGrade.present ? maxGrade.value : this.maxGrade,
    derivedVPoints: derivedVPoints ?? this.derivedVPoints,
  );
  Session copyWithCompanion(SessionsCompanion data) {
    return Session(
      id: data.id.present ? data.id.value : this.id,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      status: data.status.present ? data.status.value : this.status,
      title: data.title.present ? data.title.value : this.title,
      gymName: data.gymName.present ? data.gymName.value : this.gymName,
      totalSends: data.totalSends.present
          ? data.totalSends.value
          : this.totalSends,
      maxGrade: data.maxGrade.present ? data.maxGrade.value : this.maxGrade,
      derivedVPoints: data.derivedVPoints.present
          ? data.derivedVPoints.value
          : this.derivedVPoints,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Session(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('status: $status, ')
          ..write('title: $title, ')
          ..write('gymName: $gymName, ')
          ..write('totalSends: $totalSends, ')
          ..write('maxGrade: $maxGrade, ')
          ..write('derivedVPoints: $derivedVPoints')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    startedAt,
    endedAt,
    status,
    title,
    gymName,
    totalSends,
    maxGrade,
    derivedVPoints,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Session &&
          other.id == this.id &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.status == this.status &&
          other.title == this.title &&
          other.gymName == this.gymName &&
          other.totalSends == this.totalSends &&
          other.maxGrade == this.maxGrade &&
          other.derivedVPoints == this.derivedVPoints);
}

class SessionsCompanion extends UpdateCompanion<Session> {
  final Value<String> id;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<String> status;
  final Value<String?> title;
  final Value<String?> gymName;
  final Value<int> totalSends;
  final Value<String?> maxGrade;
  final Value<int> derivedVPoints;
  final Value<int> rowid;
  const SessionsCompanion({
    this.id = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.title = const Value.absent(),
    this.gymName = const Value.absent(),
    this.totalSends = const Value.absent(),
    this.maxGrade = const Value.absent(),
    this.derivedVPoints = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionsCompanion.insert({
    required String id,
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    required String status,
    this.title = const Value.absent(),
    this.gymName = const Value.absent(),
    this.totalSends = const Value.absent(),
    this.maxGrade = const Value.absent(),
    this.derivedVPoints = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       startedAt = Value(startedAt),
       status = Value(status);
  static Insertable<Session> custom({
    Expression<String>? id,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<String>? status,
    Expression<String>? title,
    Expression<String>? gymName,
    Expression<int>? totalSends,
    Expression<String>? maxGrade,
    Expression<int>? derivedVPoints,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (status != null) 'status': status,
      if (title != null) 'title': title,
      if (gymName != null) 'gym_name': gymName,
      if (totalSends != null) 'total_sends': totalSends,
      if (maxGrade != null) 'max_grade': maxGrade,
      if (derivedVPoints != null) 'derived_v_points': derivedVPoints,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<String>? status,
    Value<String?>? title,
    Value<String?>? gymName,
    Value<int>? totalSends,
    Value<String?>? maxGrade,
    Value<int>? derivedVPoints,
    Value<int>? rowid,
  }) {
    return SessionsCompanion(
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      status: status ?? this.status,
      title: title ?? this.title,
      gymName: gymName ?? this.gymName,
      totalSends: totalSends ?? this.totalSends,
      maxGrade: maxGrade ?? this.maxGrade,
      derivedVPoints: derivedVPoints ?? this.derivedVPoints,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (gymName.present) {
      map['gym_name'] = Variable<String>(gymName.value);
    }
    if (totalSends.present) {
      map['total_sends'] = Variable<int>(totalSends.value);
    }
    if (maxGrade.present) {
      map['max_grade'] = Variable<String>(maxGrade.value);
    }
    if (derivedVPoints.present) {
      map['derived_v_points'] = Variable<int>(derivedVPoints.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionsCompanion(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('status: $status, ')
          ..write('title: $title, ')
          ..write('gymName: $gymName, ')
          ..write('totalSends: $totalSends, ')
          ..write('maxGrade: $maxGrade, ')
          ..write('derivedVPoints: $derivedVPoints, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClimbsTable extends Climbs with TableInfo<$ClimbsTable, Climb> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClimbsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id)',
    ),
  );
  static const VerificationMeta _gradeMeta = const VerificationMeta('grade');
  @override
  late final GeneratedColumn<String> grade = GeneratedColumn<String>(
    'grade',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradeValueMeta = const VerificationMeta(
    'gradeValue',
  );
  @override
  late final GeneratedColumn<int> gradeValue = GeneratedColumn<int>(
    'grade_value',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  @override
  late final GeneratedColumn<DateTime> loggedAt = GeneratedColumn<DateTime>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isUndoneMeta = const VerificationMeta(
    'isUndone',
  );
  @override
  late final GeneratedColumn<bool> isUndone = GeneratedColumn<bool>(
    'is_undone',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_undone" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    grade,
    gradeValue,
    loggedAt,
    isUndone,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'climbs';
  @override
  VerificationContext validateIntegrity(
    Insertable<Climb> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('grade')) {
      context.handle(
        _gradeMeta,
        grade.isAcceptableOrUnknown(data['grade']!, _gradeMeta),
      );
    } else if (isInserting) {
      context.missing(_gradeMeta);
    }
    if (data.containsKey('grade_value')) {
      context.handle(
        _gradeValueMeta,
        gradeValue.isAcceptableOrUnknown(data['grade_value']!, _gradeValueMeta),
      );
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
    }
    if (data.containsKey('is_undone')) {
      context.handle(
        _isUndoneMeta,
        isUndone.isAcceptableOrUnknown(data['is_undone']!, _isUndoneMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Climb map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Climb(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      grade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grade'],
      )!,
      gradeValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}grade_value'],
      ),
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}logged_at'],
      )!,
      isUndone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_undone'],
      )!,
    );
  }

  @override
  $ClimbsTable createAlias(String alias) {
    return $ClimbsTable(attachedDatabase, alias);
  }
}

class Climb extends DataClass implements Insertable<Climb> {
  final String id;
  final String sessionId;
  final String grade;
  final int? gradeValue;
  final DateTime loggedAt;
  final bool isUndone;
  const Climb({
    required this.id,
    required this.sessionId,
    required this.grade,
    this.gradeValue,
    required this.loggedAt,
    required this.isUndone,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['grade'] = Variable<String>(grade);
    if (!nullToAbsent || gradeValue != null) {
      map['grade_value'] = Variable<int>(gradeValue);
    }
    map['logged_at'] = Variable<DateTime>(loggedAt);
    map['is_undone'] = Variable<bool>(isUndone);
    return map;
  }

  ClimbsCompanion toCompanion(bool nullToAbsent) {
    return ClimbsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      grade: Value(grade),
      gradeValue: gradeValue == null && nullToAbsent
          ? const Value.absent()
          : Value(gradeValue),
      loggedAt: Value(loggedAt),
      isUndone: Value(isUndone),
    );
  }

  factory Climb.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Climb(
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      grade: serializer.fromJson<String>(json['grade']),
      gradeValue: serializer.fromJson<int?>(json['gradeValue']),
      loggedAt: serializer.fromJson<DateTime>(json['loggedAt']),
      isUndone: serializer.fromJson<bool>(json['isUndone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'grade': serializer.toJson<String>(grade),
      'gradeValue': serializer.toJson<int?>(gradeValue),
      'loggedAt': serializer.toJson<DateTime>(loggedAt),
      'isUndone': serializer.toJson<bool>(isUndone),
    };
  }

  Climb copyWith({
    String? id,
    String? sessionId,
    String? grade,
    Value<int?> gradeValue = const Value.absent(),
    DateTime? loggedAt,
    bool? isUndone,
  }) => Climb(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    grade: grade ?? this.grade,
    gradeValue: gradeValue.present ? gradeValue.value : this.gradeValue,
    loggedAt: loggedAt ?? this.loggedAt,
    isUndone: isUndone ?? this.isUndone,
  );
  Climb copyWithCompanion(ClimbsCompanion data) {
    return Climb(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      grade: data.grade.present ? data.grade.value : this.grade,
      gradeValue: data.gradeValue.present
          ? data.gradeValue.value
          : this.gradeValue,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      isUndone: data.isUndone.present ? data.isUndone.value : this.isUndone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Climb(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('grade: $grade, ')
          ..write('gradeValue: $gradeValue, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('isUndone: $isUndone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, sessionId, grade, gradeValue, loggedAt, isUndone);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Climb &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.grade == this.grade &&
          other.gradeValue == this.gradeValue &&
          other.loggedAt == this.loggedAt &&
          other.isUndone == this.isUndone);
}

class ClimbsCompanion extends UpdateCompanion<Climb> {
  final Value<String> id;
  final Value<String> sessionId;
  final Value<String> grade;
  final Value<int?> gradeValue;
  final Value<DateTime> loggedAt;
  final Value<bool> isUndone;
  final Value<int> rowid;
  const ClimbsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.grade = const Value.absent(),
    this.gradeValue = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.isUndone = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClimbsCompanion.insert({
    required String id,
    required String sessionId,
    required String grade,
    this.gradeValue = const Value.absent(),
    required DateTime loggedAt,
    this.isUndone = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sessionId = Value(sessionId),
       grade = Value(grade),
       loggedAt = Value(loggedAt);
  static Insertable<Climb> custom({
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<String>? grade,
    Expression<int>? gradeValue,
    Expression<DateTime>? loggedAt,
    Expression<bool>? isUndone,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (grade != null) 'grade': grade,
      if (gradeValue != null) 'grade_value': gradeValue,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (isUndone != null) 'is_undone': isUndone,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClimbsCompanion copyWith({
    Value<String>? id,
    Value<String>? sessionId,
    Value<String>? grade,
    Value<int?>? gradeValue,
    Value<DateTime>? loggedAt,
    Value<bool>? isUndone,
    Value<int>? rowid,
  }) {
    return ClimbsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      grade: grade ?? this.grade,
      gradeValue: gradeValue ?? this.gradeValue,
      loggedAt: loggedAt ?? this.loggedAt,
      isUndone: isUndone ?? this.isUndone,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (grade.present) {
      map['grade'] = Variable<String>(grade.value);
    }
    if (gradeValue.present) {
      map['grade_value'] = Variable<int>(gradeValue.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<DateTime>(loggedAt.value);
    }
    if (isUndone.present) {
      map['is_undone'] = Variable<bool>(isUndone.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClimbsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('grade: $grade, ')
          ..write('gradeValue: $gradeValue, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('isUndone: $isUndone, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LimitProjectsTable extends LimitProjects
    with TableInfo<$LimitProjectsTable, LimitProject> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LimitProjectsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _gradeMeta = const VerificationMeta('grade');
  @override
  late final GeneratedColumn<String> grade = GeneratedColumn<String>(
    'grade',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradeValueMeta = const VerificationMeta(
    'gradeValue',
  );
  @override
  late final GeneratedColumn<int> gradeValue = GeneratedColumn<int>(
    'grade_value',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _movesMeta = const VerificationMeta('moves');
  @override
  late final GeneratedColumn<int> moves = GeneratedColumn<int>(
    'moves',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sessionsMeta = const VerificationMeta(
    'sessions',
  );
  @override
  late final GeneratedColumn<int> sessions = GeneratedColumn<int>(
    'sessions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalAttemptsMeta = const VerificationMeta(
    'totalAttempts',
  );
  @override
  late final GeneratedColumn<int> totalAttempts = GeneratedColumn<int>(
    'total_attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _percentageCompleteMeta =
      const VerificationMeta('percentageComplete');
  @override
  late final GeneratedColumn<double> percentageComplete =
      GeneratedColumn<double>(
        'percentage_complete',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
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
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    grade,
    gradeValue,
    moves,
    sessions,
    totalAttempts,
    percentageComplete,
    createdAt,
    updatedAt,
    isCompleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'limit_projects';
  @override
  VerificationContext validateIntegrity(
    Insertable<LimitProject> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('grade')) {
      context.handle(
        _gradeMeta,
        grade.isAcceptableOrUnknown(data['grade']!, _gradeMeta),
      );
    } else if (isInserting) {
      context.missing(_gradeMeta);
    }
    if (data.containsKey('grade_value')) {
      context.handle(
        _gradeValueMeta,
        gradeValue.isAcceptableOrUnknown(data['grade_value']!, _gradeValueMeta),
      );
    }
    if (data.containsKey('moves')) {
      context.handle(
        _movesMeta,
        moves.isAcceptableOrUnknown(data['moves']!, _movesMeta),
      );
    }
    if (data.containsKey('sessions')) {
      context.handle(
        _sessionsMeta,
        sessions.isAcceptableOrUnknown(data['sessions']!, _sessionsMeta),
      );
    }
    if (data.containsKey('total_attempts')) {
      context.handle(
        _totalAttemptsMeta,
        totalAttempts.isAcceptableOrUnknown(
          data['total_attempts']!,
          _totalAttemptsMeta,
        ),
      );
    }
    if (data.containsKey('percentage_complete')) {
      context.handle(
        _percentageCompleteMeta,
        percentageComplete.isAcceptableOrUnknown(
          data['percentage_complete']!,
          _percentageCompleteMeta,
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
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LimitProject map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LimitProject(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      grade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grade'],
      )!,
      gradeValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}grade_value'],
      ),
      moves: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}moves'],
      ),
      sessions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sessions'],
      )!,
      totalAttempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_attempts'],
      )!,
      percentageComplete: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}percentage_complete'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
    );
  }

  @override
  $LimitProjectsTable createAlias(String alias) {
    return $LimitProjectsTable(attachedDatabase, alias);
  }
}

class LimitProject extends DataClass implements Insertable<LimitProject> {
  final String id;
  final String title;
  final String grade;
  final int? gradeValue;
  final int? moves;
  final int sessions;
  final int totalAttempts;
  final double percentageComplete;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isCompleted;
  const LimitProject({
    required this.id,
    required this.title,
    required this.grade,
    this.gradeValue,
    this.moves,
    required this.sessions,
    required this.totalAttempts,
    required this.percentageComplete,
    required this.createdAt,
    required this.updatedAt,
    required this.isCompleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['grade'] = Variable<String>(grade);
    if (!nullToAbsent || gradeValue != null) {
      map['grade_value'] = Variable<int>(gradeValue);
    }
    if (!nullToAbsent || moves != null) {
      map['moves'] = Variable<int>(moves);
    }
    map['sessions'] = Variable<int>(sessions);
    map['total_attempts'] = Variable<int>(totalAttempts);
    map['percentage_complete'] = Variable<double>(percentageComplete);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_completed'] = Variable<bool>(isCompleted);
    return map;
  }

  LimitProjectsCompanion toCompanion(bool nullToAbsent) {
    return LimitProjectsCompanion(
      id: Value(id),
      title: Value(title),
      grade: Value(grade),
      gradeValue: gradeValue == null && nullToAbsent
          ? const Value.absent()
          : Value(gradeValue),
      moves: moves == null && nullToAbsent
          ? const Value.absent()
          : Value(moves),
      sessions: Value(sessions),
      totalAttempts: Value(totalAttempts),
      percentageComplete: Value(percentageComplete),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isCompleted: Value(isCompleted),
    );
  }

  factory LimitProject.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LimitProject(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      grade: serializer.fromJson<String>(json['grade']),
      gradeValue: serializer.fromJson<int?>(json['gradeValue']),
      moves: serializer.fromJson<int?>(json['moves']),
      sessions: serializer.fromJson<int>(json['sessions']),
      totalAttempts: serializer.fromJson<int>(json['totalAttempts']),
      percentageComplete: serializer.fromJson<double>(
        json['percentageComplete'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'grade': serializer.toJson<String>(grade),
      'gradeValue': serializer.toJson<int?>(gradeValue),
      'moves': serializer.toJson<int?>(moves),
      'sessions': serializer.toJson<int>(sessions),
      'totalAttempts': serializer.toJson<int>(totalAttempts),
      'percentageComplete': serializer.toJson<double>(percentageComplete),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isCompleted': serializer.toJson<bool>(isCompleted),
    };
  }

  LimitProject copyWith({
    String? id,
    String? title,
    String? grade,
    Value<int?> gradeValue = const Value.absent(),
    Value<int?> moves = const Value.absent(),
    int? sessions,
    int? totalAttempts,
    double? percentageComplete,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isCompleted,
  }) => LimitProject(
    id: id ?? this.id,
    title: title ?? this.title,
    grade: grade ?? this.grade,
    gradeValue: gradeValue.present ? gradeValue.value : this.gradeValue,
    moves: moves.present ? moves.value : this.moves,
    sessions: sessions ?? this.sessions,
    totalAttempts: totalAttempts ?? this.totalAttempts,
    percentageComplete: percentageComplete ?? this.percentageComplete,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isCompleted: isCompleted ?? this.isCompleted,
  );
  LimitProject copyWithCompanion(LimitProjectsCompanion data) {
    return LimitProject(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      grade: data.grade.present ? data.grade.value : this.grade,
      gradeValue: data.gradeValue.present
          ? data.gradeValue.value
          : this.gradeValue,
      moves: data.moves.present ? data.moves.value : this.moves,
      sessions: data.sessions.present ? data.sessions.value : this.sessions,
      totalAttempts: data.totalAttempts.present
          ? data.totalAttempts.value
          : this.totalAttempts,
      percentageComplete: data.percentageComplete.present
          ? data.percentageComplete.value
          : this.percentageComplete,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LimitProject(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('grade: $grade, ')
          ..write('gradeValue: $gradeValue, ')
          ..write('moves: $moves, ')
          ..write('sessions: $sessions, ')
          ..write('totalAttempts: $totalAttempts, ')
          ..write('percentageComplete: $percentageComplete, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isCompleted: $isCompleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    grade,
    gradeValue,
    moves,
    sessions,
    totalAttempts,
    percentageComplete,
    createdAt,
    updatedAt,
    isCompleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LimitProject &&
          other.id == this.id &&
          other.title == this.title &&
          other.grade == this.grade &&
          other.gradeValue == this.gradeValue &&
          other.moves == this.moves &&
          other.sessions == this.sessions &&
          other.totalAttempts == this.totalAttempts &&
          other.percentageComplete == this.percentageComplete &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isCompleted == this.isCompleted);
}

class LimitProjectsCompanion extends UpdateCompanion<LimitProject> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> grade;
  final Value<int?> gradeValue;
  final Value<int?> moves;
  final Value<int> sessions;
  final Value<int> totalAttempts;
  final Value<double> percentageComplete;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isCompleted;
  final Value<int> rowid;
  const LimitProjectsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.grade = const Value.absent(),
    this.gradeValue = const Value.absent(),
    this.moves = const Value.absent(),
    this.sessions = const Value.absent(),
    this.totalAttempts = const Value.absent(),
    this.percentageComplete = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LimitProjectsCompanion.insert({
    required String id,
    required String title,
    required String grade,
    this.gradeValue = const Value.absent(),
    this.moves = const Value.absent(),
    this.sessions = const Value.absent(),
    this.totalAttempts = const Value.absent(),
    this.percentageComplete = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isCompleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       grade = Value(grade),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LimitProject> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? grade,
    Expression<int>? gradeValue,
    Expression<int>? moves,
    Expression<int>? sessions,
    Expression<int>? totalAttempts,
    Expression<double>? percentageComplete,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isCompleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (grade != null) 'grade': grade,
      if (gradeValue != null) 'grade_value': gradeValue,
      if (moves != null) 'moves': moves,
      if (sessions != null) 'sessions': sessions,
      if (totalAttempts != null) 'total_attempts': totalAttempts,
      if (percentageComplete != null) 'percentage_complete': percentageComplete,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LimitProjectsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? grade,
    Value<int?>? gradeValue,
    Value<int?>? moves,
    Value<int>? sessions,
    Value<int>? totalAttempts,
    Value<double>? percentageComplete,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isCompleted,
    Value<int>? rowid,
  }) {
    return LimitProjectsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      grade: grade ?? this.grade,
      gradeValue: gradeValue ?? this.gradeValue,
      moves: moves ?? this.moves,
      sessions: sessions ?? this.sessions,
      totalAttempts: totalAttempts ?? this.totalAttempts,
      percentageComplete: percentageComplete ?? this.percentageComplete,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isCompleted: isCompleted ?? this.isCompleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (grade.present) {
      map['grade'] = Variable<String>(grade.value);
    }
    if (gradeValue.present) {
      map['grade_value'] = Variable<int>(gradeValue.value);
    }
    if (moves.present) {
      map['moves'] = Variable<int>(moves.value);
    }
    if (sessions.present) {
      map['sessions'] = Variable<int>(sessions.value);
    }
    if (totalAttempts.present) {
      map['total_attempts'] = Variable<int>(totalAttempts.value);
    }
    if (percentageComplete.present) {
      map['percentage_complete'] = Variable<double>(percentageComplete.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LimitProjectsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('grade: $grade, ')
          ..write('gradeValue: $gradeValue, ')
          ..write('moves: $moves, ')
          ..write('sessions: $sessions, ')
          ..write('totalAttempts: $totalAttempts, ')
          ..write('percentageComplete: $percentageComplete, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LimitAttemptsTable extends LimitAttempts
    with TableInfo<$LimitAttemptsTable, LimitAttempt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LimitAttemptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES limit_projects (id)',
    ),
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id)',
    ),
  );
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  @override
  late final GeneratedColumn<DateTime> loggedAt = GeneratedColumn<DateTime>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _percentageMeta = const VerificationMeta(
    'percentage',
  );
  @override
  late final GeneratedColumn<int> percentage = GeneratedColumn<int>(
    'percentage',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    projectId,
    sessionId,
    loggedAt,
    percentage,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'limit_attempts';
  @override
  VerificationContext validateIntegrity(
    Insertable<LimitAttempt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
    }
    if (data.containsKey('percentage')) {
      context.handle(
        _percentageMeta,
        percentage.isAcceptableOrUnknown(data['percentage']!, _percentageMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LimitAttempt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LimitAttempt(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}logged_at'],
      )!,
      percentage: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}percentage'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $LimitAttemptsTable createAlias(String alias) {
    return $LimitAttemptsTable(attachedDatabase, alias);
  }
}

class LimitAttempt extends DataClass implements Insertable<LimitAttempt> {
  final String id;
  final String projectId;
  final String sessionId;
  final DateTime loggedAt;
  final int? percentage;
  final String? notes;
  const LimitAttempt({
    required this.id,
    required this.projectId,
    required this.sessionId,
    required this.loggedAt,
    this.percentage,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['project_id'] = Variable<String>(projectId);
    map['session_id'] = Variable<String>(sessionId);
    map['logged_at'] = Variable<DateTime>(loggedAt);
    if (!nullToAbsent || percentage != null) {
      map['percentage'] = Variable<int>(percentage);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  LimitAttemptsCompanion toCompanion(bool nullToAbsent) {
    return LimitAttemptsCompanion(
      id: Value(id),
      projectId: Value(projectId),
      sessionId: Value(sessionId),
      loggedAt: Value(loggedAt),
      percentage: percentage == null && nullToAbsent
          ? const Value.absent()
          : Value(percentage),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory LimitAttempt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LimitAttempt(
      id: serializer.fromJson<String>(json['id']),
      projectId: serializer.fromJson<String>(json['projectId']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      loggedAt: serializer.fromJson<DateTime>(json['loggedAt']),
      percentage: serializer.fromJson<int?>(json['percentage']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'projectId': serializer.toJson<String>(projectId),
      'sessionId': serializer.toJson<String>(sessionId),
      'loggedAt': serializer.toJson<DateTime>(loggedAt),
      'percentage': serializer.toJson<int?>(percentage),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  LimitAttempt copyWith({
    String? id,
    String? projectId,
    String? sessionId,
    DateTime? loggedAt,
    Value<int?> percentage = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => LimitAttempt(
    id: id ?? this.id,
    projectId: projectId ?? this.projectId,
    sessionId: sessionId ?? this.sessionId,
    loggedAt: loggedAt ?? this.loggedAt,
    percentage: percentage.present ? percentage.value : this.percentage,
    notes: notes.present ? notes.value : this.notes,
  );
  LimitAttempt copyWithCompanion(LimitAttemptsCompanion data) {
    return LimitAttempt(
      id: data.id.present ? data.id.value : this.id,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      percentage: data.percentage.present
          ? data.percentage.value
          : this.percentage,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LimitAttempt(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('sessionId: $sessionId, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('percentage: $percentage, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, projectId, sessionId, loggedAt, percentage, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LimitAttempt &&
          other.id == this.id &&
          other.projectId == this.projectId &&
          other.sessionId == this.sessionId &&
          other.loggedAt == this.loggedAt &&
          other.percentage == this.percentage &&
          other.notes == this.notes);
}

class LimitAttemptsCompanion extends UpdateCompanion<LimitAttempt> {
  final Value<String> id;
  final Value<String> projectId;
  final Value<String> sessionId;
  final Value<DateTime> loggedAt;
  final Value<int?> percentage;
  final Value<String?> notes;
  final Value<int> rowid;
  const LimitAttemptsCompanion({
    this.id = const Value.absent(),
    this.projectId = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.percentage = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LimitAttemptsCompanion.insert({
    required String id,
    required String projectId,
    required String sessionId,
    required DateTime loggedAt,
    this.percentage = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       projectId = Value(projectId),
       sessionId = Value(sessionId),
       loggedAt = Value(loggedAt);
  static Insertable<LimitAttempt> custom({
    Expression<String>? id,
    Expression<String>? projectId,
    Expression<String>? sessionId,
    Expression<DateTime>? loggedAt,
    Expression<int>? percentage,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (projectId != null) 'project_id': projectId,
      if (sessionId != null) 'session_id': sessionId,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (percentage != null) 'percentage': percentage,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LimitAttemptsCompanion copyWith({
    Value<String>? id,
    Value<String>? projectId,
    Value<String>? sessionId,
    Value<DateTime>? loggedAt,
    Value<int?>? percentage,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return LimitAttemptsCompanion(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      sessionId: sessionId ?? this.sessionId,
      loggedAt: loggedAt ?? this.loggedAt,
      percentage: percentage ?? this.percentage,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<DateTime>(loggedAt.value);
    }
    if (percentage.present) {
      map['percentage'] = Variable<int>(percentage.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LimitAttemptsCompanion(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('sessionId: $sessionId, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('percentage: $percentage, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $EventLogTable eventLog = $EventLogTable(this);
  late final $SessionsTable sessions = $SessionsTable(this);
  late final $ClimbsTable climbs = $ClimbsTable(this);
  late final $LimitProjectsTable limitProjects = $LimitProjectsTable(this);
  late final $LimitAttemptsTable limitAttempts = $LimitAttemptsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    eventLog,
    sessions,
    climbs,
    limitProjects,
    limitAttempts,
  ];
}

typedef $$EventLogTableCreateCompanionBuilder =
    EventLogCompanion Function({
      Value<int> id,
      required String sessionId,
      required String eventType,
      required DateTime occurredAt,
      required String payload,
      Value<bool> isSynced,
    });
typedef $$EventLogTableUpdateCompanionBuilder =
    EventLogCompanion Function({
      Value<int> id,
      Value<String> sessionId,
      Value<String> eventType,
      Value<DateTime> occurredAt,
      Value<String> payload,
      Value<bool> isSynced,
    });

class $$EventLogTableFilterComposer
    extends Composer<_$AppDatabase, $EventLogTable> {
  $$EventLogTableFilterComposer({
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

  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EventLogTableOrderingComposer
    extends Composer<_$AppDatabase, $EventLogTable> {
  $$EventLogTableOrderingComposer({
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

  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EventLogTableAnnotationComposer
    extends Composer<_$AppDatabase, $EventLogTable> {
  $$EventLogTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);
}

class $$EventLogTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EventLogTable,
          EventLogData,
          $$EventLogTableFilterComposer,
          $$EventLogTableOrderingComposer,
          $$EventLogTableAnnotationComposer,
          $$EventLogTableCreateCompanionBuilder,
          $$EventLogTableUpdateCompanionBuilder,
          (
            EventLogData,
            BaseReferences<_$AppDatabase, $EventLogTable, EventLogData>,
          ),
          EventLogData,
          PrefetchHooks Function()
        > {
  $$EventLogTableTableManager(_$AppDatabase db, $EventLogTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EventLogTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EventLogTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EventLogTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> eventType = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => EventLogCompanion(
                id: id,
                sessionId: sessionId,
                eventType: eventType,
                occurredAt: occurredAt,
                payload: payload,
                isSynced: isSynced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String sessionId,
                required String eventType,
                required DateTime occurredAt,
                required String payload,
                Value<bool> isSynced = const Value.absent(),
              }) => EventLogCompanion.insert(
                id: id,
                sessionId: sessionId,
                eventType: eventType,
                occurredAt: occurredAt,
                payload: payload,
                isSynced: isSynced,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EventLogTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EventLogTable,
      EventLogData,
      $$EventLogTableFilterComposer,
      $$EventLogTableOrderingComposer,
      $$EventLogTableAnnotationComposer,
      $$EventLogTableCreateCompanionBuilder,
      $$EventLogTableUpdateCompanionBuilder,
      (
        EventLogData,
        BaseReferences<_$AppDatabase, $EventLogTable, EventLogData>,
      ),
      EventLogData,
      PrefetchHooks Function()
    >;
typedef $$SessionsTableCreateCompanionBuilder =
    SessionsCompanion Function({
      required String id,
      required DateTime startedAt,
      Value<DateTime?> endedAt,
      required String status,
      Value<String?> title,
      Value<String?> gymName,
      Value<int> totalSends,
      Value<String?> maxGrade,
      Value<int> derivedVPoints,
      Value<int> rowid,
    });
typedef $$SessionsTableUpdateCompanionBuilder =
    SessionsCompanion Function({
      Value<String> id,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
      Value<String> status,
      Value<String?> title,
      Value<String?> gymName,
      Value<int> totalSends,
      Value<String?> maxGrade,
      Value<int> derivedVPoints,
      Value<int> rowid,
    });

final class $$SessionsTableReferences
    extends BaseReferences<_$AppDatabase, $SessionsTable, Session> {
  $$SessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ClimbsTable, List<Climb>> _climbsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.climbs,
    aliasName: $_aliasNameGenerator(db.sessions.id, db.climbs.sessionId),
  );

  $$ClimbsTableProcessedTableManager get climbsRefs {
    final manager = $$ClimbsTableTableManager(
      $_db,
      $_db.climbs,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_climbsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LimitAttemptsTable, List<LimitAttempt>>
  _limitAttemptsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.limitAttempts,
    aliasName: $_aliasNameGenerator(db.sessions.id, db.limitAttempts.sessionId),
  );

  $$LimitAttemptsTableProcessedTableManager get limitAttemptsRefs {
    final manager = $$LimitAttemptsTableTableManager(
      $_db,
      $_db.limitAttempts,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_limitAttemptsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SessionsTableFilterComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gymName => $composableBuilder(
    column: $table.gymName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalSends => $composableBuilder(
    column: $table.totalSends,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get maxGrade => $composableBuilder(
    column: $table.maxGrade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get derivedVPoints => $composableBuilder(
    column: $table.derivedVPoints,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> climbsRefs(
    Expression<bool> Function($$ClimbsTableFilterComposer f) f,
  ) {
    final $$ClimbsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.climbs,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClimbsTableFilterComposer(
            $db: $db,
            $table: $db.climbs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> limitAttemptsRefs(
    Expression<bool> Function($$LimitAttemptsTableFilterComposer f) f,
  ) {
    final $$LimitAttemptsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.limitAttempts,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LimitAttemptsTableFilterComposer(
            $db: $db,
            $table: $db.limitAttempts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gymName => $composableBuilder(
    column: $table.gymName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalSends => $composableBuilder(
    column: $table.totalSends,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get maxGrade => $composableBuilder(
    column: $table.maxGrade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get derivedVPoints => $composableBuilder(
    column: $table.derivedVPoints,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get gymName =>
      $composableBuilder(column: $table.gymName, builder: (column) => column);

  GeneratedColumn<int> get totalSends => $composableBuilder(
    column: $table.totalSends,
    builder: (column) => column,
  );

  GeneratedColumn<String> get maxGrade =>
      $composableBuilder(column: $table.maxGrade, builder: (column) => column);

  GeneratedColumn<int> get derivedVPoints => $composableBuilder(
    column: $table.derivedVPoints,
    builder: (column) => column,
  );

  Expression<T> climbsRefs<T extends Object>(
    Expression<T> Function($$ClimbsTableAnnotationComposer a) f,
  ) {
    final $$ClimbsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.climbs,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClimbsTableAnnotationComposer(
            $db: $db,
            $table: $db.climbs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> limitAttemptsRefs<T extends Object>(
    Expression<T> Function($$LimitAttemptsTableAnnotationComposer a) f,
  ) {
    final $$LimitAttemptsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.limitAttempts,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LimitAttemptsTableAnnotationComposer(
            $db: $db,
            $table: $db.limitAttempts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionsTable,
          Session,
          $$SessionsTableFilterComposer,
          $$SessionsTableOrderingComposer,
          $$SessionsTableAnnotationComposer,
          $$SessionsTableCreateCompanionBuilder,
          $$SessionsTableUpdateCompanionBuilder,
          (Session, $$SessionsTableReferences),
          Session,
          PrefetchHooks Function({bool climbsRefs, bool limitAttemptsRefs})
        > {
  $$SessionsTableTableManager(_$AppDatabase db, $SessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> gymName = const Value.absent(),
                Value<int> totalSends = const Value.absent(),
                Value<String?> maxGrade = const Value.absent(),
                Value<int> derivedVPoints = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion(
                id: id,
                startedAt: startedAt,
                endedAt: endedAt,
                status: status,
                title: title,
                gymName: gymName,
                totalSends: totalSends,
                maxGrade: maxGrade,
                derivedVPoints: derivedVPoints,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                required String status,
                Value<String?> title = const Value.absent(),
                Value<String?> gymName = const Value.absent(),
                Value<int> totalSends = const Value.absent(),
                Value<String?> maxGrade = const Value.absent(),
                Value<int> derivedVPoints = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion.insert(
                id: id,
                startedAt: startedAt,
                endedAt: endedAt,
                status: status,
                title: title,
                gymName: gymName,
                totalSends: totalSends,
                maxGrade: maxGrade,
                derivedVPoints: derivedVPoints,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({climbsRefs = false, limitAttemptsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (climbsRefs) db.climbs,
                    if (limitAttemptsRefs) db.limitAttempts,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (climbsRefs)
                        await $_getPrefetchedData<
                          Session,
                          $SessionsTable,
                          Climb
                        >(
                          currentTable: table,
                          referencedTable: $$SessionsTableReferences
                              ._climbsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).climbsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sessionId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (limitAttemptsRefs)
                        await $_getPrefetchedData<
                          Session,
                          $SessionsTable,
                          LimitAttempt
                        >(
                          currentTable: table,
                          referencedTable: $$SessionsTableReferences
                              ._limitAttemptsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).limitAttemptsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sessionId == item.id,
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

typedef $$SessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionsTable,
      Session,
      $$SessionsTableFilterComposer,
      $$SessionsTableOrderingComposer,
      $$SessionsTableAnnotationComposer,
      $$SessionsTableCreateCompanionBuilder,
      $$SessionsTableUpdateCompanionBuilder,
      (Session, $$SessionsTableReferences),
      Session,
      PrefetchHooks Function({bool climbsRefs, bool limitAttemptsRefs})
    >;
typedef $$ClimbsTableCreateCompanionBuilder =
    ClimbsCompanion Function({
      required String id,
      required String sessionId,
      required String grade,
      Value<int?> gradeValue,
      required DateTime loggedAt,
      Value<bool> isUndone,
      Value<int> rowid,
    });
typedef $$ClimbsTableUpdateCompanionBuilder =
    ClimbsCompanion Function({
      Value<String> id,
      Value<String> sessionId,
      Value<String> grade,
      Value<int?> gradeValue,
      Value<DateTime> loggedAt,
      Value<bool> isUndone,
      Value<int> rowid,
    });

final class $$ClimbsTableReferences
    extends BaseReferences<_$AppDatabase, $ClimbsTable, Climb> {
  $$ClimbsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SessionsTable _sessionIdTable(_$AppDatabase db) => db.sessions
      .createAlias($_aliasNameGenerator(db.climbs.sessionId, db.sessions.id));

  $$SessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ClimbsTableFilterComposer
    extends Composer<_$AppDatabase, $ClimbsTable> {
  $$ClimbsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grade => $composableBuilder(
    column: $table.grade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get gradeValue => $composableBuilder(
    column: $table.gradeValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUndone => $composableBuilder(
    column: $table.isUndone,
    builder: (column) => ColumnFilters(column),
  );

  $$SessionsTableFilterComposer get sessionId {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClimbsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClimbsTable> {
  $$ClimbsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grade => $composableBuilder(
    column: $table.grade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gradeValue => $composableBuilder(
    column: $table.gradeValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUndone => $composableBuilder(
    column: $table.isUndone,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessionsTableOrderingComposer get sessionId {
    final $$SessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClimbsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClimbsTable> {
  $$ClimbsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get grade =>
      $composableBuilder(column: $table.grade, builder: (column) => column);

  GeneratedColumn<int> get gradeValue => $composableBuilder(
    column: $table.gradeValue,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  GeneratedColumn<bool> get isUndone =>
      $composableBuilder(column: $table.isUndone, builder: (column) => column);

  $$SessionsTableAnnotationComposer get sessionId {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClimbsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClimbsTable,
          Climb,
          $$ClimbsTableFilterComposer,
          $$ClimbsTableOrderingComposer,
          $$ClimbsTableAnnotationComposer,
          $$ClimbsTableCreateCompanionBuilder,
          $$ClimbsTableUpdateCompanionBuilder,
          (Climb, $$ClimbsTableReferences),
          Climb,
          PrefetchHooks Function({bool sessionId})
        > {
  $$ClimbsTableTableManager(_$AppDatabase db, $ClimbsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClimbsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClimbsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClimbsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> grade = const Value.absent(),
                Value<int?> gradeValue = const Value.absent(),
                Value<DateTime> loggedAt = const Value.absent(),
                Value<bool> isUndone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClimbsCompanion(
                id: id,
                sessionId: sessionId,
                grade: grade,
                gradeValue: gradeValue,
                loggedAt: loggedAt,
                isUndone: isUndone,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sessionId,
                required String grade,
                Value<int?> gradeValue = const Value.absent(),
                required DateTime loggedAt,
                Value<bool> isUndone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClimbsCompanion.insert(
                id: id,
                sessionId: sessionId,
                grade: grade,
                gradeValue: gradeValue,
                loggedAt: loggedAt,
                isUndone: isUndone,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$ClimbsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false}) {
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
                    if (sessionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sessionId,
                                referencedTable: $$ClimbsTableReferences
                                    ._sessionIdTable(db),
                                referencedColumn: $$ClimbsTableReferences
                                    ._sessionIdTable(db)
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

typedef $$ClimbsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClimbsTable,
      Climb,
      $$ClimbsTableFilterComposer,
      $$ClimbsTableOrderingComposer,
      $$ClimbsTableAnnotationComposer,
      $$ClimbsTableCreateCompanionBuilder,
      $$ClimbsTableUpdateCompanionBuilder,
      (Climb, $$ClimbsTableReferences),
      Climb,
      PrefetchHooks Function({bool sessionId})
    >;
typedef $$LimitProjectsTableCreateCompanionBuilder =
    LimitProjectsCompanion Function({
      required String id,
      required String title,
      required String grade,
      Value<int?> gradeValue,
      Value<int?> moves,
      Value<int> sessions,
      Value<int> totalAttempts,
      Value<double> percentageComplete,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isCompleted,
      Value<int> rowid,
    });
typedef $$LimitProjectsTableUpdateCompanionBuilder =
    LimitProjectsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> grade,
      Value<int?> gradeValue,
      Value<int?> moves,
      Value<int> sessions,
      Value<int> totalAttempts,
      Value<double> percentageComplete,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isCompleted,
      Value<int> rowid,
    });

final class $$LimitProjectsTableReferences
    extends BaseReferences<_$AppDatabase, $LimitProjectsTable, LimitProject> {
  $$LimitProjectsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$LimitAttemptsTable, List<LimitAttempt>>
  _limitAttemptsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.limitAttempts,
    aliasName: $_aliasNameGenerator(
      db.limitProjects.id,
      db.limitAttempts.projectId,
    ),
  );

  $$LimitAttemptsTableProcessedTableManager get limitAttemptsRefs {
    final manager = $$LimitAttemptsTableTableManager(
      $_db,
      $_db.limitAttempts,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_limitAttemptsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LimitProjectsTableFilterComposer
    extends Composer<_$AppDatabase, $LimitProjectsTable> {
  $$LimitProjectsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grade => $composableBuilder(
    column: $table.grade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get gradeValue => $composableBuilder(
    column: $table.gradeValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get moves => $composableBuilder(
    column: $table.moves,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sessions => $composableBuilder(
    column: $table.sessions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalAttempts => $composableBuilder(
    column: $table.totalAttempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get percentageComplete => $composableBuilder(
    column: $table.percentageComplete,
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

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> limitAttemptsRefs(
    Expression<bool> Function($$LimitAttemptsTableFilterComposer f) f,
  ) {
    final $$LimitAttemptsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.limitAttempts,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LimitAttemptsTableFilterComposer(
            $db: $db,
            $table: $db.limitAttempts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LimitProjectsTableOrderingComposer
    extends Composer<_$AppDatabase, $LimitProjectsTable> {
  $$LimitProjectsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grade => $composableBuilder(
    column: $table.grade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gradeValue => $composableBuilder(
    column: $table.gradeValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get moves => $composableBuilder(
    column: $table.moves,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sessions => $composableBuilder(
    column: $table.sessions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalAttempts => $composableBuilder(
    column: $table.totalAttempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get percentageComplete => $composableBuilder(
    column: $table.percentageComplete,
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

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LimitProjectsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LimitProjectsTable> {
  $$LimitProjectsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get grade =>
      $composableBuilder(column: $table.grade, builder: (column) => column);

  GeneratedColumn<int> get gradeValue => $composableBuilder(
    column: $table.gradeValue,
    builder: (column) => column,
  );

  GeneratedColumn<int> get moves =>
      $composableBuilder(column: $table.moves, builder: (column) => column);

  GeneratedColumn<int> get sessions =>
      $composableBuilder(column: $table.sessions, builder: (column) => column);

  GeneratedColumn<int> get totalAttempts => $composableBuilder(
    column: $table.totalAttempts,
    builder: (column) => column,
  );

  GeneratedColumn<double> get percentageComplete => $composableBuilder(
    column: $table.percentageComplete,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  Expression<T> limitAttemptsRefs<T extends Object>(
    Expression<T> Function($$LimitAttemptsTableAnnotationComposer a) f,
  ) {
    final $$LimitAttemptsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.limitAttempts,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LimitAttemptsTableAnnotationComposer(
            $db: $db,
            $table: $db.limitAttempts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LimitProjectsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LimitProjectsTable,
          LimitProject,
          $$LimitProjectsTableFilterComposer,
          $$LimitProjectsTableOrderingComposer,
          $$LimitProjectsTableAnnotationComposer,
          $$LimitProjectsTableCreateCompanionBuilder,
          $$LimitProjectsTableUpdateCompanionBuilder,
          (LimitProject, $$LimitProjectsTableReferences),
          LimitProject,
          PrefetchHooks Function({bool limitAttemptsRefs})
        > {
  $$LimitProjectsTableTableManager(_$AppDatabase db, $LimitProjectsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LimitProjectsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LimitProjectsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LimitProjectsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> grade = const Value.absent(),
                Value<int?> gradeValue = const Value.absent(),
                Value<int?> moves = const Value.absent(),
                Value<int> sessions = const Value.absent(),
                Value<int> totalAttempts = const Value.absent(),
                Value<double> percentageComplete = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LimitProjectsCompanion(
                id: id,
                title: title,
                grade: grade,
                gradeValue: gradeValue,
                moves: moves,
                sessions: sessions,
                totalAttempts: totalAttempts,
                percentageComplete: percentageComplete,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isCompleted: isCompleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required String grade,
                Value<int?> gradeValue = const Value.absent(),
                Value<int?> moves = const Value.absent(),
                Value<int> sessions = const Value.absent(),
                Value<int> totalAttempts = const Value.absent(),
                Value<double> percentageComplete = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isCompleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LimitProjectsCompanion.insert(
                id: id,
                title: title,
                grade: grade,
                gradeValue: gradeValue,
                moves: moves,
                sessions: sessions,
                totalAttempts: totalAttempts,
                percentageComplete: percentageComplete,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isCompleted: isCompleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LimitProjectsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({limitAttemptsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (limitAttemptsRefs) db.limitAttempts,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (limitAttemptsRefs)
                    await $_getPrefetchedData<
                      LimitProject,
                      $LimitProjectsTable,
                      LimitAttempt
                    >(
                      currentTable: table,
                      referencedTable: $$LimitProjectsTableReferences
                          ._limitAttemptsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$LimitProjectsTableReferences(
                            db,
                            table,
                            p0,
                          ).limitAttemptsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.projectId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$LimitProjectsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LimitProjectsTable,
      LimitProject,
      $$LimitProjectsTableFilterComposer,
      $$LimitProjectsTableOrderingComposer,
      $$LimitProjectsTableAnnotationComposer,
      $$LimitProjectsTableCreateCompanionBuilder,
      $$LimitProjectsTableUpdateCompanionBuilder,
      (LimitProject, $$LimitProjectsTableReferences),
      LimitProject,
      PrefetchHooks Function({bool limitAttemptsRefs})
    >;
typedef $$LimitAttemptsTableCreateCompanionBuilder =
    LimitAttemptsCompanion Function({
      required String id,
      required String projectId,
      required String sessionId,
      required DateTime loggedAt,
      Value<int?> percentage,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$LimitAttemptsTableUpdateCompanionBuilder =
    LimitAttemptsCompanion Function({
      Value<String> id,
      Value<String> projectId,
      Value<String> sessionId,
      Value<DateTime> loggedAt,
      Value<int?> percentage,
      Value<String?> notes,
      Value<int> rowid,
    });

final class $$LimitAttemptsTableReferences
    extends BaseReferences<_$AppDatabase, $LimitAttemptsTable, LimitAttempt> {
  $$LimitAttemptsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LimitProjectsTable _projectIdTable(_$AppDatabase db) =>
      db.limitProjects.createAlias(
        $_aliasNameGenerator(db.limitAttempts.projectId, db.limitProjects.id),
      );

  $$LimitProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$LimitProjectsTableTableManager(
      $_db,
      $_db.limitProjects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.sessions.createAlias(
        $_aliasNameGenerator(db.limitAttempts.sessionId, db.sessions.id),
      );

  $$SessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LimitAttemptsTableFilterComposer
    extends Composer<_$AppDatabase, $LimitAttemptsTable> {
  $$LimitAttemptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get percentage => $composableBuilder(
    column: $table.percentage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$LimitProjectsTableFilterComposer get projectId {
    final $$LimitProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.limitProjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LimitProjectsTableFilterComposer(
            $db: $db,
            $table: $db.limitProjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SessionsTableFilterComposer get sessionId {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LimitAttemptsTableOrderingComposer
    extends Composer<_$AppDatabase, $LimitAttemptsTable> {
  $$LimitAttemptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get percentage => $composableBuilder(
    column: $table.percentage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$LimitProjectsTableOrderingComposer get projectId {
    final $$LimitProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.limitProjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LimitProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.limitProjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SessionsTableOrderingComposer get sessionId {
    final $$SessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LimitAttemptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LimitAttemptsTable> {
  $$LimitAttemptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  GeneratedColumn<int> get percentage => $composableBuilder(
    column: $table.percentage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$LimitProjectsTableAnnotationComposer get projectId {
    final $$LimitProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.limitProjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LimitProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.limitProjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SessionsTableAnnotationComposer get sessionId {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LimitAttemptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LimitAttemptsTable,
          LimitAttempt,
          $$LimitAttemptsTableFilterComposer,
          $$LimitAttemptsTableOrderingComposer,
          $$LimitAttemptsTableAnnotationComposer,
          $$LimitAttemptsTableCreateCompanionBuilder,
          $$LimitAttemptsTableUpdateCompanionBuilder,
          (LimitAttempt, $$LimitAttemptsTableReferences),
          LimitAttempt,
          PrefetchHooks Function({bool projectId, bool sessionId})
        > {
  $$LimitAttemptsTableTableManager(_$AppDatabase db, $LimitAttemptsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LimitAttemptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LimitAttemptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LimitAttemptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<DateTime> loggedAt = const Value.absent(),
                Value<int?> percentage = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LimitAttemptsCompanion(
                id: id,
                projectId: projectId,
                sessionId: sessionId,
                loggedAt: loggedAt,
                percentage: percentage,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String projectId,
                required String sessionId,
                required DateTime loggedAt,
                Value<int?> percentage = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LimitAttemptsCompanion.insert(
                id: id,
                projectId: projectId,
                sessionId: sessionId,
                loggedAt: loggedAt,
                percentage: percentage,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LimitAttemptsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false, sessionId = false}) {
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
                    if (projectId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.projectId,
                                referencedTable: $$LimitAttemptsTableReferences
                                    ._projectIdTable(db),
                                referencedColumn: $$LimitAttemptsTableReferences
                                    ._projectIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (sessionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sessionId,
                                referencedTable: $$LimitAttemptsTableReferences
                                    ._sessionIdTable(db),
                                referencedColumn: $$LimitAttemptsTableReferences
                                    ._sessionIdTable(db)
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

typedef $$LimitAttemptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LimitAttemptsTable,
      LimitAttempt,
      $$LimitAttemptsTableFilterComposer,
      $$LimitAttemptsTableOrderingComposer,
      $$LimitAttemptsTableAnnotationComposer,
      $$LimitAttemptsTableCreateCompanionBuilder,
      $$LimitAttemptsTableUpdateCompanionBuilder,
      (LimitAttempt, $$LimitAttemptsTableReferences),
      LimitAttempt,
      PrefetchHooks Function({bool projectId, bool sessionId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$EventLogTableTableManager get eventLog =>
      $$EventLogTableTableManager(_db, _db.eventLog);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db, _db.sessions);
  $$ClimbsTableTableManager get climbs =>
      $$ClimbsTableTableManager(_db, _db.climbs);
  $$LimitProjectsTableTableManager get limitProjects =>
      $$LimitProjectsTableTableManager(_db, _db.limitProjects);
  $$LimitAttemptsTableTableManager get limitAttempts =>
      $$LimitAttemptsTableTableManager(_db, _db.limitAttempts);
}
