import 'package:homeasier/src/features/home/domain/post_it.dart';
import 'package:homeasier/src/features/home/persistence/remote/i_home_post_it_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'post_it_list_provider.g.dart';

/// Provider notifier qui stoque la liste des post it de la page home
@Riverpod(keepAlive: true)
class PostItList extends _$PostItList {
  @override
  FutureOr<List<PostIt>> build() {
    return init();
  }

  /// Ordone la liste des post it par dâte de modification
  List<PostIt> _sortList(List<PostIt> list) {
    list.sort((a, b) => b.lastUpdate.compareTo(a.lastUpdate));
    return list;
  }

  /// Initialisation du provider
  Future<List<PostIt>> init() async {
    final repo = ref.read(homePostItRemoteRepositoryProvider);
    final list = await repo.fetchPostIt();
    _sortList(list);
    return list;
  }

  /// Ajout d'un post it à la liste
  void addPostIt(PostIt newPostIt) {
    if (state.hasValue) {
      final stateCopy = state.value!;
      stateCopy.add(newPostIt);
      state = AsyncValue.data(stateCopy);
      _sortList(state.value!);
    }
  }

  /// Modification d'un post it
  void updatePostIt(PostIt newPostIt) {
    if (state.hasValue) {
      final stateCopy = state.value!;
      stateCopy[stateCopy.indexWhere((e) => e.id == newPostIt.id)] = newPostIt;
      state = AsyncValue.data(stateCopy);
      _sortList(state.value!);
    }
  }

  /// Suppression d'un post it de la liste
  void deletePostIt(String id) {
    if (state.hasValue) {
      final stateCopy = state.value!;
      stateCopy.removeAt(stateCopy.indexWhere((e) => e.id == id));
      state = AsyncValue.data(stateCopy);
    }
  }
}