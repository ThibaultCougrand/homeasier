import 'package:homeasier/src/features/auth/persistence/i_auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'password_controller.g.dart';

@riverpod
class PasswordController extends _$PasswordController {
  @override
  FutureOr<void> build() {}

  Future<void> resetPassword({
    required String email,
  }) async {
    final repo = ref.read(authRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => repo.resetPassword(email));
  }
}
