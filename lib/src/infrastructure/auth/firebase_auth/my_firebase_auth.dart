import 'package:firebase_auth/firebase_auth.dart';
import 'package:homeasier/src/exceptions/auth_exception.dart';
import 'package:homeasier/src/features/auth/domain/app_user.dart';
import 'package:homeasier/src/infrastructure/auth/firebase_auth/my_firebase_auth_exception.dart';
import 'package:homeasier/src/infrastructure/auth/i_auth.dart';

class MyFirebaseAuth implements IAuth {
  @override
  AppUser? getUser() {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      return AppUser(
        uid: user.uid,
        hashID: null,
        email: user.email ?? '',
        displayName: user.displayName ?? '',
        photoURL: user.photoURL,
      );
    }
    return null;
  }

  @override
  Stream<AppUser?> getAuthState() {
    return FirebaseAuth.instance.authStateChanges().map((user) {
      if (user != null) {
        // TODO : à retravailler plus tard
        return AppUser(
          uid: user.uid,
          hashID: null,
          email: user.email ?? '',
          displayName: user.displayName ?? '',
          photoURL: user.photoURL,
        );
      }
      return null;
    });
  }

  @override
  void loginWithEmail(String email, String password) {
    try {
      FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw e.toAuthError();
    } catch (e) {
      throw AuthException.unknownError();
    }
  }

  @override
  void registerWithEmail(String email, String password, String displayName) {
    try {
      FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw e.toAuthError();
    } catch (e) {
      throw AuthException.unknownError();
    }
  }

  @override
  void signout() {
    try {
      FirebaseAuth.instance.signOut();
    } catch (e) {
      throw AuthException.unknownError();
    }
  }
}
