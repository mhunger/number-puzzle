// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $GameSessionsTable extends GameSessions
    with TableInfo<$GameSessionsTable, GameSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GameSessionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _stageNumberMeta = const VerificationMeta(
    'stageNumber',
  );
  @override
  late final GeneratedColumn<int> stageNumber = GeneratedColumn<int>(
    'stage_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _totalRowCountMeta = const VerificationMeta(
    'totalRowCount',
  );
  @override
  late final GeneratedColumn<int> totalRowCount = GeneratedColumn<int>(
    'total_row_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roundsUsedMeta = const VerificationMeta(
    'roundsUsed',
  );
  @override
  late final GeneratedColumn<int> roundsUsed = GeneratedColumn<int>(
    'rounds_used',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastSavedMeta = const VerificationMeta(
    'lastSaved',
  );
  @override
  late final GeneratedColumn<DateTime> lastSaved = GeneratedColumn<DateTime>(
    'last_saved',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    stageNumber,
    totalRowCount,
    roundsUsed,
    lastSaved,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'game_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<GameSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('stage_number')) {
      context.handle(
        _stageNumberMeta,
        stageNumber.isAcceptableOrUnknown(
          data['stage_number']!,
          _stageNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stageNumberMeta);
    }
    if (data.containsKey('total_row_count')) {
      context.handle(
        _totalRowCountMeta,
        totalRowCount.isAcceptableOrUnknown(
          data['total_row_count']!,
          _totalRowCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalRowCountMeta);
    }
    if (data.containsKey('rounds_used')) {
      context.handle(
        _roundsUsedMeta,
        roundsUsed.isAcceptableOrUnknown(data['rounds_used']!, _roundsUsedMeta),
      );
    }
    if (data.containsKey('last_saved')) {
      context.handle(
        _lastSavedMeta,
        lastSaved.isAcceptableOrUnknown(data['last_saved']!, _lastSavedMeta),
      );
    } else if (isInserting) {
      context.missing(_lastSavedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GameSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GameSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      stageNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stage_number'],
      )!,
      totalRowCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_row_count'],
      )!,
      roundsUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rounds_used'],
      )!,
      lastSaved: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_saved'],
      )!,
    );
  }

  @override
  $GameSessionsTable createAlias(String alias) {
    return $GameSessionsTable(attachedDatabase, alias);
  }
}

