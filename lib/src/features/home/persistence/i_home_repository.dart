import 'package:homeasier/src/features/home/persistence/home_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_home_repository.g.dart';

abstract class IHomeRepository {
  Future<List<int>> getHomeGridOrder(); 
  Future<void> setHomeGridOrder(List<int> order);
}

@Riverpod(keepAlive: true)
IHomeRepository homeRepository(HomeRepositoryRef ref) {
  return HomeRepository(ref);
}
