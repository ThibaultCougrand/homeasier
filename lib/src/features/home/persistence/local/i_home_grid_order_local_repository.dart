import 'package:homeasier/src/features/home/persistence/local/home_grid_order_local_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_home_grid_order_local_repository.g.dart';

abstract class IHomeGridOrderLocalRepository {
  /// Récupère la liste de positions des boutons de la home page
  ///
  /// Retour :
  /// - `Future<List<int>>` : Liste des positions des boutons par ID
  Future<List<int>> getHomeGridOrder(); 

  /// Met à jour la liste de positions des boutons de la home page
  ///
  /// Paramètres :
  /// - `order` : Nouvel ordre de la grille
  ///
  /// Retour :
  /// - `Future<void>`
  Future<void> setHomeGridOrder(List<int> order);
}

@Riverpod(keepAlive: true)
IHomeGridOrderLocalRepository homeGridOrderLocalRepository(HomeGridOrderLocalRepositoryRef ref) {
  return HomeGridOrderLocalRepository(ref);
}
