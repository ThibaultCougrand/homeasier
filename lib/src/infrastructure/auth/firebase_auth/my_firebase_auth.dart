import 'package:firebase_auth/firebase_auth.dart';
import 'package:homeasier/src/exceptions/auth_exception.dart';
import 'package:homeasier/src/features/auth/domain/app_user.dart';
import 'package:homeasier/src/infrastructure/auth/firebase_auth/my_firebase_auth_exception.dart';
import 'package:homeasier/src/infrastructure/auth/google_sign_in/my_google_sign_in.dart';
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
        username: user.displayName ?? '',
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
          username: user.displayName ?? '',
          photoURL: user.photoURL,
        );
      }
      return null;
    });
  }

  @override
  Stream<AppUser?> getUserState() {
    return FirebaseAuth.instance.userChanges().map((user) {
      if (user != null) {
        // TODO : à retravailler plus tard
        return AppUser(
          uid: user.uid,
          hashID: null,
          email: user.email ?? '',
          username: user.displayName ?? '',
          photoURL: user.photoURL,
        );
      }
      return null;
    });
  }

  @override
  Future<void> loginWithEmail(String email, String password) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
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
  Future<void> registerWithEmail(
      String email, String password, String displayName) async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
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
  Future<bool> loginWithGoogle() async {
    try {
      /// Récupère le résultat de l'auth Google
      final googleCredential = await MyGoogleSignIn().signInWithGoogle();

      /// Génère les bons credential pour Firebase
      final credential = GoogleAuthProvider.credential(
        accessToken: googleCredential.accessToken,
        idToken: googleCredential.idToken,
      );

      /// Connexion de l'utilisateur à Firebase
      final userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);

      if (userCredential.additionalUserInfo != null &&
          userCredential.additionalUserInfo!.isNewUser) {
        return true;
      }
      return false;
    } on FirebaseAuthException catch (e) {
      throw e.toAuthError();
    } catch (e) {
      throw AuthException.unknownError();
    }
  }

  @override
  Future<bool> updateUsername(String username) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        user.updateDisplayName(username);
        return true;
      }
      return false;
    } catch (e) {
      throw AuthException.unknownError();
    }
  }

  @override
  Future<void> resetPassword(String email) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw e.toAuthError();
    } catch (e) {
      throw AuthException.unknownError();
    }
  }

  @override
  Future<void> signout() async {
    try {
      await FirebaseAuth.instance.signOut();
    } catch (e) {
      throw AuthException.unknownError();
    }
  }
}
