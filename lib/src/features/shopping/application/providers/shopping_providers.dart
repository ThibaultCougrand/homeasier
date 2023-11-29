import 'package:homeasier/src/features/shopping/domain/market.dart';
import 'package:homeasier/src/features/shopping/persistance/local/i_market_local_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shopping_providers.g.dart';

@riverpod
class MarketList extends _$MarketList {
  @override
  FutureOr<List<Market>> build() {
    return init();
  }

  Future<List<Market>> init() async {
    final repo = ref.read(marketLocalRepositoryProvider);
    return repo.getMarkets();
  }

  void change(List<Market> newValue) {
    state = AsyncValue.data(newValue);
  }
}
