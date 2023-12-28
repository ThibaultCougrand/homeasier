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
  /// Récupère les infos de utilisateur connecté
  ///
  /// Retour :
  /// - `AppUser?` : Utilisateur serialisé
  AppUser? getUser();

  /// Récupère l'état de connexion de l'utilisateur en continu
  ///
  /// Retour :
  /// - `Stream<AppUser?>` : Utilisateur serialisé en temps réel
  Stream<AppUser?> getAuthState();

  /// Récupère les infos de l'utilisateur en continu
  ///
  /// Retour :
  /// - `Stream<AppUser?>` : Utilisateur serialisé en temps réel
  Stream<AppUser?> getUserState();

  /// Login Firebase avec Email et Mot de passe
  ///
  /// Paramètres :
  /// - `email` : Email utilisteur
  /// - `password` : Mot de passe utilisteur
  ///
  ///
  /// Retour :
  /// - `Future<void>`
  Future<void> loginWithEmail(String email, String password);

  /// Register Firebase avec Email et Mot de passe
  ///
  /// Paramètres :
  /// - `email` : Email utilisteur
  /// - `password` : Mot de passe utilisteur
  /// - `displayName` : Pseudo utilisateur
  ///
  /// Retour :
  /// - `Future<void>`
  Future<void> registerWithEmail(
      String email, String password, String displayName);

  /// Login Google
  ///
  /// Retour :
  /// - `Future<bool>` : Détermine si c'est une connexion ou une inscription
  /// (true = inscription)
  Future<bool> loginWithGoogle();

  /// Mise à jour du pseudo Firebase
  ///
  /// Paramètres :
  /// - `username` : Nouveau pseudo
  ///
  /// Retour :
  /// - `Future<bool>` : Pour savoir si le pseudo à bien été modifié
  Future<bool> updateUsername(String username);

  /// Envoi de mail de reset de mot de passe
  ///
  /// Paramètres :
  /// - `email` : Email du compte à reset
  ///
  /// Retour :
  /// - `Future<void>`
  Future<void> resetPassword(String email);

  /// Signout Firebase
  ///
  /// Retour :
  /// - `Future<void>`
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
