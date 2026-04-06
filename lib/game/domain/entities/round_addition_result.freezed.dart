// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'round_addition_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$RoundAdditionResult {
  GameBoard get updatedBoard => throw _privateConstructorUsedError;
  int get roundNumber => throw _privateConstructorUsedError;
  int get cellsAdded => throw _privateConstructorUsedError;

  /// Create a copy of RoundAdditionResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RoundAdditionResultCopyWith<RoundAdditionResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoundAdditionResultCopyWith<$Res> {
  factory $RoundAdditionResultCopyWith(
    RoundAdditionResult value,
    $Res Function(RoundAdditionResult) then,
  ) = _$RoundAdditionResultCopyWithImpl<$Res, RoundAdditionResult>;
  @useResult
  $Res call({GameBoard updatedBoard, int roundNumber, int cellsAdded});

  $GameBoardCopyWith<$Res> get updatedBoard;
}

/// @nodoc
class _$RoundAdditionResultCopyWithImpl<$Res, $Val extends RoundAdditionResult>
    implements $RoundAdditionResultCopyWith<$Res> {
  _$RoundAdditionResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RoundAdditionResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? updatedBoard = null,
    Object? roundNumber = null,
    Object? cellsAdded = null,
  }) {
    return _then(
      _value.copyWith(
            updatedBoard: null == updatedBoard
                ? _value.updatedBoard
                : updatedBoard // ignore: cast_nullable_to_non_nullable
                      as GameBoard,
            roundNumber: null == roundNumber
                ? _value.roundNumber
                : roundNumber // ignore: cast_nullable_to_non_nullable
                      as int,
            cellsAdded: null == cellsAdded
                ? _value.cellsAdded
                : cellsAdded // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }

  /// Create a copy of RoundAdditionResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GameBoardCopyWith<$Res> get updatedBoard {
    return $GameBoardCopyWith<$Res>(_value.updatedBoard, (value) {
      return _then(_value.copyWith(updatedBoard: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RoundAdditionResultImplCopyWith<$Res>
    implements $RoundAdditionResultCopyWith<$Res> {
  factory _$$RoundAdditionResultImplCopyWith(
    _$RoundAdditionResultImpl value,
    $Res Function(_$RoundAdditionResultImpl) then,
  ) = __$$RoundAdditionResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({GameBoard updatedBoard, int roundNumber, int cellsAdded});

  @override
  $GameBoardCopyWith<$Res> get updatedBoard;
}

/// @nodoc
class __$$RoundAdditionResultImplCopyWithImpl<$Res>
    extends _$RoundAdditionResultCopyWithImpl<$Res, _$RoundAdditionResultImpl>
    implements _$$RoundAdditionResultImplCopyWith<$Res> {
  __$$RoundAdditionResultImplCopyWithImpl(
    _$RoundAdditionResultImpl _value,
    $Res Function(_$RoundAdditionResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RoundAdditionResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? updatedBoard = null,
    Object? roundNumber = null,
    Object? cellsAdded = null,
  }) {
    return _then(
      _$RoundAdditionResultImpl(
        updatedBoard: null == updatedBoard
            ? _value.updatedBoard
            : updatedBoard // ignore: cast_nullable_to_non_nullable
                  as GameBoard,
        roundNumber: null == roundNumber
            ? _value.roundNumber
            : roundNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        cellsAdded: null == cellsAdded
            ? _value.cellsAdded
            : cellsAdded // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$RoundAdditionResultImpl implements _RoundAdditionResult {
  const _$RoundAdditionResultImpl({
    required this.updatedBoard,
    required this.roundNumber,
    required this.cellsAdded,
  });

  @override
  final GameBoard updatedBoard;
  @override
  final int roundNumber;
  @override
  final int cellsAdded;

  @override
  String toString() {
    return 'RoundAdditionResult(updatedBoard: $updatedBoard, roundNumber: $roundNumber, cellsAdded: $cellsAdded)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoundAdditionResultImpl &&
            (identical(other.updatedBoard, updatedBoard) ||
                other.updatedBoard == updatedBoard) &&
            (identical(other.roundNumber, roundNumber) ||
                other.roundNumber == roundNumber) &&
            (identical(other.cellsAdded, cellsAdded) ||
                other.cellsAdded == cellsAdded));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, updatedBoard, roundNumber, cellsAdded);

  /// Create a copy of RoundAdditionResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RoundAdditionResultImplCopyWith<_$RoundAdditionResultImpl> get copyWith =>
      __$$RoundAdditionResultImplCopyWithImpl<_$RoundAdditionResultImpl>(
        this,
        _$identity,
      );
}

abstract class _RoundAdditionResult implements RoundAdditionResult {
  const factory _RoundAdditionResult({
    required final GameBoard updatedBoard,
    required final int roundNumber,
    required final int cellsAdded,
  }) = _$RoundAdditionResultImpl;

  @override
  GameBoard get updatedBoard;
  @override
  int get roundNumber;
  @override
  int get cellsAdded;

  /// Create a copy of RoundAdditionResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RoundAdditionResultImplCopyWith<_$RoundAdditionResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
