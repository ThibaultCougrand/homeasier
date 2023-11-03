import 'package:firebase_auth/firebase_auth.dart';
import 'package:homeasier/src/infrastructure/remote_db/i_remote_auth.dart';

class AuthFirebase implements IRemoteAuth {

  @override
  Stream<User?> getAuthState() {
    return FirebaseAuth.instance.authStateChanges();
  }
}
