import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/features/home/persistence/i_home_repository.dart';

class HomeRepository implements IHomeRepository {
  HomeRepository(this.ref);

  final Ref ref;

  @override
  Future<List<int>> getHomeGridOrder() async {
    return [1, 2, 3, 4, 5, 6, 7, 8];
  }

  @override
  Future<void> setHomeGridOrder(List<int> order) {
    // TODO: implement setHomeGridOrder
    throw UnimplementedError();
  }
}
