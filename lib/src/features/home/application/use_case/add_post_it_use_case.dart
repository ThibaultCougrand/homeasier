import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/features/auth/persistence/i_auth_repository.dart';
import 'package:homeasier/src/features/home/application/providers/home_providers.dart';
import 'package:homeasier/src/features/home/domain/post_it.dart';
import 'package:homeasier/src/features/home/persistence/remote/i_home_post_it_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'add_post_it_use_case.g.dart';

class AddPostItUseCase {
  AddPostItUseCase(this.ref);

  final Ref ref;

  Future<void> execute(String text) async {
    try {
      final repo = ref.read(homePostItRemoteRepositoryProvider);
      // TODO : création des erreurs
      final user = ref.read(authRepositoryProvider).getUser();
      if (true) {
        throw AppException.unknownError();
      }

      // final parentDocId = repo.getMyParentDocId();
      // if (parentDocId == null) {
      //   throw AppException.unknownError();
      // }

      // PostIt postIt = PostIt(
      //   text: text,
      //   author: user.username,
      //   updatedAt: DateTime.now(),
      //   parentId: parentDocId,
      // );

      // final postItID = await repo.setPostIt(postIt);

      // postIt = postIt.copyWith(id: postItID);

      // ref.read(postItListProvider.notifier).addPostIt(postIt);
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}

@riverpod
AddPostItUseCase addPostItUseCase(AddPostItUseCaseRef ref) {
  return AddPostItUseCase(ref);
}
