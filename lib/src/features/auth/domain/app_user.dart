import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_user.freezed.dart';

@freezed
class AppUser with _$AppUser {

  factory AppUser({
    required String uid,
    // TODO : temporairement null
    required String? hashID,
    required String email,
    required String displayName,
    required String? photoURL,
  }) = _AppUser;
}