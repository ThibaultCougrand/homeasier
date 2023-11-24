import 'package:homeasier/src/features/auth/domain/app_user.dart';
import 'package:homeasier/src/features/auth/persistence/auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_auth_repository.g.dart';

abstract class IAuthRepository {
  AppUser? getUser();
  Stream<AppUser?> getAuthState();
  Stream<AppUser?> getUserState();
  Future<void> login(String email, String password);
  Future<void> register(String email, String password, String displayName);
  Future<bool> googleLogin();
  Future<bool> googleUpdateUsername(String username);
  Future<void> resetPassword(String email);
  Future<void> signout();
}

@Riverpod(keepAlive: true)
IAuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepository(ref);
}
