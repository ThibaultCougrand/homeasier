import 'package:homeasier/src/features/auth/domain/app_user.dart';
import 'package:homeasier/src/infrastructure/auth/firebase_auth/my_firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_auth.g.dart';

abstract class IAuth {
  AppUser? getUser();
  Stream<AppUser?> getAuthState();
  Future<void> loginWithEmail(String email, String password);
  Future<void> registerWithEmail(String email, String password, String displayName);
  Future<void> loginWithGoogle();

  Future<void> signout();
}

@Riverpod(keepAlive: true)
IAuth auth(AuthRef ref) {
  return MyFirebaseAuth();
}
