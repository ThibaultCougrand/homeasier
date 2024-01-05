// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_it_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$postItListHash() => r'd15ce1d18d00562b781ee50e635a4ba9655da017';

/// Provider notifier qui stoque la liste des post it de la page home
///
/// Copied from [PostItList].
@ProviderFor(PostItList)
final postItListProvider =
    AsyncNotifierProvider<PostItList, List<PostIt>>.internal(
  PostItList.new,
  name: r'postItListProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$postItListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PostItList = AsyncNotifier<List<PostIt>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
