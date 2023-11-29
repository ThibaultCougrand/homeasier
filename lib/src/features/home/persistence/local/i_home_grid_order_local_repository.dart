import 'package:homeasier/src/features/home/persistence/local/home_grid_order_local_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_home_grid_order_local_repository.g.dart';

abstract class IHomeGridOrderLocalRepository {
  Future<List<int>> getHomeGridOrder(); 
  Future<void> setHomeGridOrder(List<int> order);
}

@Riverpod(keepAlive: true)
IHomeGridOrderLocalRepository homeGridOrderLocalRepository(HomeGridOrderLocalRepositoryRef ref) {
  return HomeGridOrderLocalRepository(ref);
}
