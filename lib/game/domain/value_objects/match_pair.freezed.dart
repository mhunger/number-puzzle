// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'match_pair.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$MatchPair {
  CellPosition get first => throw _privateConstructorUsedError;
  CellPosition get second => throw _privateConstructorUsedError;

  /// Create a copy of MatchPair
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MatchPairCopyWith<MatchPair> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MatchPairCopyWith<$Res> {
  factory $MatchPairCopyWith(MatchPair value, $Res Function(MatchPair) then) =
      _$MatchPairCopyWithImpl<$Res, MatchPair>;
  @useResult
  $Res call({CellPosition first, CellPosition second});

  $CellPositionCopyWith<$Res> get first;
  $CellPositionCopyWith<$Res> get second;
}

/// @nodoc
class _$MatchPairCopyWithImpl<$Res, $Val extends MatchPair>
    implements $MatchPairCopyWith<$Res> {
  _$MatchPairCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MatchPair
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? first = null, Object? second = null}) {
    return _then(
      _value.copyWith(
            first: null == first
                ? _value.first
                : first // ignore: cast_nullable_to_non_nullable
                      as CellPosition,
            second: null == second
                ? _value.second
                : second // ignore: cast_nullable_to_non_nullable
                      as CellPosition,
          )
          as $Val,
    );
  }

  /// Create a copy of MatchPair
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CellPositionCopyWith<$Res> get first {
    return $CellPositionCopyWith<$Res>(_value.first, (value) {
      return _then(_value.copyWith(first: value) as $Val);
    });
  }

  /// Create a copy of MatchPair
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CellPositionCopyWith<$Res> get second {
    return $CellPositionCopyWith<$Res>(_value.second, (value) {
      return _then(_value.copyWith(second: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MatchPairImplCopyWith<$Res>
    implements $MatchPairCopyWith<$Res> {
  factory _$$MatchPairImplCopyWith(
    _$MatchPairImpl value,
    $Res Function(_$MatchPairImpl) then,
  ) = __$$MatchPairImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({CellPosition first, CellPosition second});

  @override
  $CellPositionCopyWith<$Res> get first;
  @override
  $CellPositionCopyWith<$Res> get second;
}

/// @nodoc
class __$$MatchPairImplCopyWithImpl<$Res>
    extends _$MatchPairCopyWithImpl<$Res, _$MatchPairImpl>
    implements _$$MatchPairImplCopyWith<$Res> {
  __$$MatchPairImplCopyWithImpl(
    _$MatchPairImpl _value,
    $Res Function(_$MatchPairImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MatchPair
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? first = null, Object? second = null}) {
    return _then(
      _$MatchPairImpl(
        first: null == first
            ? _value.first
            : first // ignore: cast_nullable_to_non_nullable
                  as CellPosition,
        second: null == second
            ? _value.second
            : second // ignore: cast_nullable_to_non_nullable
                  as CellPosition,
      ),
    );
  }
}

/// @nodoc

class _$MatchPairImpl implements _MatchPair {
  const _$MatchPairImpl({required this.first, required this.second});

  @override
  final CellPosition first;
  @override
  final CellPosition second;

  @override
  String toString() {
    return 'MatchPair(first: $first, second: $second)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MatchPairImpl &&
            (identical(other.first, first) || other.first == first) &&
            (identical(other.second, second) || other.second == second));
  }

  @override
  int get hashCode => Object.hash(runtimeType, first, second);

  /// Create a copy of MatchPair
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MatchPairImplCopyWith<_$MatchPairImpl> get copyWith =>
      __$$MatchPairImplCopyWithImpl<_$MatchPairImpl>(this, _$identity);
}

abstract class _MatchPair implements MatchPair {
  const factory _MatchPair({
    required final CellPosition first,
    required final CellPosition second,
  }) = _$MatchPairImpl;

  @override
  CellPosition get first;
  @override
  CellPosition get second;

  /// Create a copy of MatchPair
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MatchPairImplCopyWith<_$MatchPairImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
