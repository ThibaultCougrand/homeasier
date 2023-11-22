import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/features/auth/application/providers/auth_providers.dart';
import 'package:homeasier/src/features/auth/data/i_auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'google_login_service.g.dart';

class GoogleLoginService {
  GoogleLoginService(this.ref);

  final Ref ref;

  Future<void> googleLogin() async {
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.googleLogin();
    if (result) {
      ref.read(isFirstGoogleLoginProvider.notifier).change(true);
    }
  }

  Future<bool> googleUpdateUsername(String username) async {
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.googleUpdateUsername(username);
    if (result) {
      ref.read(isFirstGoogleLoginProvider.notifier).change(false);
    }
    return result;
  }
}

@riverpod
GoogleLoginService googleLoginService(GoogleLoginServiceRef ref) {
  return GoogleLoginService(ref);
}
