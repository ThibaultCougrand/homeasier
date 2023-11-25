import 'package:flutter/material.dart';
import 'package:homeasier/src/features/auth/application/use_cases/google_login_use_case.dart';
import 'package:homeasier/src/features/auth/persistence/i_auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'register_controller.g.dart';

@riverpod
class RegisterController extends _$RegisterController {
  @override
  FutureOr<void> build() {}

  Future<void> register({
    required String email,
    required String password,
    required String username,
  }) async {
    final repo = ref.read(authRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => repo.register(email, password, username),
    );
  }

  Future<bool> googleUpdateUsername({
    required String username,
    required BuildContext context,
  }) async {
    bool result = false;
    final service = ref.read(googleLoginUseCaseProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async => result = await service.googleUpdateUsername(username),
    );
    return result;
  }
}
