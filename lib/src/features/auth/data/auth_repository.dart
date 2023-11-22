import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/auth_exception.dart';
import 'package:homeasier/src/features/auth/data/i_auth_repository.dart';
import 'package:homeasier/src/features/auth/domain/app_user.dart';
import 'package:homeasier/src/infrastructure/auth/i_auth.dart';

class AuthRepository implements IAuthRepository {
  AuthRepository(this.ref);

  final Ref ref;

  @override
  AppUser? getUser() {
    return ref.watch(authProvider).getUser();
  }

  @override
  Stream<AppUser?> getAuthState() {
    return ref.watch(authProvider).getAuthState();
  }

  @override
  Stream<AppUser?> getUserState() {
    return ref.watch(authProvider).getUserState();
  }

  @override
  Future<void> login(String email, String password) async {
    try {
      ref.read(authProvider).loginWithEmail(email, password);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException.unknownError();
    }
  }

  @override
  Future<void> register(
      String email, String password, String displayName) async {
    try {
      ref.read(authProvider).registerWithEmail(email, password, displayName);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException.unknownError();
    }
  }

  @override
  Future<bool> googleLogin() async {
    try {
      return await ref.read(authProvider).loginWithGoogle();
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException.unknownError();
    }
  }

  @override
  Future<bool> googleUpdateUsername(String username) async {
    try {
      return ref.read(authProvider).updateUsername(username);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException.unknownError();
    }
  }

  @override
  Future<void> resetPassword(String email) async {
    try {
      await ref.read(authProvider).resetPassword(email);
    } catch (e) {
      throw AuthException.unknownError();
    }
  }

  @override
  Future<void> signout() async {
    try {
      ref.read(authProvider).signout();
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException.unknownError();
    }
  }
}
