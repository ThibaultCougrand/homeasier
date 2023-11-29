import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'market_controller.g.dart';

@riverpod
class MarketController extends _$MarketController {
  @override
  FutureOr<void> build() {}

  Future<void> addMarket(String name) async {
    throw UnimplementedError();
  }
}
