import 'package:homeasier/src/features/auth/domain/app_user.dart';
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
  // * Override this in the main method
  throw UnimplementedError();
}
