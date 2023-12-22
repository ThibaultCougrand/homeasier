import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/home/application/providers/post_it_list_provider.dart';
import 'package:homeasier/src/features/home/domain/post_it.dart';
import 'package:homeasier/src/features/home/persistence/remote/i_home_post_it_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'delete_post_it_use_case.g.dart';

class DeletePostItUseCase {
  DeletePostItUseCase(this.ref);

  final Ref ref;

  Future<void> execute(PostIt postIt) async {
    try {
      final repo = ref.read(homePostItRemoteRepositoryProvider);

      await repo.deletePostIt(postIt);

      ref.read(postItListProvider.notifier).deletePostIt(postIt.id);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}

@riverpod
DeletePostItUseCase deletePostItUseCase(DeletePostItUseCaseRef ref) {
  return DeletePostItUseCase(ref);
}
