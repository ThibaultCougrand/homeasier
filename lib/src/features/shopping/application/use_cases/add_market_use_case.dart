import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'add_market_use_case.g.dart';

class AddMarketUseCase {
  AddMarketUseCase(this.ref);

  final Ref ref;

  Future<void> execute(String name) async {
      throw UnimplementedError();
  }
}

@riverpod
AddMarketUseCase addMarketUseCase(AddMarketUseCaseRef ref) {
  return AddMarketUseCase(ref);
}
