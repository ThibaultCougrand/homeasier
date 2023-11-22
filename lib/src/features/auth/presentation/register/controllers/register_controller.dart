import 'package:flutter/material.dart';
import 'package:homeasier/src/features/auth/application/services/google_login_service.dart';
import 'package:homeasier/src/features/auth/data/i_auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'register_controller.g.dart';

@riverpod
class RegisterController extends _$RegisterController {
  @override
  FutureOr<bool> build() {
    return false;
  }

  Future<void> register({
    required String email,
    required String password,
    required String username,
  }) async {
    final repo = ref.read(authRepositoryProvider);
    state = const AsyncValue.loading();
    final result = await AsyncValue.guard(
      () => repo.register(email, password, username),
    );
    if (result.hasError) {
      state = AsyncError(result.error!, StackTrace.current);
    } else {
      state = const AsyncData(false);
    }
  }

  Future<void> googleUpdateUsername(
      {required String username, required BuildContext context}) async {
    final service = ref.read(googleLoginServiceProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => service.googleUpdateUsername(username),
    );
  }
}
