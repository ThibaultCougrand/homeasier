// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$shoppingListUIHash() => r'37b0377e18c845fe1fb3304c0421dadc9ca0503c';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [shoppingListUI].
@ProviderFor(shoppingListUI)
const shoppingListUIProvider = ShoppingListUIFamily();

/// See also [shoppingListUI].
class ShoppingListUIFamily extends Family<AsyncValue<ProductAndCategory>> {
  /// See also [shoppingListUI].
  const ShoppingListUIFamily();

  /// See also [shoppingListUI].
  ShoppingListUIProvider call(
    String listId,
  ) {
    return ShoppingListUIProvider(
      listId,
    );
  }

  @override
  ShoppingListUIProvider getProviderOverride(
    covariant ShoppingListUIProvider provider,
  ) {
    return call(
      provider.listId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'shoppingListUIProvider';
}

/// See also [shoppingListUI].
class ShoppingListUIProvider extends FutureProvider<ProductAndCategory> {
  /// See also [shoppingListUI].
  ShoppingListUIProvider(
    String listId,
  ) : this._internal(
          (ref) => shoppingListUI(
            ref as ShoppingListUIRef,
            listId,
          ),
          from: shoppingListUIProvider,
          name: r'shoppingListUIProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$shoppingListUIHash,
          dependencies: ShoppingListUIFamily._dependencies,
          allTransitiveDependencies:
              ShoppingListUIFamily._allTransitiveDependencies,
          listId: listId,
        );

  ShoppingListUIProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.listId,
  }) : super.internal();

  final String listId;

  @override
  Override overrideWith(
    FutureOr<ProductAndCategory> Function(ShoppingListUIRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ShoppingListUIProvider._internal(
        (ref) => create(ref as ShoppingListUIRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        listId: listId,
      ),
    );
  }

  @override
  FutureProviderElement<ProductAndCategory> createElement() {
    return _ShoppingListUIProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ShoppingListUIProvider && other.listId == listId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, listId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin ShoppingListUIRef on FutureProviderRef<ProductAndCategory> {
  /// The parameter `listId` of this provider.
  String get listId;
}

class _ShoppingListUIProviderElement
    extends FutureProviderElement<ProductAndCategory> with ShoppingListUIRef {
  _ShoppingListUIProviderElement(super.provider);

  @override
  String get listId => (origin as ShoppingListUIProvider).listId;
}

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
