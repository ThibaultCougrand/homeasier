import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/auth/domain/app_user.dart';
import 'package:homeasier/src/features/auth/persistence/i_auth_repository.dart';
import 'package:homeasier/src/infrastructure/auth/i_auth.dart';

class AuthRepository implements IAuthRepository {
  AuthRepository(this.ref);

  final Ref ref;

  @override
  AppUser? getUser() {
    try {
      return ref.watch(authProvider).getUser();
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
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
      await ref.read(authProvider).loginWithEmail(email, password);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> register(
      String email, String password, String displayName) async {
    try {
      await ref.read(authProvider).registerWithEmail(email, password, displayName);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<bool> googleLogin() async {
    try {
      return await ref.read(authProvider).loginWithGoogle();
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<bool> googleUpdateUsername(String username) async {
    try {
      return await ref.read(authProvider).updateUsername(username);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> resetPassword(String email) async {
    try {
      await ref.read(authProvider).resetPassword(email);
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> signout() async {
    try {
      await ref.read(authProvider).signout();
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}
