// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_list_ui_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$shoppingListUIHash() => r'64db5085ac0aff5129dfa2c5a9942e125ac78d77';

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

String _$categoriesLengthHash() => r'7a87336d8553767f3933ab95ff00b70fb9beae75';

/// See also [categoriesLength].
@ProviderFor(categoriesLength)
const categoriesLengthProvider = CategoriesLengthFamily();

/// See also [categoriesLength].
class CategoriesLengthFamily extends Family<AsyncValue<int>> {
  /// See also [categoriesLength].
  const CategoriesLengthFamily();

  /// See also [categoriesLength].
  CategoriesLengthProvider call(
    String listId,
  ) {
    return CategoriesLengthProvider(
      listId,
    );
  }

  @override
  CategoriesLengthProvider getProviderOverride(
    covariant CategoriesLengthProvider provider,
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
  String? get name => r'categoriesLengthProvider';
}

/// See also [categoriesLength].
class CategoriesLengthProvider extends AutoDisposeFutureProvider<int> {
  /// See also [categoriesLength].
  CategoriesLengthProvider(
    String listId,
  ) : this._internal(
          (ref) => categoriesLength(
            ref as CategoriesLengthRef,
            listId,
          ),
          from: categoriesLengthProvider,
          name: r'categoriesLengthProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$categoriesLengthHash,
          dependencies: CategoriesLengthFamily._dependencies,
          allTransitiveDependencies:
              CategoriesLengthFamily._allTransitiveDependencies,
          listId: listId,
        );

  CategoriesLengthProvider._internal(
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
    FutureOr<int> Function(CategoriesLengthRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CategoriesLengthProvider._internal(
        (ref) => create(ref as CategoriesLengthRef),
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
  AutoDisposeFutureProviderElement<int> createElement() {
    return _CategoriesLengthProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CategoriesLengthProvider && other.listId == listId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, listId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin CategoriesLengthRef on AutoDisposeFutureProviderRef<int> {
  /// The parameter `listId` of this provider.
  String get listId;
}

class _CategoriesLengthProviderElement
    extends AutoDisposeFutureProviderElement<int> with CategoriesLengthRef {
  _CategoriesLengthProviderElement(super.provider);

  @override
  String get listId => (origin as CategoriesLengthProvider).listId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
