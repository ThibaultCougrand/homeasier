import 'package:homeasier/src/features/auth/application/use_cases/google_login_use_case.dart';
import 'package:homeasier/src/features/auth/persistence/i_auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_controller.g.dart';

@riverpod
class LoginController extends _$LoginController {
  @override
  FutureOr<void> build() {}

  Future<void> login({
    required String email,
    required String password,
  }) async {
    final repo = ref.read(authRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => repo.login(email, password));
  }

  Future<void> googleLogin() async {
    final service = ref.read(googleLoginUseCaseProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => service.googleLogin());
  }
}
