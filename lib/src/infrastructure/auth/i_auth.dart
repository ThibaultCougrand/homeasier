import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:homeasier/src/features/auth/domain/app_user.dart';
import 'package:homeasier/src/infrastructure/auth/firebase_auth/my_firebase_auth.dart';
import 'package:homeasier/src/infrastructure/auth/firebase_auth/my_google_auth_provider.dart';
import 'package:homeasier/src/infrastructure/auth/google_sign_in/my_google_sign_in.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_auth.g.dart';

/// Abstraction du service d'authentification
abstract class IAuth {
  AppUser? getUser();
  Stream<AppUser?> getAuthState();
  Stream<AppUser?> getUserState();
  Future<void> loginWithEmail(String email, String password);
  Future<void> registerWithEmail(
      String email, String password, String displayName);
  Future<bool> loginWithGoogle();
  Future<bool> updateUsername(String username);
  Future<void> resetPassword(String email);
  Future<void> signout();
}

@Riverpod(keepAlive: true)
IAuth auth(AuthRef ref) {
  return MyFirebaseAuth(
    FirebaseAuth.instance,
    MyGoogleSignIn(GoogleSignIn()),
    MyGoogleAuthProvider(),
  );
}
