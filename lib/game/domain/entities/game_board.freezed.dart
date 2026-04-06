// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_board.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$GameBoard {
  int get stageNumber => throw _privateConstructorUsedError;
  int get columnCount => throw _privateConstructorUsedError;
  List<GameCell?> get cells => throw _privateConstructorUsedError;
  int get totalRowCount => throw _privateConstructorUsedError;
  int get roundsUsed => throw _privateConstructorUsedError;
  int get maxRounds => throw _privateConstructorUsedError;

  /// Create a copy of GameBoard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GameBoardCopyWith<GameBoard> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameBoardCopyWith<$Res> {
  factory $GameBoardCopyWith(GameBoard value, $Res Function(GameBoard) then) =
      _$GameBoardCopyWithImpl<$Res, GameBoard>;
  @useResult
  $Res call({
    int stageNumber,
    int columnCount,
    List<GameCell?> cells,
    int totalRowCount,
    int roundsUsed,
    int maxRounds,
  });
}

/// @nodoc
class _$GameBoardCopyWithImpl<$Res, $Val extends GameBoard>
    implements $GameBoardCopyWith<$Res> {
  _$GameBoardCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GameBoard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stageNumber = null,
    Object? columnCount = null,
    Object? cells = null,
    Object? totalRowCount = null,
    Object? roundsUsed = null,
    Object? maxRounds = null,
  }) {
    return _then(
      _value.copyWith(
            stageNumber: null == stageNumber
                ? _value.stageNumber
                : stageNumber // ignore: cast_nullable_to_non_nullable
                      as int,
            columnCount: null == columnCount
                ? _value.columnCount
                : columnCount // ignore: cast_nullable_to_non_nullable
                      as int,
            cells: null == cells
                ? _value.cells
                : cells // ignore: cast_nullable_to_non_nullable
                      as List<GameCell?>,
            totalRowCount: null == totalRowCount
                ? _value.totalRowCount
                : totalRowCount // ignore: cast_nullable_to_non_nullable
                      as int,
            roundsUsed: null == roundsUsed
                ? _value.roundsUsed
                : roundsUsed // ignore: cast_nullable_to_non_nullable
                      as int,
            maxRounds: null == maxRounds
                ? _value.maxRounds
                : maxRounds // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GameBoardImplCopyWith<$Res>
    implements $GameBoardCopyWith<$Res> {
  factory _$$GameBoardImplCopyWith(
    _$GameBoardImpl value,
    $Res Function(_$GameBoardImpl) then,
  ) = __$$GameBoardImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int stageNumber,
    int columnCount,
    List<GameCell?> cells,
    int totalRowCount,
    int roundsUsed,
    int maxRounds,
  });
}

/// @nodoc
class __$$GameBoardImplCopyWithImpl<$Res>
    extends _$GameBoardCopyWithImpl<$Res, _$GameBoardImpl>
    implements _$$GameBoardImplCopyWith<$Res> {
  __$$GameBoardImplCopyWithImpl(
    _$GameBoardImpl _value,
    $Res Function(_$GameBoardImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GameBoard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stageNumber = null,
    Object? columnCount = null,
    Object? cells = null,
    Object? totalRowCount = null,
    Object? roundsUsed = null,
    Object? maxRounds = null,
  }) {
    return _then(
      _$GameBoardImpl(
        stageNumber: null == stageNumber
            ? _value.stageNumber
            : stageNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        columnCount: null == columnCount
            ? _value.columnCount
            : columnCount // ignore: cast_nullable_to_non_nullable
                  as int,
        cells: null == cells
            ? _value._cells
            : cells // ignore: cast_nullable_to_non_nullable
                  as List<GameCell?>,
        totalRowCount: null == totalRowCount
            ? _value.totalRowCount
            : totalRowCount // ignore: cast_nullable_to_non_nullable
                  as int,
        roundsUsed: null == roundsUsed
            ? _value.roundsUsed
            : roundsUsed // ignore: cast_nullable_to_non_nullable
                  as int,
        maxRounds: null == maxRounds
            ? _value.maxRounds
            : maxRounds // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$GameBoardImpl extends _GameBoard {
  const _$GameBoardImpl({
    required this.stageNumber,
    required this.columnCount,
    required final List<GameCell?> cells,
    required this.totalRowCount,
    required this.roundsUsed,
    required this.maxRounds,
  }) : _cells = cells,
       super._();

  @override
  final int stageNumber;
  @override
  final int columnCount;
  final List<GameCell?> _cells;
  @override
  List<GameCell?> get cells {
    if (_cells is EqualUnmodifiableListView) return _cells;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cells);
  }

  @override
  final int totalRowCount;
  @override
  final int roundsUsed;
  @override
  final int maxRounds;

  @override
  String toString() {
    return 'GameBoard(stageNumber: $stageNumber, columnCount: $columnCount, cells: $cells, totalRowCount: $totalRowCount, roundsUsed: $roundsUsed, maxRounds: $maxRounds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameBoardImpl &&
            (identical(other.stageNumber, stageNumber) ||
                other.stageNumber == stageNumber) &&
            (identical(other.columnCount, columnCount) ||
                other.columnCount == columnCount) &&
            const DeepCollectionEquality().equals(other._cells, _cells) &&
            (identical(other.totalRowCount, totalRowCount) ||
                other.totalRowCount == totalRowCount) &&
            (identical(other.roundsUsed, roundsUsed) ||
                other.roundsUsed == roundsUsed) &&
            (identical(other.maxRounds, maxRounds) ||
                other.maxRounds == maxRounds));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    stageNumber,
    columnCount,
    const DeepCollectionEquality().hash(_cells),
    totalRowCount,
    roundsUsed,
    maxRounds,
  );

  /// Create a copy of GameBoard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GameBoardImplCopyWith<_$GameBoardImpl> get copyWith =>
      __$$GameBoardImplCopyWithImpl<_$GameBoardImpl>(this, _$identity);
}

abstract class _GameBoard extends GameBoard {
  const factory _GameBoard({
    required final int stageNumber,
    required final int columnCount,
    required final List<GameCell?> cells,
    required final int totalRowCount,
    required final int roundsUsed,
    required final int maxRounds,
  }) = _$GameBoardImpl;
  const _GameBoard._() : super._();

  @override
  int get stageNumber;
  @override
  int get columnCount;
  @override
  List<GameCell?> get cells;
  @override
  int get totalRowCount;
  @override
  int get roundsUsed;
  @override
  int get maxRounds;

  /// Create a copy of GameBoard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GameBoardImplCopyWith<_$GameBoardImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
