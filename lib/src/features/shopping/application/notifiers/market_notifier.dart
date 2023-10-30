import 'package:homeasier/src/features/shopping/data/local/local_market_repository.dart';
import 'package:homeasier/src/features/shopping/domain/market.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'market_notifier.g.dart';

@Riverpod(keepAlive: true)
class MarketNotifier extends _$MarketNotifier {
  @override
  Future<List<Market>> build() {
    //final localMarkets = ref.read(localMarketRepositoryProvider).fetchMarkets();
    //synchroMarkets(localMarkets);
    final Future<List<Market>> localMarkets = Future(() => <Market>[
          Market(
            id: 1,
            lastUpdate: DateTime.now(),
            name: 'Auchan',
          ),
          Market(
            id: 2,
            lastUpdate: DateTime.now(),
            name: 'Carrefour',
          ),
          Market(
            id: 3,
            lastUpdate: DateTime.now(),
            name: 'Grand Frais',
          ),
        ]);
    return localMarkets;
  }

  void synchroMarkets(Future<List<Market>> localMarkets) {
    // TODO : implémenter avec l'algo dans mes notes
  }

  
}
