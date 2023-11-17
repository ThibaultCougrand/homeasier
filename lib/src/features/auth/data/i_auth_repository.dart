import 'package:homeasier/src/features/auth/domain/app_user.dart';

abstract class IAuthRepository {
  AppUser? getUser();
  Stream<AppUser?> getAuthState();
  Future login(String email, String password);
  // TODO : implement
  Future googleLogin();
  Future register(String email, String password, String displayName);
  void signout();
}
