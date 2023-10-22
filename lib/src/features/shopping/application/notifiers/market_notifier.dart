import 'package:homeasier/src/features/shopping/data/local/local_market_repository.dart';
import 'package:homeasier/src/features/shopping/domain/market.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'market_notifier.g.dart';

@Riverpod(keepAlive: true)
class MarketNotifier extends _$MarketNotifier {
  @override
  Future<List<Market>> build() {
    final localMarkets = ref.read(localMarketRepositoryProvider).fetchMarkets();
    //synchroMarkets(localMarkets);
    return localMarkets;
  }

  void synchroMarkets(Future<List<Market>> localMarkets) {
    // TODO : implémenter avec l'algo dans mes notes
  }

  void setMarkets(List<Market> markets) {
    state = AsyncData(markets);
  }
}
