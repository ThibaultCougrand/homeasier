import 'package:homeasier/src/features/auth/domain/app_user.dart';
import 'package:homeasier/src/infrastructure/remote_auth/firebase_auth/my_firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_remote_auth.g.dart';

abstract class IRemoteAuth {
  Stream<AppUser?> getAuthState();
  void loginWithEmail(String email, String password);
  // TODO : implement with other data
  void registerWithEmail(String email, String password);
  void signout();
}

@Riverpod(keepAlive: true)
IRemoteAuth remoteAuth(RemoteAuthRef ref) {
  return MyFirebaseAuth();
}
