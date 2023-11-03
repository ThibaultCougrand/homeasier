import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_remote_auth.g.dart';

abstract class IRemoteAuth {
  Stream<Object?> getAuthState();
  
}

@Riverpod(keepAlive: true)
IRemoteAuth remoteAuth(RemoteAuthRef ref) {
  // * Override this in the main method
  throw UnimplementedError();
}
