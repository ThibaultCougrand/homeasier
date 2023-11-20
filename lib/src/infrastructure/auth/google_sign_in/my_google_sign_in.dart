import 'package:google_sign_in/google_sign_in.dart';
import 'package:homeasier/src/exceptions/auth_exception.dart';
import 'package:homeasier/src/infrastructure/auth/google_sign_in/google_credential.dart';
import 'package:homeasier/src/infrastructure/auth/i_google_auth.dart';

class MyGoogleSignIn implements IGoogleAuth {
  @override
  Future<GoogleCredential> signInWithGoogle() async {
    try {
      /// Déclenche l'authentification google
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      /// Récupère les résultat de la requête google
      final GoogleSignInAuthentication? googleAuth =
          await googleUser?.authentication;

      /// Gestion de réponse null
      if (googleAuth == null) {
        // TODO : C'est le cas où l'user a quitter la page sans se log
        throw AuthException.unknownError();
      }

      /// Gestion de réponse avec au moins un token null
      if (googleAuth.accessToken == null || googleAuth.idToken == null) {
        // TODO : Créer une exception
        throw AuthException.unknownError();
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