class GameSession extends DataClass implements Insertable<GameSession> {
  final int id;
  final int stageNumber;
  final int totalRowCount;
  final int roundsUsed;
  final DateTime lastSaved;
  const GameSession({
    required this.id,
    required this.stageNumber,
    required this.totalRowCount,
    required this.roundsUsed,
    required this.lastSaved,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['stage_number'] = Variable<int>(stageNumber);
    map['total_row_count'] = Variable<int>(totalRowCount);
    map['rounds_used'] = Variable<int>(roundsUsed);
    map['last_saved'] = Variable<DateTime>(lastSaved);
    return map;
  }

  GameSessionsCompanion toCompanion(bool nullToAbsent) {
    return GameSessionsCompanion(
      id: Value(id),
      stageNumber: Value(stageNumber),
      totalRowCount: Value(totalRowCount),
      roundsUsed: Value(roundsUsed),
      lastSaved: Value(lastSaved),
    );
  }

  factory GameSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GameSession(
      id: serializer.fromJson<int>(json['id']),
      stageNumber: serializer.fromJson<int>(json['stageNumber']),
      totalRowCount: serializer.fromJson<int>(json['totalRowCount']),
      roundsUsed: serializer.fromJson<int>(json['roundsUsed']),
      lastSaved: serializer.fromJson<DateTime>(json['lastSaved']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'stageNumber': serializer.toJson<int>(stageNumber),
      'totalRowCount': serializer.toJson<int>(totalRowCount),
      'roundsUsed': serializer.toJson<int>(roundsUsed),
      'lastSaved': serializer.toJson<DateTime>(lastSaved),
    };
  }

  GameSession copyWith({
    int? id,
    int? stageNumber,
    int? totalRowCount,
    int? roundsUsed,
    DateTime? lastSaved,
  }) => GameSession(
    id: id ?? this.id,
    stageNumber: stageNumber ?? this.stageNumber,
    totalRowCount: totalRowCount ?? this.totalRowCount,
    roundsUsed: roundsUsed ?? this.roundsUsed,
    lastSaved: lastSaved ?? this.lastSaved,
  );
  GameSession copyWithCompanion(GameSessionsCompanion data) {
    return GameSession(
      id: data.id.present ? data.id.value : this.id,
      stageNumber: data.stageNumber.present
          ? data.stageNumber.value
          : this.stageNumber,
      totalRowCount: data.totalRowCount.present
          ? data.totalRowCount.value
          : this.totalRowCount,
      roundsUsed: data.roundsUsed.present
          ? data.roundsUsed.value
          : this.roundsUsed,
      lastSaved: data.lastSaved.present ? data.lastSaved.value : this.lastSaved,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GameSession(')
          ..write('id: $id, ')
          ..write('stageNumber: $stageNumber, ')
          ..write('totalRowCount: $totalRowCount, ')
          ..write('roundsUsed: $roundsUsed, ')
          ..write('lastSaved: $lastSaved')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, stageNumber, totalRowCount, roundsUsed, lastSaved);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GameSession &&
          other.id == this.id &&
          other.stageNumber == this.stageNumber &&
          other.totalRowCount == this.totalRowCount &&
          other.roundsUsed == this.roundsUsed &&
          other.lastSaved == this.lastSaved);
}

class GameSessionsCompanion extends UpdateCompanion<GameSession> {
  final Value<int> id;
  final Value<int> stageNumber;
  final Value<int> totalRowCount;
  final Value<int> roundsUsed;
  final Value<DateTime> lastSaved;
  const GameSessionsCompanion({
    this.id = const Value.absent(),
    this.stageNumber = const Value.absent(),
    this.totalRowCount = const Value.absent(),
    this.roundsUsed = const Value.absent(),
    this.lastSaved = const Value.absent(),
  });
  GameSessionsCompanion.insert({
    this.id = const Value.absent(),
    required int stageNumber,
    required int totalRowCount,
    this.roundsUsed = const Value.absent(),
    required DateTime lastSaved,
  }) : stageNumber = Value(stageNumber),
       totalRowCount = Value(totalRowCount),
       lastSaved = Value(lastSaved);
  static Insertable<GameSession> custom({
    Expression<int>? id,
    Expression<int>? stageNumber,
    Expression<int>? totalRowCount,
    Expression<int>? roundsUsed,
    Expression<DateTime>? lastSaved,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (stageNumber != null) 'stage_number': stageNumber,
      if (totalRowCount != null) 'total_row_count': totalRowCount,
      if (roundsUsed != null) 'rounds_used': roundsUsed,
      if (lastSaved != null) 'last_saved': lastSaved,
    });
  }

  GameSessionsCompanion copyWith({
    Value<int>? id,
    Value<int>? stageNumber,
    Value<int>? totalRowCount,
    Value<int>? roundsUsed,
    Value<DateTime>? lastSaved,
  }) {
    return GameSessionsCompanion(
      id: id ?? this.id,
      stageNumber: stageNumber ?? this.stageNumber,
      totalRowCount: totalRowCount ?? this.totalRowCount,
      roundsUsed: roundsUsed ?? this.roundsUsed,
      lastSaved: lastSaved ?? this.lastSaved,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (stageNumber.present) {
      map['stage_number'] = Variable<int>(stageNumber.value);
    }
    if (totalRowCount.present) {
      map['total_row_count'] = Variable<int>(totalRowCount.value);
    }
    if (roundsUsed.present) {
      map['rounds_used'] = Variable<int>(roundsUsed.value);
    }
    if (lastSaved.present) {
      map['last_saved'] = Variable<DateTime>(lastSaved.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GameSessionsCompanion(')
          ..write('id: $id, ')
          ..write('stageNumber: $stageNumber, ')
          ..write('totalRowCount: $totalRowCount, ')
          ..write('roundsUsed: $roundsUsed, ')
          ..write('lastSaved: $lastSaved')
          ..write(')'))
        .toString();
  }
}

class $GameCellsTable extends GameCells
    with TableInfo<$GameCellsTable, GameCell> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GameCellsTable(this.attachedDatabase, [this._alias]);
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
  late final GeneratedColumn<int> sessionId = GeneratedColumn<int>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES game_sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _rowIndexMeta = const VerificationMeta(
    'rowIndex',
  );
  @override
  late final GeneratedColumn<int> rowIndex = GeneratedColumn<int>(
    'row_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colIndexMeta = const VerificationMeta(
    'colIndex',
  );
  @override
  late final GeneratedColumn<int> colIndex = GeneratedColumn<int>(
    'col_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<int> value = GeneratedColumn<int>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateIndexMeta = const VerificationMeta(
    'stateIndex',
  );
  @override
  late final GeneratedColumn<int> stateIndex = GeneratedColumn<int>(
    'state_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roundAddedInMeta = const VerificationMeta(
    'roundAddedIn',
  );
  @override
  late final GeneratedColumn<int> roundAddedIn = GeneratedColumn<int>(
    'round_added_in',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    rowIndex,
    colIndex,
    value,
    stateIndex,
    roundAddedIn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'game_cells';
  @override
  VerificationContext validateIntegrity(
    Insertable<GameCell> instance, {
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
    if (data.containsKey('row_index')) {
      context.handle(
        _rowIndexMeta,
        rowIndex.isAcceptableOrUnknown(data['row_index']!, _rowIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_rowIndexMeta);
    }
    if (data.containsKey('col_index')) {
      context.handle(
        _colIndexMeta,
        colIndex.isAcceptableOrUnknown(data['col_index']!, _colIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_colIndexMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('state_index')) {
      context.handle(
        _stateIndexMeta,
        stateIndex.isAcceptableOrUnknown(data['state_index']!, _stateIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_stateIndexMeta);
    }
    if (data.containsKey('round_added_in')) {
      context.handle(
        _roundAddedInMeta,
        roundAddedIn.isAcceptableOrUnknown(
          data['round_added_in']!,
          _roundAddedInMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_roundAddedInMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GameCell map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GameCell(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_id'],
      )!,
      rowIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}row_index'],
      )!,
      colIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}col_index'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}value'],
      )!,
      stateIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}state_index'],
      )!,
      roundAddedIn: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}round_added_in'],
      )!,
    );
  }

  @override
  $GameCellsTable createAlias(String alias) {
    return $GameCellsTable(attachedDatabase, alias);
  }
}

class GameCell extends DataClass implements Insertable<GameCell> {
  final int id;
  final int sessionId;
  final int rowIndex;
  final int colIndex;
  final int value;
  final int stateIndex;
  final int roundAddedIn;
  const GameCell({
    required this.id,
    required this.sessionId,
    required this.rowIndex,
    required this.colIndex,
    required this.value,
    required this.stateIndex,
    required this.roundAddedIn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_id'] = Variable<int>(sessionId);
    map['row_index'] = Variable<int>(rowIndex);
    map['col_index'] = Variable<int>(colIndex);
    map['value'] = Variable<int>(value);
    map['state_index'] = Variable<int>(stateIndex);
    map['round_added_in'] = Variable<int>(roundAddedIn);
    return map;
  }

  GameCellsCompanion toCompanion(bool nullToAbsent) {
    return GameCellsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      rowIndex: Value(rowIndex),
      colIndex: Value(colIndex),
      value: Value(value),
      stateIndex: Value(stateIndex),
      roundAddedIn: Value(roundAddedIn),
    );
  }

  factory GameCell.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GameCell(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<int>(json['sessionId']),
      rowIndex: serializer.fromJson<int>(json['rowIndex']),
      colIndex: serializer.fromJson<int>(json['colIndex']),
      value: serializer.fromJson<int>(json['value']),
      stateIndex: serializer.fromJson<int>(json['stateIndex']),
      roundAddedIn: serializer.fromJson<int>(json['roundAddedIn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionId': serializer.toJson<int>(sessionId),
      'rowIndex': serializer.toJson<int>(rowIndex),
      'colIndex': serializer.toJson<int>(colIndex),
      'value': serializer.toJson<int>(value),
      'stateIndex': serializer.toJson<int>(stateIndex),
      'roundAddedIn': serializer.toJson<int>(roundAddedIn),
    };
  }

  GameCell copyWith({
    int? id,
    int? sessionId,
    int? rowIndex,
    int? colIndex,
    int? value,
    int? stateIndex,
    int? roundAddedIn,
  }) => GameCell(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    rowIndex: rowIndex ?? this.rowIndex,
    colIndex: colIndex ?? this.colIndex,
    value: value ?? this.value,
    stateIndex: stateIndex ?? this.stateIndex,
    roundAddedIn: roundAddedIn ?? this.roundAddedIn,
  );
  GameCell copyWithCompanion(GameCellsCompanion data) {
    return GameCell(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      rowIndex: data.rowIndex.present ? data.rowIndex.value : this.rowIndex,
      colIndex: data.colIndex.present ? data.colIndex.value : this.colIndex,
      value: data.value.present ? data.value.value : this.value,
      stateIndex: data.stateIndex.present
          ? data.stateIndex.value
          : this.stateIndex,
      roundAddedIn: data.roundAddedIn.present
          ? data.roundAddedIn.value
          : this.roundAddedIn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GameCell(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('rowIndex: $rowIndex, ')
          ..write('colIndex: $colIndex, ')
          ..write('value: $value, ')
          ..write('stateIndex: $stateIndex, ')
          ..write('roundAddedIn: $roundAddedIn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    rowIndex,
    colIndex,
    value,
    stateIndex,
    roundAddedIn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GameCell &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.rowIndex == this.rowIndex &&
          other.colIndex == this.colIndex &&
          other.value == this.value &&
          other.stateIndex == this.stateIndex &&
          other.roundAddedIn == this.roundAddedIn);
}

class GameCellsCompanion extends UpdateCompanion<GameCell> {
  final Value<int> id;
  final Value<int> sessionId;
  final Value<int> rowIndex;
  final Value<int> colIndex;
  final Value<int> value;
  final Value<int> stateIndex;
  final Value<int> roundAddedIn;
  const GameCellsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.rowIndex = const Value.absent(),
    this.colIndex = const Value.absent(),
    this.value = const Value.absent(),
    this.stateIndex = const Value.absent(),
    this.roundAddedIn = const Value.absent(),
  });
  GameCellsCompanion.insert({
    this.id = const Value.absent(),
    required int sessionId,
    required int rowIndex,
    required int colIndex,
    required int value,
    required int stateIndex,
    required int roundAddedIn,
  }) : sessionId = Value(sessionId),
       rowIndex = Value(rowIndex),
       colIndex = Value(colIndex),
       value = Value(value),
       stateIndex = Value(stateIndex),
       roundAddedIn = Value(roundAddedIn);
  static Insertable<GameCell> custom({
    Expression<int>? id,
    Expression<int>? sessionId,
    Expression<int>? rowIndex,
    Expression<int>? colIndex,
    Expression<int>? value,
    Expression<int>? stateIndex,
    Expression<int>? roundAddedIn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (rowIndex != null) 'row_index': rowIndex,
      if (colIndex != null) 'col_index': colIndex,
      if (value != null) 'value': value,
      if (stateIndex != null) 'state_index': stateIndex,
      if (roundAddedIn != null) 'round_added_in': roundAddedIn,
    });
  }

  GameCellsCompanion copyWith({
    Value<int>? id,
    Value<int>? sessionId,
    Value<int>? rowIndex,
    Value<int>? colIndex,
    Value<int>? value,
    Value<int>? stateIndex,
    Value<int>? roundAddedIn,
  }) {
    return GameCellsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      rowIndex: rowIndex ?? this.rowIndex,
      colIndex: colIndex ?? this.colIndex,
      value: value ?? this.value,
      stateIndex: stateIndex ?? this.stateIndex,
      roundAddedIn: roundAddedIn ?? this.roundAddedIn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<int>(sessionId.value);
    }
    if (rowIndex.present) {
      map['row_index'] = Variable<int>(rowIndex.value);
    }
    if (colIndex.present) {
      map['col_index'] = Variable<int>(colIndex.value);
    }
    if (value.present) {
      map['value'] = Variable<int>(value.value);
    }
    if (stateIndex.present) {
      map['state_index'] = Variable<int>(stateIndex.value);
    }
    if (roundAddedIn.present) {
      map['round_added_in'] = Variable<int>(roundAddedIn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GameCellsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('rowIndex: $rowIndex, ')
          ..write('colIndex: $colIndex, ')
          ..write('value: $value, ')
          ..write('stateIndex: $stateIndex, ')
          ..write('roundAddedIn: $roundAddedIn')
          ..write(')'))
        .toString();
  }
}

class $ScoreRecordsTable extends ScoreRecords
    with TableInfo<$ScoreRecordsTable, ScoreRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScoreRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _totalScoreMeta = const VerificationMeta(
    'totalScore',
  );
  @override
  late final GeneratedColumn<int> totalScore = GeneratedColumn<int>(
    'total_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _currentStageMeta = const VerificationMeta(
    'currentStage',
  );
  @override
  late final GeneratedColumn<int> currentStage = GeneratedColumn<int>(
    'current_stage',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _lastUpdatedMeta = const VerificationMeta(
    'lastUpdated',
  );
  @override
  late final GeneratedColumn<DateTime> lastUpdated = GeneratedColumn<DateTime>(
    'last_updated',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    totalScore,
    currentStage,
    lastUpdated,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'score_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScoreRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('total_score')) {
      context.handle(
        _totalScoreMeta,
        totalScore.isAcceptableOrUnknown(data['total_score']!, _totalScoreMeta),
      );
    }
    if (data.containsKey('current_stage')) {
      context.handle(
        _currentStageMeta,
        currentStage.isAcceptableOrUnknown(
          data['current_stage']!,
          _currentStageMeta,
        ),
      );
    }
    if (data.containsKey('last_updated')) {
      context.handle(
        _lastUpdatedMeta,
        lastUpdated.isAcceptableOrUnknown(
          data['last_updated']!,
          _lastUpdatedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastUpdatedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ScoreRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScoreRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      totalScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_score'],
      )!,
      currentStage: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_stage'],
      )!,
      lastUpdated: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_updated'],
      )!,
    );
  }

  @override
  $ScoreRecordsTable createAlias(String alias) {
    return $ScoreRecordsTable(attachedDatabase, alias);
  }
}

class ScoreRecord extends DataClass implements Insertable<ScoreRecord> {
  final int id;
  final int totalScore;
  final int currentStage;
  final DateTime lastUpdated;
  const ScoreRecord({
    required this.id,
    required this.totalScore,
    required this.currentStage,
    required this.lastUpdated,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['total_score'] = Variable<int>(totalScore);
    map['current_stage'] = Variable<int>(currentStage);
    map['last_updated'] = Variable<DateTime>(lastUpdated);
    return map;
  }

  ScoreRecordsCompanion toCompanion(bool nullToAbsent) {
    return ScoreRecordsCompanion(
      id: Value(id),
      totalScore: Value(totalScore),
      currentStage: Value(currentStage),
      lastUpdated: Value(lastUpdated),
    );
  }

  factory ScoreRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScoreRecord(
      id: serializer.fromJson<int>(json['id']),
      totalScore: serializer.fromJson<int>(json['totalScore']),
      currentStage: serializer.fromJson<int>(json['currentStage']),
      lastUpdated: serializer.fromJson<DateTime>(json['lastUpdated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'totalScore': serializer.toJson<int>(totalScore),
      'currentStage': serializer.toJson<int>(currentStage),
      'lastUpdated': serializer.toJson<DateTime>(lastUpdated),
    };
  }

  ScoreRecord copyWith({
    int? id,
    int? totalScore,
    int? currentStage,
    DateTime? lastUpdated,
  }) => ScoreRecord(
    id: id ?? this.id,
    totalScore: totalScore ?? this.totalScore,
    currentStage: currentStage ?? this.currentStage,
    lastUpdated: lastUpdated ?? this.lastUpdated,
  );
  ScoreRecord copyWithCompanion(ScoreRecordsCompanion data) {
    return ScoreRecord(
      id: data.id.present ? data.id.value : this.id,
      totalScore: data.totalScore.present
          ? data.totalScore.value
          : this.totalScore,
      currentStage: data.currentStage.present
          ? data.currentStage.value
          : this.currentStage,
      lastUpdated: data.lastUpdated.present
          ? data.lastUpdated.value
          : this.lastUpdated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScoreRecord(')
          ..write('id: $id, ')
          ..write('totalScore: $totalScore, ')
          ..write('currentStage: $currentStage, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, totalScore, currentStage, lastUpdated);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScoreRecord &&
          other.id == this.id &&
          other.totalScore == this.totalScore &&
          other.currentStage == this.currentStage &&
          other.lastUpdated == this.lastUpdated);
}

class ScoreRecordsCompanion extends UpdateCompanion<ScoreRecord> {
  final Value<int> id;
  final Value<int> totalScore;
  final Value<int> currentStage;
  final Value<DateTime> lastUpdated;
  const ScoreRecordsCompanion({
    this.id = const Value.absent(),
    this.totalScore = const Value.absent(),
    this.currentStage = const Value.absent(),
    this.lastUpdated = const Value.absent(),
  });
  ScoreRecordsCompanion.insert({
    this.id = const Value.absent(),
    this.totalScore = const Value.absent(),
    this.currentStage = const Value.absent(),
    required DateTime lastUpdated,
  }) : lastUpdated = Value(lastUpdated);
  static Insertable<ScoreRecord> custom({
    Expression<int>? id,
    Expression<int>? totalScore,
    Expression<int>? currentStage,
    Expression<DateTime>? lastUpdated,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (totalScore != null) 'total_score': totalScore,
      if (currentStage != null) 'current_stage': currentStage,
      if (lastUpdated != null) 'last_updated': lastUpdated,
    });
  }

  ScoreRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? totalScore,
    Value<int>? currentStage,
    Value<DateTime>? lastUpdated,
  }) {
    return ScoreRecordsCompanion(
      id: id ?? this.id,
      totalScore: totalScore ?? this.totalScore,
      currentStage: currentStage ?? this.currentStage,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (totalScore.present) {
      map['total_score'] = Variable<int>(totalScore.value);
    }
    if (currentStage.present) {
      map['current_stage'] = Variable<int>(currentStage.value);
    }
    if (lastUpdated.present) {
      map['last_updated'] = Variable<DateTime>(lastUpdated.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScoreRecordsCompanion(')
          ..write('id: $id, ')
          ..write('totalScore: $totalScore, ')
          ..write('currentStage: $currentStage, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $GameSessionsTable gameSessions = $GameSessionsTable(this);
  late final $GameCellsTable gameCells = $GameCellsTable(this);
  late final $ScoreRecordsTable scoreRecords = $ScoreRecordsTable(this);
  late final GameSessionDao gameSessionDao = GameSessionDao(
    this as AppDatabase,
  );
  late final CellDao cellDao = CellDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    gameSessions,
    gameCells,
    scoreRecords,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'game_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('game_cells', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$GameSessionsTableCreateCompanionBuilder =
    GameSessionsCompanion Function({
      Value<int> id,
      required int stageNumber,
      required int totalRowCount,
      Value<int> roundsUsed,
      required DateTime lastSaved,
    });
typedef $$GameSessionsTableUpdateCompanionBuilder =
    GameSessionsCompanion Function({
      Value<int> id,
      Value<int> stageNumber,
      Value<int> totalRowCount,
      Value<int> roundsUsed,
      Value<DateTime> lastSaved,
    });

final class $$GameSessionsTableReferences
    extends BaseReferences<_$AppDatabase, $GameSessionsTable, GameSession> {
  $$GameSessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$GameCellsTable, List<GameCell>>
  _gameCellsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.gameCells,
    aliasName: $_aliasNameGenerator(db.gameSessions.id, db.gameCells.sessionId),
  );

  $$GameCellsTableProcessedTableManager get gameCellsRefs {
    final manager = $$GameCellsTableTableManager(
      $_db,
      $_db.gameCells,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_gameCellsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$GameSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $GameSessionsTable> {
  $$GameSessionsTableFilterComposer({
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

  ColumnFilters<int> get stageNumber => $composableBuilder(
    column: $table.stageNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalRowCount => $composableBuilder(
    column: $table.totalRowCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get roundsUsed => $composableBuilder(
    column: $table.roundsUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSaved => $composableBuilder(
    column: $table.lastSaved,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> gameCellsRefs(
    Expression<bool> Function($$GameCellsTableFilterComposer f) f,
  ) {
    final $$GameCellsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gameCells,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameCellsTableFilterComposer(
            $db: $db,
            $table: $db.gameCells,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GameSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $GameSessionsTable> {
  $$GameSessionsTableOrderingComposer({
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

  ColumnOrderings<int> get stageNumber => $composableBuilder(
    column: $table.stageNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalRowCount => $composableBuilder(
    column: $table.totalRowCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get roundsUsed => $composableBuilder(
    column: $table.roundsUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSaved => $composableBuilder(
    column: $table.lastSaved,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GameSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GameSessionsTable> {
  $$GameSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get stageNumber => $composableBuilder(
    column: $table.stageNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalRowCount => $composableBuilder(
    column: $table.totalRowCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get roundsUsed => $composableBuilder(
    column: $table.roundsUsed,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastSaved =>
      $composableBuilder(column: $table.lastSaved, builder: (column) => column);

  Expression<T> gameCellsRefs<T extends Object>(
    Expression<T> Function($$GameCellsTableAnnotationComposer a) f,
  ) {
    final $$GameCellsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gameCells,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameCellsTableAnnotationComposer(
            $db: $db,
            $table: $db.gameCells,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GameSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GameSessionsTable,
          GameSession,
          $$GameSessionsTableFilterComposer,
          $$GameSessionsTableOrderingComposer,
          $$GameSessionsTableAnnotationComposer,
          $$GameSessionsTableCreateCompanionBuilder,
          $$GameSessionsTableUpdateCompanionBuilder,
          (GameSession, $$GameSessionsTableReferences),
          GameSession,
          PrefetchHooks Function({bool gameCellsRefs})
        > {
  $$GameSessionsTableTableManager(_$AppDatabase db, $GameSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GameSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GameSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GameSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> stageNumber = const Value.absent(),
                Value<int> totalRowCount = const Value.absent(),
                Value<int> roundsUsed = const Value.absent(),
                Value<DateTime> lastSaved = const Value.absent(),
              }) => GameSessionsCompanion(
                id: id,
                stageNumber: stageNumber,
                totalRowCount: totalRowCount,
                roundsUsed: roundsUsed,
                lastSaved: lastSaved,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int stageNumber,
                required int totalRowCount,
                Value<int> roundsUsed = const Value.absent(),
                required DateTime lastSaved,
              }) => GameSessionsCompanion.insert(
                id: id,
                stageNumber: stageNumber,
                totalRowCount: totalRowCount,
                roundsUsed: roundsUsed,
                lastSaved: lastSaved,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$GameSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({gameCellsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (gameCellsRefs) db.gameCells],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (gameCellsRefs)
                    await $_getPrefetchedData<
                      GameSession,
                      $GameSessionsTable,
                      GameCell
                    >(
                      currentTable: table,
                      referencedTable: $$GameSessionsTableReferences
                          ._gameCellsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$GameSessionsTableReferences(
                            db,
                            table,
                            p0,
                          ).gameCellsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.sessionId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$GameSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GameSessionsTable,
      GameSession,
      $$GameSessionsTableFilterComposer,
      $$GameSessionsTableOrderingComposer,
      $$GameSessionsTableAnnotationComposer,
      $$GameSessionsTableCreateCompanionBuilder,
      $$GameSessionsTableUpdateCompanionBuilder,
      (GameSession, $$GameSessionsTableReferences),
      GameSession,
      PrefetchHooks Function({bool gameCellsRefs})
    >;
typedef $$GameCellsTableCreateCompanionBuilder =
    GameCellsCompanion Function({
      Value<int> id,
      required int sessionId,
      required int rowIndex,
      required int colIndex,
      required int value,
      required int stateIndex,
      required int roundAddedIn,
    });
typedef $$GameCellsTableUpdateCompanionBuilder =
    GameCellsCompanion Function({
      Value<int> id,
      Value<int> sessionId,
      Value<int> rowIndex,
      Value<int> colIndex,
      Value<int> value,
      Value<int> stateIndex,
      Value<int> roundAddedIn,
    });

final class $$GameCellsTableReferences
    extends BaseReferences<_$AppDatabase, $GameCellsTable, GameCell> {
  $$GameCellsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $GameSessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.gameSessions.createAlias(
        $_aliasNameGenerator(db.gameCells.sessionId, db.gameSessions.id),
      );

  $$GameSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<int>('session_id')!;

    final manager = $$GameSessionsTableTableManager(
      $_db,
      $_db.gameSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$GameCellsTableFilterComposer
    extends Composer<_$AppDatabase, $GameCellsTable> {
  $$GameCellsTableFilterComposer({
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

  ColumnFilters<int> get rowIndex => $composableBuilder(
    column: $table.rowIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colIndex => $composableBuilder(
    column: $table.colIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stateIndex => $composableBuilder(
    column: $table.stateIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get roundAddedIn => $composableBuilder(
    column: $table.roundAddedIn,
    builder: (column) => ColumnFilters(column),
  );

  $$GameSessionsTableFilterComposer get sessionId {
    final $$GameSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableFilterComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GameCellsTableOrderingComposer
    extends Composer<_$AppDatabase, $GameCellsTable> {
  $$GameCellsTableOrderingComposer({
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

  ColumnOrderings<int> get rowIndex => $composableBuilder(
    column: $table.rowIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colIndex => $composableBuilder(
    column: $table.colIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stateIndex => $composableBuilder(
    column: $table.stateIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get roundAddedIn => $composableBuilder(
    column: $table.roundAddedIn,
    builder: (column) => ColumnOrderings(column),
  );

  $$GameSessionsTableOrderingComposer get sessionId {
    final $$GameSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GameCellsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GameCellsTable> {
  $$GameCellsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get rowIndex =>
      $composableBuilder(column: $table.rowIndex, builder: (column) => column);

  GeneratedColumn<int> get colIndex =>
      $composableBuilder(column: $table.colIndex, builder: (column) => column);

  GeneratedColumn<int> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<int> get stateIndex => $composableBuilder(
    column: $table.stateIndex,
    builder: (column) => column,
  );

  GeneratedColumn<int> get roundAddedIn => $composableBuilder(
    column: $table.roundAddedIn,
    builder: (column) => column,
  );

  $$GameSessionsTableAnnotationComposer get sessionId {
    final $$GameSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GameCellsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GameCellsTable,
          GameCell,
          $$GameCellsTableFilterComposer,
          $$GameCellsTableOrderingComposer,
          $$GameCellsTableAnnotationComposer,
          $$GameCellsTableCreateCompanionBuilder,
          $$GameCellsTableUpdateCompanionBuilder,
          (GameCell, $$GameCellsTableReferences),
          GameCell,
          PrefetchHooks Function({bool sessionId})
        > {
  $$GameCellsTableTableManager(_$AppDatabase db, $GameCellsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GameCellsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GameCellsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GameCellsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> sessionId = const Value.absent(),
                Value<int> rowIndex = const Value.absent(),
                Value<int> colIndex = const Value.absent(),
                Value<int> value = const Value.absent(),
                Value<int> stateIndex = const Value.absent(),
                Value<int> roundAddedIn = const Value.absent(),
              }) => GameCellsCompanion(
                id: id,
                sessionId: sessionId,
                rowIndex: rowIndex,
                colIndex: colIndex,
                value: value,
                stateIndex: stateIndex,
                roundAddedIn: roundAddedIn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int sessionId,
                required int rowIndex,
                required int colIndex,
                required int value,
                required int stateIndex,
                required int roundAddedIn,
              }) => GameCellsCompanion.insert(
                id: id,
                sessionId: sessionId,
                rowIndex: rowIndex,
                colIndex: colIndex,
                value: value,
                stateIndex: stateIndex,
                roundAddedIn: roundAddedIn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$GameCellsTableReferences(db, table, e),
                ),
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
                                referencedTable: $$GameCellsTableReferences
                                    ._sessionIdTable(db),
                                referencedColumn: $$GameCellsTableReferences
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

typedef $$GameCellsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GameCellsTable,
      GameCell,
      $$GameCellsTableFilterComposer,
      $$GameCellsTableOrderingComposer,
      $$GameCellsTableAnnotationComposer,
      $$GameCellsTableCreateCompanionBuilder,
      $$GameCellsTableUpdateCompanionBuilder,
      (GameCell, $$GameCellsTableReferences),
      GameCell,
      PrefetchHooks Function({bool sessionId})
    >;
typedef $$ScoreRecordsTableCreateCompanionBuilder =
    ScoreRecordsCompanion Function({
      Value<int> id,
      Value<int> totalScore,
      Value<int> currentStage,
      required DateTime lastUpdated,
    });
typedef $$ScoreRecordsTableUpdateCompanionBuilder =
    ScoreRecordsCompanion Function({
      Value<int> id,
      Value<int> totalScore,
      Value<int> currentStage,
      Value<DateTime> lastUpdated,
    });

class $$ScoreRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $ScoreRecordsTable> {
  $$ScoreRecordsTableFilterComposer({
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

  ColumnFilters<int> get totalScore => $composableBuilder(
    column: $table.totalScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentStage => $composableBuilder(
    column: $table.currentStage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUpdated => $composableBuilder(
    column: $table.lastUpdated,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ScoreRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $ScoreRecordsTable> {
  $$ScoreRecordsTableOrderingComposer({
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

  ColumnOrderings<int> get totalScore => $composableBuilder(
    column: $table.totalScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentStage => $composableBuilder(
    column: $table.currentStage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUpdated => $composableBuilder(
    column: $table.lastUpdated,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ScoreRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScoreRecordsTable> {
  $$ScoreRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get totalScore => $composableBuilder(
    column: $table.totalScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentStage => $composableBuilder(
    column: $table.currentStage,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastUpdated => $composableBuilder(
    column: $table.lastUpdated,
    builder: (column) => column,
  );
}

class $$ScoreRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScoreRecordsTable,
          ScoreRecord,
          $$ScoreRecordsTableFilterComposer,
          $$ScoreRecordsTableOrderingComposer,
          $$ScoreRecordsTableAnnotationComposer,
          $$ScoreRecordsTableCreateCompanionBuilder,
          $$ScoreRecordsTableUpdateCompanionBuilder,
          (
            ScoreRecord,
            BaseReferences<_$AppDatabase, $ScoreRecordsTable, ScoreRecord>,
          ),
          ScoreRecord,
          PrefetchHooks Function()
        > {
  $$ScoreRecordsTableTableManager(_$AppDatabase db, $ScoreRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScoreRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ScoreRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ScoreRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> totalScore = const Value.absent(),
                Value<int> currentStage = const Value.absent(),
                Value<DateTime> lastUpdated = const Value.absent(),
              }) => ScoreRecordsCompanion(
                id: id,
                totalScore: totalScore,
                currentStage: currentStage,
                lastUpdated: lastUpdated,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> totalScore = const Value.absent(),
                Value<int> currentStage = const Value.absent(),
                required DateTime lastUpdated,
              }) => ScoreRecordsCompanion.insert(
                id: id,
                totalScore: totalScore,
                currentStage: currentStage,
                lastUpdated: lastUpdated,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ScoreRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScoreRecordsTable,
      ScoreRecord,
      $$ScoreRecordsTableFilterComposer,
      $$ScoreRecordsTableOrderingComposer,
      $$ScoreRecordsTableAnnotationComposer,
      $$ScoreRecordsTableCreateCompanionBuilder,
      $$ScoreRecordsTableUpdateCompanionBuilder,
      (
        ScoreRecord,
        BaseReferences<_$AppDatabase, $ScoreRecordsTable, ScoreRecord>,
      ),
      ScoreRecord,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$GameSessionsTableTableManager get gameSessions =>
      $$GameSessionsTableTableManager(_db, _db.gameSessions);
  $$GameCellsTableTableManager get gameCells =>
      $$GameCellsTableTableManager(_db, _db.gameCells);
  $$ScoreRecordsTableTableManager get scoreRecords =>
      $$ScoreRecordsTableTableManager(_db, _db.scoreRecords);
}
