import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/features/shopping/domain/market.dart';
import 'package:homeasier/src/features/shopping/persistance/local/i_market_local_repository.dart';
import 'package:homeasier/src/infrastructure/local_db/i_local_db.dart';

class MarketLocalRepository implements IMarketLocalRepository {
  MarketLocalRepository(this.ref);

  final Ref ref;

  static const String marketsKey = 'markets';
  static const String orderKey = 'marketsOrder';

  /// Récupère la liste des magasins stockée localement
  @override
  Future<List<Market>> getMarkets() async {
    final serializedMarket = <Market>[];
    final markets = await ref.read(localDbProvider).getData(marketsKey);
    if (markets != null && markets.isNotEmpty) {
      for (var market in markets) {
        if (marketsKey is Map<String, dynamic>) {
          serializedMarket.add(Market.fromJson(market));
        }
      }
      return serializedMarket;
    } else {
      return [];
    }
  }

  /// Remplace la liste des magasins stockée localement
  @override
  Future<void> setMarkets(List<Market> markets) async {
    final serializedMarket = <Map<String, dynamic>>[];
    if (markets.isNotEmpty) {
      for (Market market in markets) {
        serializedMarket.add(market.toJson());
      }
      ref.read(localDbProvider).setData(marketsKey, serializedMarket);
    }
  }
}
