import 'package:homeasier/src/features/auth/domain/app_user.dart';
import 'package:homeasier/src/features/auth/persistence/i_auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_providers.g.dart';

@Riverpod(keepAlive: true)
Stream<AppUser?> user(UserRef ref) {
  final repo = ref.watch(authRepositoryProvider);
  return repo.getUserState();
}

@Riverpod(keepAlive: true)
class IsFirstGoogleLogin extends _$IsFirstGoogleLogin {
  @override
  bool build() {
    return false;
  }

  void change(bool flag) {
    state = flag;
  }
}