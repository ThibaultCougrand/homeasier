import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/auth/application/providers/auth_providers.dart';
import 'package:homeasier/src/features/auth/persistence/i_auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'google_login_use_case.g.dart';

class GoogleLoginUseCase {
  GoogleLoginUseCase(this.ref);

  final Ref ref;

  Future<void> googleLogin() async {
    try {
      final repo = ref.read(authRepositoryProvider);

      final result = await repo.googleLogin();

      ///* Met un flag si c'est une première connexion Google
      if (result) {
        ref.read(isFirstGoogleLoginProvider.notifier).change(true);
      }
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  Future<bool> googleUpdateUsername(String username) async {
    try {
      final repo = ref.read(authRepositoryProvider);

      final result = await repo.googleUpdateUsername(username);

      ///* Enlève le flag une fois le pseudo modifié
      if (result) {
        ref.read(isFirstGoogleLoginProvider.notifier).change(false);
      }
      return result;
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}

@riverpod
GoogleLoginUseCase googleLoginUseCase(GoogleLoginUseCaseRef ref) {
  return GoogleLoginUseCase(ref);
}
