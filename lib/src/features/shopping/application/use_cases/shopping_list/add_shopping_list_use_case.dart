import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/auth/persistence/i_auth_repository.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list.dart';
import 'package:homeasier/src/features/shopping/domain/shopping_list/shopping_list_list.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/shopping_list/i_shopping_list_remote_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'add_shopping_list_use_case.g.dart';

class AddShoppingListUseCase {
  AddShoppingListUseCase(this.ref);

  final Ref ref;

  Future<void> execute(String name) async {
    try {
      final repo = ref.read(shoppingListRemoteRepositoryProvider);
      final user = ref.read(authRepositoryProvider).getUser()!;
      final shoppingList = ref.read(shoppingListListProvider).value!;

      final position = _determinePositionOnList(shoppingList);

      //* Serialisation de la nouvelle liste
      // TODO : Ajouter les sharedWith et les templates
      ShoppingList newList = ShoppingList(
        name: name,
        position: position,
        lastUpdate: DateTime.now(),
        userID: user.uid,
        sharedWith: [],
      );

      //* Enregistre la liste en DB et récupère son ID
      final listID = await repo.setShoppingList(newList);

      //* Ajoute l'ID au post it serialisé
      newList = newList.copyWith(id: listID);

      //* Ajoute la liste au provider
      ref.read(shoppingListListProvider.notifier).addShoppingList(newList);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  double _determinePositionOnList(List<ShoppingList> list) {
    double biggestNumber = 0;
    for (var e in list) {
      if (e.position > biggestNumber) {
        biggestNumber = e.position;
      }
    }
    return biggestNumber + 1;
  }
}

@riverpod
AddShoppingListUseCase addShoppingListUseCase(AddShoppingListUseCaseRef ref) {
  return AddShoppingListUseCase(ref);
}
