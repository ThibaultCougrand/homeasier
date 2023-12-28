import 'package:homeasier/src/features/home/persistence/local/i_home_grid_order_local_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_providers.g.dart';

/// Provider notifier pour stoquer l'ordre des boutons de la page home
@Riverpod(keepAlive: true)
class HomeGridOrder extends _$HomeGridOrder {
  @override
  FutureOr<List<int>> build() {
    return init();
  }

  Future<List<int>> init() async {
    final repo = ref.read(homeGridOrderLocalRepositoryProvider);
    return repo.getHomeGridOrder();
  }

  void change(List<int> newValue) {
    state = AsyncValue.data(newValue);
  }
}