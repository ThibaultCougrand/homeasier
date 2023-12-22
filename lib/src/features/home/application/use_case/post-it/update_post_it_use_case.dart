import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/exceptions/remote_db_exception.dart';
import 'package:homeasier/src/features/auth/persistence/i_auth_repository.dart';
import 'package:homeasier/src/features/home/application/providers/post_it_list_provider.dart';
import 'package:homeasier/src/features/home/domain/post_it.dart';
import 'package:homeasier/src/features/home/persistence/remote/i_home_post_it_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'update_post_it_use_case.g.dart';

class UpdatePostItUseCase {
  UpdatePostItUseCase(this.ref);

  final Ref ref;

  Future<void> execute(String text, PostIt postIt) async {
    try {
      final repo = ref.read(homePostItRemoteRepositoryProvider);
      final user = ref.read(authRepositoryProvider).getUser()!;

      PostIt newPostIt = PostIt(
        id: postIt.id,
        text: text,
        author: user.username,
        updatedAt: DateTime.now(),
        parentId: postIt.parentId,
      );

      await repo.updatePostIt(newPostIt);

      ref.read(postItListProvider.notifier).updatePostIt(newPostIt);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}

@riverpod
UpdatePostItUseCase updatePostItUseCase(UpdatePostItUseCaseRef ref) {
  return UpdatePostItUseCase(ref);
}
