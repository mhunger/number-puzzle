// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$GameState {
  GameStatus get status => throw _privateConstructorUsedError;
  GameBoard? get board => throw _privateConstructorUsedError;
  int get totalScore => throw _privateConstructorUsedError;
  int get currentRound => throw _privateConstructorUsedError;
  CellPosition? get dragStart => throw _privateConstructorUsedError;
  CellPosition? get dragCurrent => throw _privateConstructorUsedError;
  MatchPair? get highlightedPair => throw _privateConstructorUsedError;
  int? get hintPairCount => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GameStateCopyWith<GameState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameStateCopyWith<$Res> {
  factory $GameStateCopyWith(GameState value, $Res Function(GameState) then) =
      _$GameStateCopyWithImpl<$Res, GameState>;
  @useResult
  $Res call({
    GameStatus status,
    GameBoard? board,
    int totalScore,
    int currentRound,
    CellPosition? dragStart,
    CellPosition? dragCurrent,
    MatchPair? highlightedPair,
    int? hintPairCount,
    String? errorMessage,
  });

  $GameBoardCopyWith<$Res>? get board;
  $CellPositionCopyWith<$Res>? get dragStart;
  $CellPositionCopyWith<$Res>? get dragCurrent;
  $MatchPairCopyWith<$Res>? get highlightedPair;
}

