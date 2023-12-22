import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/auth/persistence/i_auth_repository.dart';
import 'package:homeasier/src/features/home/domain/post_it.dart';
import 'package:homeasier/src/features/home/persistence/remote/i_home_post_it_remote_repository.dart';
import 'package:homeasier/src/infrastructure/remote_db/i_remote_db.dart';

class HomePostItRemoteRepository implements IHomePostItRemoteRepository {
  HomePostItRemoteRepository(this.ref);

  final Ref ref;
  static const String collection = "post-its";
  static const String subCollection = "post-it";
  String? myParentDocId;

  Future<String> _createDocPostItParent(String uid) async {
    final data = <String, dynamic>{
      "userId": uid,
      "sharedWith": [],
    };
    return ref.read(remoteDbProvider).setDocToCollection(collection, data);
  }

  @override
  Future<String> getMyParentDocId({
    List<Map<String, dynamic>>? myPostItDoc,
  }) async {
    if (myParentDocId == null) {
      final user = ref.read(authRepositoryProvider).getUser()!;
      myPostItDoc ??=
          await ref.read(remoteDbProvider).getDocsByUser(user.uid, collection);

      if (myPostItDoc.isNotEmpty) {
        myParentDocId = myPostItDoc.first['id'];
      } else {
        myParentDocId = await _createDocPostItParent(user.uid);
      }
    }
    return myParentDocId!;
  }

  @override
  Future<List<PostIt>> fetchPostIt() async {
    try {
      final allPostIt = <PostIt>[];

      final user = ref.read(authRepositoryProvider).getUser()!;
      final myPostItDoc =
          await ref.read(remoteDbProvider).getDocsByUser(user.uid, collection);

      getMyParentDocId(myPostItDoc: myPostItDoc);

      final mySharedPostItDoc = await ref
          .read(remoteDbProvider)
          .getDocsBySharedUser(user.uid, collection);

      for (Map<String, dynamic> doc in myPostItDoc + mySharedPostItDoc) {
        final list = await ref
            .read(remoteDbProvider)
            .getDocsToSubCollection(collection, doc['id'], subCollection);

        for (Map<String, dynamic> doc in list) {
          allPostIt.add(PostIt.fromJson(doc));
        }
      }

      return allPostIt;
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<String> setPostIt(PostIt postIt) async {
    try {
      final data = <String, dynamic>{
        'text': postIt.text,
        'author': postIt.author,
        'updatedAt': postIt.updatedAt,
      };

      return await ref.read(remoteDbProvider).setDocToSubCollection(
          collection, postIt.parentId, subCollection, data);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> updatePostIt(PostIt postIt) async {
    try {
      final data = <String, dynamic>{
        'text': postIt.text,
        'author': postIt.author,
        'updatedAt': postIt.updatedAt,
      };

      await ref.read(remoteDbProvider).updateDocToSubCollection(
          collection, postIt.parentId, subCollection, postIt.id, data);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> deletePostIt(PostIt postIt) async {
    try {
      ref.read(remoteDbProvider).deleteDocToSubCollection(
          collection, postIt.parentId, subCollection, postIt.id);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}
