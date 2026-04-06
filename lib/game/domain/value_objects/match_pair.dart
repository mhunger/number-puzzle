import 'package:freezed_annotation/freezed_annotation.dart';

import 'cell_position.dart';

part 'match_pair.freezed.dart';

@freezed
abstract class MatchPair with _$MatchPair {
  const factory MatchPair({
    required CellPosition first,
    required CellPosition second,
  }) = _MatchPair;
}