/// @nodoc
class _$GameStateCopyWithImpl<$Res, $Val extends GameState>
    implements $GameStateCopyWith<$Res> {
  _$GameStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? board = freezed,
    Object? totalScore = null,
    Object? currentRound = null,
    Object? dragStart = freezed,
    Object? dragCurrent = freezed,
    Object? highlightedPair = freezed,
    Object? hintPairCount = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as GameStatus,
            board: freezed == board
                ? _value.board
                : board // ignore: cast_nullable_to_non_nullable
                      as GameBoard?,
            totalScore: null == totalScore
                ? _value.totalScore
                : totalScore // ignore: cast_nullable_to_non_nullable
                      as int,
            currentRound: null == currentRound
                ? _value.currentRound
                : currentRound // ignore: cast_nullable_to_non_nullable
                      as int,
            dragStart: freezed == dragStart
                ? _value.dragStart
                : dragStart // ignore: cast_nullable_to_non_nullable
                      as CellPosition?,
            dragCurrent: freezed == dragCurrent
                ? _value.dragCurrent
                : dragCurrent // ignore: cast_nullable_to_non_nullable
                      as CellPosition?,
            highlightedPair: freezed == highlightedPair
                ? _value.highlightedPair
                : highlightedPair // ignore: cast_nullable_to_non_nullable
                      as MatchPair?,
            hintPairCount: freezed == hintPairCount
                ? _value.hintPairCount
                : hintPairCount // ignore: cast_nullable_to_non_nullable
                      as int?,
            errorMessage: freezed == errorMessage
                ? _value.errorMessage
                : errorMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GameBoardCopyWith<$Res>? get board {
    if (_value.board == null) {
      return null;
    }

    return $GameBoardCopyWith<$Res>(_value.board!, (value) {
      return _then(_value.copyWith(board: value) as $Val);
    });
  }

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CellPositionCopyWith<$Res>? get dragStart {
    if (_value.dragStart == null) {
      return null;
    }

    return $CellPositionCopyWith<$Res>(_value.dragStart!, (value) {
      return _then(_value.copyWith(dragStart: value) as $Val);
    });
  }

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CellPositionCopyWith<$Res>? get dragCurrent {
    if (_value.dragCurrent == null) {
      return null;
    }

    return $CellPositionCopyWith<$Res>(_value.dragCurrent!, (value) {
      return _then(_value.copyWith(dragCurrent: value) as $Val);
    });
  }

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MatchPairCopyWith<$Res>? get highlightedPair {
    if (_value.highlightedPair == null) {
      return null;
    }

    return $MatchPairCopyWith<$Res>(_value.highlightedPair!, (value) {
      return _then(_value.copyWith(highlightedPair: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GameStateImplCopyWith<$Res>
    implements $GameStateCopyWith<$Res> {
  factory _$$GameStateImplCopyWith(
    _$GameStateImpl value,
    $Res Function(_$GameStateImpl) then,
  ) = __$$GameStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    GameStatus status,
    GameBoard? board,
    int totalScore,
    int currentRound,
    CellPosition? dragStart,
    CellPosition? dragCurrent,
    MatchPair? highlightedPair,
    int? hintPairCount,
    String? errorMessage,
  });

  @override
  $GameBoardCopyWith<$Res>? get board;
  @override
  $CellPositionCopyWith<$Res>? get dragStart;
  @override
  $CellPositionCopyWith<$Res>? get dragCurrent;
  @override
  $MatchPairCopyWith<$Res>? get highlightedPair;
}

/// @nodoc
class __$$GameStateImplCopyWithImpl<$Res>
    extends _$GameStateCopyWithImpl<$Res, _$GameStateImpl>
    implements _$$GameStateImplCopyWith<$Res> {
  __$$GameStateImplCopyWithImpl(
    _$GameStateImpl _value,
    $Res Function(_$GameStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? board = freezed,
    Object? totalScore = null,
    Object? currentRound = null,
    Object? dragStart = freezed,
    Object? dragCurrent = freezed,
    Object? highlightedPair = freezed,
    Object? hintPairCount = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _$GameStateImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as GameStatus,
        board: freezed == board
            ? _value.board
            : board // ignore: cast_nullable_to_non_nullable
                  as GameBoard?,
        totalScore: null == totalScore
            ? _value.totalScore
            : totalScore // ignore: cast_nullable_to_non_nullable
                  as int,
        currentRound: null == currentRound
            ? _value.currentRound
            : currentRound // ignore: cast_nullable_to_non_nullable
                  as int,
        dragStart: freezed == dragStart
            ? _value.dragStart
            : dragStart // ignore: cast_nullable_to_non_nullable
                  as CellPosition?,
        dragCurrent: freezed == dragCurrent
            ? _value.dragCurrent
            : dragCurrent // ignore: cast_nullable_to_non_nullable
                  as CellPosition?,
        highlightedPair: freezed == highlightedPair
            ? _value.highlightedPair
            : highlightedPair // ignore: cast_nullable_to_non_nullable
                  as MatchPair?,
        hintPairCount: freezed == hintPairCount
            ? _value.hintPairCount
            : hintPairCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$GameStateImpl extends _GameState {
  const _$GameStateImpl({
    required this.status,
    this.board,
    required this.totalScore,
    required this.currentRound,
    this.dragStart,
    this.dragCurrent,
    this.highlightedPair,
    this.hintPairCount,
    this.errorMessage,
  }) : super._();

  @override
  final GameStatus status;
  @override
  final GameBoard? board;
  @override
  final int totalScore;
  @override
  final int currentRound;
  @override
  final CellPosition? dragStart;
  @override
  final CellPosition? dragCurrent;
  @override
  final MatchPair? highlightedPair;
  @override
  final int? hintPairCount;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'GameState(status: $status, board: $board, totalScore: $totalScore, currentRound: $currentRound, dragStart: $dragStart, dragCurrent: $dragCurrent, highlightedPair: $highlightedPair, hintPairCount: $hintPairCount, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.board, board) || other.board == board) &&
            (identical(other.totalScore, totalScore) ||
                other.totalScore == totalScore) &&
            (identical(other.currentRound, currentRound) ||
                other.currentRound == currentRound) &&
            (identical(other.dragStart, dragStart) ||
                other.dragStart == dragStart) &&
            (identical(other.dragCurrent, dragCurrent) ||
                other.dragCurrent == dragCurrent) &&
            (identical(other.highlightedPair, highlightedPair) ||
                other.highlightedPair == highlightedPair) &&
            (identical(other.hintPairCount, hintPairCount) ||
                other.hintPairCount == hintPairCount) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    status,
    board,
    totalScore,
    currentRound,
    dragStart,
    dragCurrent,
    highlightedPair,
    hintPairCount,
    errorMessage,
  );

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GameStateImplCopyWith<_$GameStateImpl> get copyWith =>
      __$$GameStateImplCopyWithImpl<_$GameStateImpl>(this, _$identity);
}

abstract class _GameState extends GameState {
  const factory _GameState({
    required final GameStatus status,
    final GameBoard? board,
    required final int totalScore,
    required final int currentRound,
    final CellPosition? dragStart,
    final CellPosition? dragCurrent,
    final MatchPair? highlightedPair,
    final int? hintPairCount,
    final String? errorMessage,
  }) = _$GameStateImpl;
  const _GameState._() : super._();

  @override
  GameStatus get status;
  @override
  GameBoard? get board;
  @override
  int get totalScore;
  @override
  int get currentRound;
  @override
  CellPosition? get dragStart;
  @override
  CellPosition? get dragCurrent;
  @override
  MatchPair? get highlightedPair;
  @override
  int? get hintPairCount;
  @override
  String? get errorMessage;

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GameStateImplCopyWith<_$GameStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
