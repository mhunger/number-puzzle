import 'package:freezed_annotation/freezed_annotation.dart';

import '../value_objects/match_pair.dart';

part 'match_result.freezed.dart';

@freezed
abstract class MatchResult with _$MatchResult {
  const factory MatchResult({
    required MatchPair pair,
    required int pointsEarned,
    required int rowDistance,
  }) = _MatchResult;
}
