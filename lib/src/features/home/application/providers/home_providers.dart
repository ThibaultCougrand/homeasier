import 'package:homeasier/src/features/home/domain/post_it.dart';
import 'package:homeasier/src/features/home/persistence/local/i_home_grid_order_local_repository.dart';
import 'package:homeasier/src/features/home/persistence/remote/i_home_post_it_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_providers.g.dart';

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

@Riverpod(keepAlive: true)
class PostItList extends _$PostItList {
  @override
  FutureOr<List<PostIt>> build() {
    return init();
  }

  Future<List<PostIt>> init() async {
    final repo = ref.read(homePostItRemoteRepositoryProvider);
    return repo.fetchPostIt();
  }

  void change(List<PostIt> newValue) {
    state = AsyncValue.data(newValue);
  }
}
