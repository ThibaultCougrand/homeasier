// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$userHash() => r'eba436b847f95cee80a98f46488e01cc0959cef6';

/// Provider pour le stream des infos user
///
/// Copied from [user].
@ProviderFor(user)
final userProvider = StreamProvider<AppUser?>.internal(
  user,
  name: r'userProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$userHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef UserRef = StreamProviderRef<AppUser?>;
String _$isFirstGoogleLoginHash() =>
    r'42f06ef6c542f6c3733e25f88fcb47984e4cf37d';

/// Permet de définir si c'est la première connexion Google de l'utilisateur ou
/// non
///
/// Copied from [IsFirstGoogleLogin].
@ProviderFor(IsFirstGoogleLogin)
final isFirstGoogleLoginProvider =
    NotifierProvider<IsFirstGoogleLogin, bool>.internal(
  IsFirstGoogleLogin.new,
  name: r'isFirstGoogleLoginProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$isFirstGoogleLoginHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$IsFirstGoogleLogin = Notifier<bool>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
