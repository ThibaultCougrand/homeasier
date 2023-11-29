import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/features/home/persistence/local/i_home_grid_order_local_repository.dart';
import 'package:homeasier/src/infrastructure/local_db/i_local_db.dart';

class HomeGridOrderLocalRepository implements IHomeGridOrderLocalRepository {
  HomeGridOrderLocalRepository(this.ref);

  final Ref ref;

  static const String _homeGridOrderKey = 'homeGridOrder';

  @override
  Future<List<int>> getHomeGridOrder() async {
    final result = <int>[];
    final json = await ref.read(localDbProvider).getData(_homeGridOrderKey);
    if (json == null || json.isEmpty) {
      return [1, 2, 3, 4, 5, 6, 7, 8];
    }

    for (var value in json) {
      if (value is int) {
        result.add(value);
      }
    }
    return result;
  }

  @override
  Future<void> setHomeGridOrder(List<int> order) async {
    await ref.read(localDbProvider).setData(_homeGridOrderKey, order);
  }
}
