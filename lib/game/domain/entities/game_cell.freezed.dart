// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_cell.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$GameCell {
  int get value => throw _privateConstructorUsedError;
  CellState get state => throw _privateConstructorUsedError;
  int get roundAddedIn => throw _privateConstructorUsedError;

  /// Create a copy of GameCell
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GameCellCopyWith<GameCell> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameCellCopyWith<$Res> {
  factory $GameCellCopyWith(GameCell value, $Res Function(GameCell) then) =
      _$GameCellCopyWithImpl<$Res, GameCell>;
  @useResult
  $Res call({int value, CellState state, int roundAddedIn});
}

/// @nodoc
class _$GameCellCopyWithImpl<$Res, $Val extends GameCell>
    implements $GameCellCopyWith<$Res> {
  _$GameCellCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GameCell
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? state = null,
    Object? roundAddedIn = null,
  }) {
    return _then(
      _value.copyWith(
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as int,
            state: null == state
                ? _value.state
                : state // ignore: cast_nullable_to_non_nullable
                      as CellState,
            roundAddedIn: null == roundAddedIn
                ? _value.roundAddedIn
                : roundAddedIn // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GameCellImplCopyWith<$Res>
    implements $GameCellCopyWith<$Res> {
  factory _$$GameCellImplCopyWith(
    _$GameCellImpl value,
    $Res Function(_$GameCellImpl) then,
  ) = __$$GameCellImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int value, CellState state, int roundAddedIn});
}

/// @nodoc
class __$$GameCellImplCopyWithImpl<$Res>
    extends _$GameCellCopyWithImpl<$Res, _$GameCellImpl>
    implements _$$GameCellImplCopyWith<$Res> {
  __$$GameCellImplCopyWithImpl(
    _$GameCellImpl _value,
    $Res Function(_$GameCellImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GameCell
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? state = null,
    Object? roundAddedIn = null,
  }) {
    return _then(
      _$GameCellImpl(
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as int,
        state: null == state
            ? _value.state
            : state // ignore: cast_nullable_to_non_nullable
                  as CellState,
        roundAddedIn: null == roundAddedIn
            ? _value.roundAddedIn
            : roundAddedIn // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$GameCellImpl extends _GameCell {
  const _$GameCellImpl({
    required this.value,
    required this.state,
    required this.roundAddedIn,
  }) : super._();

  @override
  final int value;
  @override
  final CellState state;
  @override
  final int roundAddedIn;

  @override
  String toString() {
    return 'GameCell(value: $value, state: $state, roundAddedIn: $roundAddedIn)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameCellImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.roundAddedIn, roundAddedIn) ||
                other.roundAddedIn == roundAddedIn));
  }

  @override
  int get hashCode => Object.hash(runtimeType, value, state, roundAddedIn);

  /// Create a copy of GameCell
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GameCellImplCopyWith<_$GameCellImpl> get copyWith =>
      __$$GameCellImplCopyWithImpl<_$GameCellImpl>(this, _$identity);
}

abstract class _GameCell extends GameCell {
  const factory _GameCell({
    required final int value,
    required final CellState state,
    required final int roundAddedIn,
  }) = _$GameCellImpl;
  const _GameCell._() : super._();

  @override
  int get value;
  @override
  CellState get state;
  @override
  int get roundAddedIn;

  /// Create a copy of GameCell
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GameCellImplCopyWith<_$GameCellImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
