// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cell_position.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$CellPosition {
  int get row => throw _privateConstructorUsedError;
  int get col => throw _privateConstructorUsedError;

  /// Create a copy of CellPosition
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CellPositionCopyWith<CellPosition> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CellPositionCopyWith<$Res> {
  factory $CellPositionCopyWith(
    CellPosition value,
    $Res Function(CellPosition) then,
  ) = _$CellPositionCopyWithImpl<$Res, CellPosition>;
  @useResult
  $Res call({int row, int col});
}

/// @nodoc
class _$CellPositionCopyWithImpl<$Res, $Val extends CellPosition>
    implements $CellPositionCopyWith<$Res> {
  _$CellPositionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CellPosition
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? row = null, Object? col = null}) {
    return _then(
      _value.copyWith(
            row: null == row
                ? _value.row
                : row // ignore: cast_nullable_to_non_nullable
                      as int,
            col: null == col
                ? _value.col
                : col // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CellPositionImplCopyWith<$Res>
    implements $CellPositionCopyWith<$Res> {
  factory _$$CellPositionImplCopyWith(
    _$CellPositionImpl value,
    $Res Function(_$CellPositionImpl) then,
  ) = __$$CellPositionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int row, int col});
}

/// @nodoc
class __$$CellPositionImplCopyWithImpl<$Res>
    extends _$CellPositionCopyWithImpl<$Res, _$CellPositionImpl>
    implements _$$CellPositionImplCopyWith<$Res> {
  __$$CellPositionImplCopyWithImpl(
    _$CellPositionImpl _value,
    $Res Function(_$CellPositionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CellPosition
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? row = null, Object? col = null}) {
    return _then(
      _$CellPositionImpl(
        row: null == row
            ? _value.row
            : row // ignore: cast_nullable_to_non_nullable
                  as int,
        col: null == col
            ? _value.col
            : col // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$CellPositionImpl implements _CellPosition {
  const _$CellPositionImpl({required this.row, required this.col});

  @override
  final int row;
  @override
  final int col;

  @override
  String toString() {
    return 'CellPosition(row: $row, col: $col)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CellPositionImpl &&
            (identical(other.row, row) || other.row == row) &&
            (identical(other.col, col) || other.col == col));
  }

  @override
  int get hashCode => Object.hash(runtimeType, row, col);

  /// Create a copy of CellPosition
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CellPositionImplCopyWith<_$CellPositionImpl> get copyWith =>
      __$$CellPositionImplCopyWithImpl<_$CellPositionImpl>(this, _$identity);
}

abstract class _CellPosition implements CellPosition {
  const factory _CellPosition({
    required final int row,
    required final int col,
  }) = _$CellPositionImpl;

  @override
  int get row;
  @override
  int get col;

  /// Create a copy of CellPosition
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CellPositionImplCopyWith<_$CellPositionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
