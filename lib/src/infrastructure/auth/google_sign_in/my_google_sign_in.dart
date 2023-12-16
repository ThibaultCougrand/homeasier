import 'package:google_sign_in/google_sign_in.dart';
import 'package:homeasier/src/exceptions/auth_exception.dart';
import 'package:homeasier/src/infrastructure/auth/google_sign_in/google_credential.dart';
import 'package:homeasier/src/infrastructure/auth/i_google_auth.dart';

/// Implémentation de Google Signin
class MyGoogleSignIn implements IGoogleAuth {
  MyGoogleSignIn(this._googleSignIn);

  final GoogleSignIn _googleSignIn;

  /// Méthode de login Google
  @override
  Future<GoogleCredential> signInWithGoogle() async {
    try {
      ///* Déclenche l'authentification google
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      ///* Récupère les résultat de la requête google
      final GoogleSignInAuthentication? googleAuth =
          await googleUser?.authentication;

      ///* Gestion de réponse null
      if (googleAuth == null) {
        throw AuthException.googleExit();
      }

      ///* Gestion de réponse avec au moins un token null
      if (googleAuth.accessToken == null || googleAuth.idToken == null) {
        throw AuthException.googleError();
      }

      return GoogleCredential(
        accessToken: googleAuth.accessToken!,
        idToken: googleAuth.idToken!,
      );
    } catch (e) {
      rethrow;
    }
  }
}
