import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_user.freezed.dart';

@freezed
class AppUser with _$AppUser {

  factory AppUser({
    required String uid,
    //required String? hashID,
    required String email,
    required String username,
    //required String? photoURL,
  }) = _AppUser;
}