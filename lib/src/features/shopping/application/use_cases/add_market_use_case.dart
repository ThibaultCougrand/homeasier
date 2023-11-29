import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_providers.dart';
import 'package:homeasier/src/features/shopping/persistance/local/i_market_local_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'add_market_use_case.g.dart';

class AddMarketUseCase {
  AddMarketUseCase(this.ref);

  final Ref ref;

  Future<void> execute(String name) async {
    final repo = ref.read(marketLocalRepositoryProvider);
    final datas = ref.read(marketListProvider);

    if (datas.hasValue && datas.value != null) {
      final marketList = datas.value!;

      throw UnimplementedError();
    }
  }
}

@riverpod
AddMarketUseCase addMarketUseCase(AddMarketUseCaseRef ref) {
  return AddMarketUseCase(ref);
}
