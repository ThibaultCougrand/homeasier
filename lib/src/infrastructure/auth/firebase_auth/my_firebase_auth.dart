import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/auth_exception.dart';
import 'package:homeasier/src/features/auth/domain/app_user.dart';
import 'package:homeasier/src/infrastructure/auth/firebase_auth/my_firebase_auth_exception.dart';
import 'package:homeasier/src/infrastructure/auth/google_sign_in/my_google_sign_in.dart';
import 'package:homeasier/src/infrastructure/auth/i_auth.dart';

/// Implémentation de Firebase Auth
class MyFirebaseAuth implements IAuth {
  /// Récupère les infos de utilisateur connecté
  @override
  AppUser? getUser() {
    try {
      ///* Récupère l'user Firebase
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        return null;
      }

      ///* Factorise pour l'application
      return AppUser(
        uid: user.uid,
        email: user.email ?? '',
        username: user.displayName ?? '',
      );
    } on FirebaseAuthException catch (e) {
      throw e.toAuthException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  /// Récupère l'état de connexion de l'utilisateur en continu
  @override
  Stream<AppUser?> getAuthState() {
    StreamController<AppUser?> controller = StreamController();

    ///* Factorise l'user du stream
    FirebaseAuth.instance.authStateChanges().listen((user) {
      if (user != null) {
        controller.add(AppUser(
          uid: user.uid,
          email: user.email ?? '',
          username: user.displayName ?? '',
        ));
      } else {
        controller.add(null);
      }
    });

    return controller.stream;
  }

  /// Récupère les infos de l'utilisateur en continu
  @override
  Stream<AppUser?> getUserState() {
    StreamController<AppUser?> controller = StreamController();

    ///* Factorise l'user du stream
    FirebaseAuth.instance.userChanges().listen((user) {
      if (user != null) {
        controller.add(AppUser(
          uid: user.uid,
          email: user.email ?? '',
          username: user.displayName ?? '',
        ));
      } else {
        controller.add(null);
      }
    });

    return controller.stream;
  }

  /// Login Firebase avec Email et Mot de passe
  @override
  Future<void> loginWithEmail(String email, String password) async {
    try {
      ///* Login Firebase
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      // INVALID_LOGIN_CREDENTIALS
      // An internal error has occurred. [ INVALID_LOGIN_CREDENTIALS ]
      throw e.toAuthException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  /// Register Firebase avec Email et Mot de passe
  @override
  Future<void> registerWithEmail(
      String email, String password, String displayName) async {
    try {
      ///* Register Firebase
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw e.toAuthException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  /// Login Google
  @override
  Future<bool> loginWithGoogle() async {
    try {
      ///* Récupère le résultat de l'auth Google
      final googleCredential = await MyGoogleSignIn().signInWithGoogle();

      ///* Génère les bons credential pour Firebase
      final credential = GoogleAuthProvider.credential(
        accessToken: googleCredential.accessToken,
        idToken: googleCredential.idToken,
      );

      ///* Connexion de l'utilisateur à Firebase
      final userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);

      ///* Première auth avec Google (inscription)
      if (userCredential.additionalUserInfo != null &&
          userCredential.additionalUserInfo!.isNewUser) {
        return true;
      }
      return false;
    } on FirebaseAuthException catch (e) {
      throw e.toAuthException();
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  /// Mise à jour du pseudo Firebase
  @override
  Future<bool> updateUsername(String username) async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      ///* Mise à jour du pseudo user
      if (user != null) {
        await user.updateDisplayName(username);
        return true;
      }
      return false;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  /// Envoi de mail de reset de mot de passe
  @override
  Future<void> resetPassword(String email) async {
    try {
      ///* Envoi d'email mdp oublié
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw e.toAuthException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  /// Signout Firebase
  @override
  Future<void> signout() async {
    try {
      ///* Signout
      await FirebaseAuth.instance.signOut();
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}
