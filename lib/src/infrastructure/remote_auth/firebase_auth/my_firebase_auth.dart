import 'package:firebase_auth/firebase_auth.dart';
import 'package:homeasier/src/features/auth/domain/app_user.dart';
import 'package:homeasier/src/infrastructure/remote_auth/i_remote_auth.dart';

class MyFirebaseAuth implements IRemoteAuth {
  @override
  Stream<AppUser?> getAuthState() {
    return FirebaseAuth.instance.authStateChanges().map((user) {
      if (user != null) {
        // TODO : à retravailler plus tard
        return AppUser(
          uid: user.uid,
          homId: null,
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
    //FirebaseAuth.instance.signInWithCredential();
  }

  @override
  void registerWithEmail(String email, String password) {
    FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
  }
  
  @override
  void signout() {
    // TODO: implement signout
  }
}
