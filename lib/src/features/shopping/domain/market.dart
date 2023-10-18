import 'package:freezed_annotation/freezed_annotation.dart';

part 'market.freezed.dart';

@freezed
class Market with _$Market {
  factory Market({
    required int id,
    required String name,
    required int articleNumber,
    /// test
    required int position,
  }) = _Market;
}
