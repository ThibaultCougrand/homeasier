import 'package:homeasier/src/features/shopping/data/local/local_market_repository.dart';
import 'package:homeasier/src/features/shopping/domain/market.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'market_service.g.dart';

@Riverpod(keepAlive: true)
class MarketService extends _$MarketService {
  Future<List<Market>> _synchroMarkets() async {
    //final localMarkets = ref.read(localMarketRepositoryProvider).fetchMarkets();
    return [];
  }

  @override
  Future<List<Market>> build() {
    _synchroMarkets();
    final Future<List<Market>> localMarkets = Future(() => <Market>[
          Market(
            id: 1,
            position: 1,
            lastUpdate: DateTime.now(),
            name: 'Auchan',
          ),
          Market(
            id: 2,
            position: 2,
            lastUpdate: DateTime.now(),
            name: 'Carrefour',
          ),
          Market(
            id: 3,
            position: 3,
            lastUpdate: DateTime.now(),
            name: 'Grand Frais',
          ),
        ]);
    return localMarkets;
  }

  Future<void> addMarket(Market market) async {
    //* État du state à la fin des traitements
    final newState = [...state.requireValue, market];

    //* Mise à jouer du répo local
    final value = await AsyncValue.guard(
      () => ref.read(localMarketRepositoryProvider).setMarkets(newState),
    );
    if (value.hasError) {
      // TODO : gestion d'erreur
      throw AsyncError(value.error!, StackTrace.current);
    }

    //* On applique le nouveau state
    state = AsyncValue.data(newState);
  }
}
