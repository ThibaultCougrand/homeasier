import 'package:homeasier/src/features/shopping/data/local/local_market_repository.dart';
import 'package:homeasier/src/features/shopping/domain/market.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'market_notifier.g.dart';

@riverpod
class MarketNotifier extends _$MarketNotifier {
  @override
  FutureOr<List<Market>> build() {
    return ref.read(localMarketRepositoryProvider).fetchMarkets();
  }

  Future setMarkets(List<Market> markets) async {
    state = AsyncData(markets);
  }
}
