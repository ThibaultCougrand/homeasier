import 'package:homeasier/src/features/auth/persistence/i_auth_repository.dart';
import 'package:homeasier/src/features/home/application/use_case/post-it/add_post_it_use_case.dart';
import 'package:homeasier/src/features/home/application/use_case/post-it/delete_post_it_use_case.dart';
import 'package:homeasier/src/features/home/application/use_case/reorder_home_grid_use_case.dart';
import 'package:homeasier/src/features/home/application/use_case/post-it/update_post_it_use_case.dart';
import 'package:homeasier/src/features/home/domain/post_it.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_controller.g.dart';

@riverpod
class HomeController extends _$HomeController {
  @override
  FutureOr<void> build() {}

  Future<void> reorderHomeGrid(int oldIndex, int newIndex) async {
    final useCase = ref.read(reorderHomeGridUseCaseProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => useCase.execute(oldIndex, newIndex));
  }

  Future<void> addPostIt(String text) async {
    final useCase = ref.read(addPostItUseCaseProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => useCase.execute(text));
  }

  Future<void> updatePostIt(String text, PostIt postIt) async {
    final useCase = ref.read(updatePostItUseCaseProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => useCase.execute(text, postIt));
  }

  Future<void> deletePostIt(PostIt postIt) async {
    final useCase = ref.read(deletePostItUseCaseProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => useCase.execute(postIt));
  }

  Future<void> signOut() async {
    final repo = ref.read(authRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => repo.signout());
  }
}
