import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/features/shopping/domain/market.dart';
import 'package:homeasier/src/infrastructure/local_db/i_local_db.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'local_market_repository.g.dart';

class LocalMarketRepository {
  LocalMarketRepository(this.ref);

  final Ref ref;

  static const String key = 'markets';

  Future<List<Market>> fetchMarkets() async {
    final serializedMarket = <Market>[];
    final markets = await ref.read(localDbProvider).getData(key)
        as List<Map<String, String>>?;
    if (markets != null && markets.isNotEmpty) {
      markets.map((market) => serializedMarket.add(Market.fromJson(market)));
      return serializedMarket;
    } else {
      return [];
    }
  }

  Future setMarkets(List<Market> markets) async {
    final serializedMarket = <Map<String, dynamic>>[];
    if (markets.isNotEmpty) {
      markets.map((market) => serializedMarket.add(market.toJson()));
      ref.read(localDbProvider).setData(key, serializedMarket);
    }
  }
}

@Riverpod(keepAlive: true)
LocalMarketRepository localMarketRepository(Ref ref) {
  return LocalMarketRepository(ref);
}
