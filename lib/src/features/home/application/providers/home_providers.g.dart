// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$homeGridOrderHash() => r'7ccc36ae3d2f4ed3dd75ba39f3a419de380c7bbd';

/// See also [HomeGridOrder].
@ProviderFor(HomeGridOrder)
final homeGridOrderProvider =
    AsyncNotifierProvider<HomeGridOrder, List<int>>.internal(
  HomeGridOrder.new,
  name: r'homeGridOrderProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$homeGridOrderHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$HomeGridOrder = AsyncNotifier<List<int>>;
String _$postItListHash() => r'0f6547ebc6bcebf06fb34214018c5c7a040c4d04';

/// See also [PostItList].
@ProviderFor(PostItList)
final postItListProvider =
    AutoDisposeAsyncNotifierProvider<PostItList, List<PostIt>>.internal(
  PostItList.new,
  name: r'postItListProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$postItListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PostItList = AutoDisposeAsyncNotifier<List<PostIt>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
