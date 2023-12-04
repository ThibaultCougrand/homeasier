import 'package:homeasier/src/features/home/domain/post_it.dart';
import 'package:homeasier/src/features/home/persistence/remote/home_post_it_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_home_post_it_remote_repository.g.dart';

abstract class IHomePostItRemoteRepository {
  Future<List<PostIt>> fetchPostIt();
}

@Riverpod(keepAlive: true)
IHomePostItRemoteRepository homePostItRemoteRepository(
    HomePostItRemoteRepositoryRef ref) {
  return HomePostItRemoteRepository(ref);
}
