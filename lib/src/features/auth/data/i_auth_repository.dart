import 'package:homeasier/src/features/auth/domain/app_user.dart';

abstract class IAuthRepository {
  AppUser? getUser();
  Stream<AppUser?> getAuthState();
  Future<void> login(String email, String password);
  Future<void> register(String email, String password, String displayName);
  Future<void> googleLogin();
  Future<void> googleUpdateUsername(String username);
  void signout();
}
