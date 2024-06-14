// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$shoppingListOpenedIdHash() =>
    r'04e55f5af0d2f2d3aa0bcf0cc72e2be6a69922a2';

/// See also [ShoppingListOpenedId].
@ProviderFor(ShoppingListOpenedId)
final shoppingListOpenedIdProvider =
    NotifierProvider<ShoppingListOpenedId, String>.internal(
  ShoppingListOpenedId.new,
  name: r'shoppingListOpenedIdProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$shoppingListOpenedIdHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ShoppingListOpenedId = Notifier<String>;
String _$tempProductPhotoHash() => r'1ee49e3dda5f893a0a85170fda03bcef2defb2d8';

/// See also [TempProductPhoto].
@ProviderFor(TempProductPhoto)
final tempProductPhotoProvider =
    AutoDisposeNotifierProvider<TempProductPhoto, ImagePicked?>.internal(
  TempProductPhoto.new,
  name: r'tempProductPhotoProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$tempProductPhotoHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$TempProductPhoto = AutoDisposeNotifier<ImagePicked?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
