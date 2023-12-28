import 'package:homeasier/src/features/home/domain/post_it.dart';
import 'package:homeasier/src/features/home/persistence/remote/home_post_it_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_home_post_it_remote_repository.g.dart';

abstract class IHomePostItRemoteRepository {
  /// Récupère l'identifiant de mon document de post it parent
  ///
  /// Retour :
  /// - `Future<String>` : ID du document
  Future<String> getMyParentDocId();

  /// Récupère la liste de tous mes post it et des post it partagés avec moi
  ///
  /// Retour :
  /// - `Future<List<PostIt>>` : Liste des post it
  Future<List<PostIt>> fetchPostIt();

  /// Ajoute un nouveau post it à ma liste
  ///
  /// Paramètres :
  /// - `postIt` : Le nouveau post it à ajouter
  ///
  /// Retour :
  /// - `Future<String>` : Identifiant du nouveau post it
  Future<String> setPostIt(PostIt postIt);

  /// Modifie un post it dans ma liste ou l'une de celle qu'on m'a partagé
  ///
  /// Paramètres :
  /// - `postIt` : Les nouvelles valeurs du post it à modifier
  ///
  /// Retour :
  /// - `Future<void>`
  Future<void> updatePostIt(PostIt postIt);

  /// Supprime un post it dans ma liste ou l'une de celle qu'on ma partagé
  ///
  /// Paramètres :
  /// - `postIt` : Post it à supprimer
  ///
  /// Retour :
  /// - `Future<void>`
  Future<void> deletePostIt(PostIt postIt);
}

@Riverpod(keepAlive: true)
IHomePostItRemoteRepository homePostItRemoteRepository(
    HomePostItRemoteRepositoryRef ref) {
  return HomePostItRemoteRepository(ref);
}
