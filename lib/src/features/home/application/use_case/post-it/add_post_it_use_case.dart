import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/auth/persistence/i_auth_repository.dart';
import 'package:homeasier/src/features/home/application/providers/post_it_list_provider.dart';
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
      final user = ref.read(authRepositoryProvider).getUser()!;
      
      //* Récupère l'ID du document parent
      final parentDocId = await repo.getMyParentDocId();

      //* Serialisation du nouveau post it
      PostIt postIt = PostIt(
        text: text,
        author: user.username,
        lastUpdate: DateTime.now(),
        parentId: parentDocId,
      );

      //* Enregistre le post it en DB et récupère son ID
      final postItID = await repo.setPostIt(postIt);
      
      //* Ajoute l'ID au post it serialisé
      postIt = postIt.copyWith(id: postItID);
      
      //* Ajoute le post it au provider
      ref.read(postItListProvider.notifier).addPostIt(postIt);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}

@riverpod
AddPostItUseCase addPostItUseCase(AddPostItUseCaseRef ref) {
  return AddPostItUseCase(ref);
}
