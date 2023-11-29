import 'package:homeasier/src/features/shopping/domain/market.dart';
import 'package:homeasier/src/features/shopping/persistance/local/market_local_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_market_local_repository.g.dart';

abstract class IMarketLocalRepository {
  Future<List<Market>> getMarkets();
  Future<void> setMarkets(List<Market> markets);
}

@Riverpod(keepAlive: true)
IMarketLocalRepository marketLocalRepository(MarketLocalRepositoryRef ref) {
  return MarketLocalRepository(ref);
}
