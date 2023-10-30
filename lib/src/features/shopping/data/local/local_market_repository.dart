import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/features/shopping/domain/market.dart';
import 'package:homeasier/src/infrastructure/local_db/i_local_db.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'local_market_repository.g.dart';

class LocalMarketRepository {
  LocalMarketRepository(this.ref);

  final Ref ref;

  static const String marketsKey = 'markets';
  static const String posKey = 'marketsPos';

  /// Récupère la liste des magasins stockée localement
  Future<List<Market>> getMarkets() async {
    final serializedMarket = <Market>[];
    final markets = await ref.read(localDbProvider).getData(marketsKey)
        as List<Map<String, String>>?;
    if (markets != null && markets.isNotEmpty) {
      markets.map((market) => serializedMarket.add(Market.fromJson(market)));
      return serializedMarket;
    } else {
      return [];
    }
  }

  /// Remplace la liste des magasins stockée localement
  Future setMarkets(List<Market> markets) async {
    final serializedMarket = <Map<String, dynamic>>[];
    if (markets.isNotEmpty) {
      markets.map((market) => serializedMarket.add(market.toJson()));
      ref.read(localDbProvider).setData(marketsKey, serializedMarket);
    } else {
      ref.read(localDbProvider).setData(marketsKey, []);
    }
  }

  /// Récupère le position des magasins pour l'affichage
  Future<List<int>> getMarketsPos() async {
    final marketsPos = ref.read(localDbProvider).getData(posKey) as List<int>?;
    if (marketsPos != null) {
      return marketsPos;
    } else {
      return [];
    }
  }

  /// Remplace la position des magasins pour l'affichage
  Future setMarketsPos(List<int> marketsPos) async {
    ref.read(localDbProvider).setData(marketsKey, marketsPos);
  }
}

@Riverpod(keepAlive: true)
LocalMarketRepository localMarketRepository(Ref ref) {
  return LocalMarketRepository(ref);
}
