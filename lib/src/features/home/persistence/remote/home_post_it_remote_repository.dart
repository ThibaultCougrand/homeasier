import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/features/auth/persistence/i_auth_repository.dart';
import 'package:homeasier/src/features/home/domain/post_it.dart';
import 'package:homeasier/src/features/home/persistence/remote/i_home_post_it_remote_repository.dart';
import 'package:homeasier/src/infrastructure/remote_db/firestore/app_document.dart';
import 'package:homeasier/src/infrastructure/remote_db/i_remote_db.dart';

class HomePostItRemoteRepository implements IHomePostItRemoteRepository {
  HomePostItRemoteRepository(this.ref);

  final Ref ref;

  @override
  Future<List<PostIt>> fetchPostIt() async {
    try {
      final allPostIt = <PostIt>[];

      final user = ref.read(authRepositoryProvider).getUser();
      if (user != null) {
        final myPostItDoc =
            await ref.read(remoteDbProvider).getDocsByUser(user.uid, 'post-it');
        final mySharedPostItDoc = await ref
            .read(remoteDbProvider)
            .getDocsBySharedUser(user.uid, 'post-it');

        for (AppDocument doc in myPostItDoc + mySharedPostItDoc) {
          final list = await ref
              .read(remoteDbProvider)
              .getDocsToSubCollection('post-it', doc.id, 'post-it');

          for (AppDocument doc in list) {
            dynamic updatedAt = doc.datas["updatedAt"] as Timestamp;
            updatedAt = updatedAt.toDate();

            final postIt = PostIt(
                id: doc.id,
                text: doc.datas['text'],
                author: doc.datas['author'],
                updatedAt: updatedAt);
            allPostIt.add(postIt);
          }
        }
      }

      return allPostIt;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}
