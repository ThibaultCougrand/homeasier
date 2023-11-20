import 'package:homeasier/src/features/auth/domain/app_user.dart';
import 'package:homeasier/src/infrastructure/auth/firebase_auth/my_firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_auth.g.dart';

abstract class IAuth {
  AppUser? getUser();
  Stream<AppUser?> getAuthState();
  void loginWithEmail(String email, String password);
  void registerWithEmail(String email, String password, String displayName);
  void loginWithGoogle();
  void signout();
}

@Riverpod(keepAlive: true)
IAuth auth(AuthRef ref) {
  return MyFirebaseAuth();
}
