import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/home/persistence/local/i_home_grid_order_local_repository.dart';
import 'package:homeasier/src/infrastructure/local_db/i_local_db.dart';

class HomeGridOrderLocalRepository implements IHomeGridOrderLocalRepository {
  HomeGridOrderLocalRepository(this._ref);

  final Ref _ref;
  static const String _homeGridOrderKey = 'homeGridOrder';

  @override
  Future<List<int>> getHomeGridOrder() async {
    try {
      final result = <int>[];
      //* Récupère la liste des ID
      final json = await _ref.read(localDbProvider).getData(_homeGridOrderKey);

      //* Si inéxistant ordre par défaut
      if (json == null || json.isEmpty) {
        return [1, 2, 3, 4, 5, 6, 7, 8];
      }

      //* Sérialise le resultat
      for (var value in json) {
        if (value is int) {
          result.add(value);
        }
      }
      return result;
    } catch (e) {
      //* En cas d'erreur on renvoi l'ordre par défaut
      return [1, 2, 3, 4, 5, 6, 7, 8];
    }
  }

  @override
  Future<void> setHomeGridOrder(List<int> order) async {
    try {
      //* Remplace la liste des ID
      await _ref.read(localDbProvider).setData(_homeGridOrderKey, order);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}
