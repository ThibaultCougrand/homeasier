// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'products_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$productsHash() => r'54acfa9d582709588ed9c5d3b3633a914a4a2414';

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

abstract class _$Products
    extends BuildlessAutoDisposeAsyncNotifier<List<Product>> {
  late final String id;

  FutureOr<List<Product>> build(
    String id,
  );
}

/// See also [Products].
@ProviderFor(Products)
const productsProvider = ProductsFamily();

/// See also [Products].
class ProductsFamily extends Family<AsyncValue<List<Product>>> {
  /// See also [Products].
  const ProductsFamily();

  /// See also [Products].
  ProductsProvider call(
    String id,
  ) {
    return ProductsProvider(
      id,
    );
  }

  @override
  ProductsProvider getProviderOverride(
    covariant ProductsProvider provider,
  ) {
    return call(
      provider.id,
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
  String? get name => r'productsProvider';
}

/// See also [Products].
class ProductsProvider
    extends AutoDisposeAsyncNotifierProviderImpl<Products, List<Product>> {
  /// See also [Products].
  ProductsProvider(
    String id,
  ) : this._internal(
          () => Products()..id = id,
          from: productsProvider,
          name: r'productsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$productsHash,
          dependencies: ProductsFamily._dependencies,
          allTransitiveDependencies: ProductsFamily._allTransitiveDependencies,
          id: id,
        );

  ProductsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final String id;

  @override
  FutureOr<List<Product>> runNotifierBuild(
    covariant Products notifier,
  ) {
    return notifier.build(
      id,
    );
  }

  @override
  Override overrideWith(Products Function() create) {
    return ProviderOverride(
      origin: this,
      override: ProductsProvider._internal(
        () => create()..id = id,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<Products, List<Product>>
      createElement() {
    return _ProductsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ProductsProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin ProductsRef on AutoDisposeAsyncNotifierProviderRef<List<Product>> {
  /// The parameter `id` of this provider.
  String get id;
}

class _ProductsProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<Products, List<Product>>
    with ProductsRef {
  _ProductsProviderElement(super.provider);

  @override
  String get id => (origin as ProductsProvider).id;
}

String _$productsCategoriesHash() =>
    r'43518bdd657267863a9083d3e6d0cdc83af0c541';

abstract class _$ProductsCategories
    extends BuildlessAutoDisposeAsyncNotifier<List<ProductCategory>> {
  late final String id;

  FutureOr<List<ProductCategory>> build(
    String id,
  );
}

/// See also [ProductsCategories].
@ProviderFor(ProductsCategories)
const productsCategoriesProvider = ProductsCategoriesFamily();

/// See also [ProductsCategories].
class ProductsCategoriesFamily
    extends Family<AsyncValue<List<ProductCategory>>> {
  /// See also [ProductsCategories].
  const ProductsCategoriesFamily();

  /// See also [ProductsCategories].
  ProductsCategoriesProvider call(
    String id,
  ) {
    return ProductsCategoriesProvider(
      id,
    );
  }

  @override
  ProductsCategoriesProvider getProviderOverride(
    covariant ProductsCategoriesProvider provider,
  ) {
    return call(
      provider.id,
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
  String? get name => r'productsCategoriesProvider';
}

/// See also [ProductsCategories].
class ProductsCategoriesProvider extends AutoDisposeAsyncNotifierProviderImpl<
    ProductsCategories, List<ProductCategory>> {
  /// See also [ProductsCategories].
  ProductsCategoriesProvider(
    String id,
  ) : this._internal(
          () => ProductsCategories()..id = id,
          from: productsCategoriesProvider,
          name: r'productsCategoriesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$productsCategoriesHash,
          dependencies: ProductsCategoriesFamily._dependencies,
          allTransitiveDependencies:
              ProductsCategoriesFamily._allTransitiveDependencies,
          id: id,
        );

  ProductsCategoriesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final String id;

  @override
  FutureOr<List<ProductCategory>> runNotifierBuild(
    covariant ProductsCategories notifier,
  ) {
    return notifier.build(
      id,
    );
  }

  @override
  Override overrideWith(ProductsCategories Function() create) {
    return ProviderOverride(
      origin: this,
      override: ProductsCategoriesProvider._internal(
        () => create()..id = id,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<ProductsCategories,
      List<ProductCategory>> createElement() {
    return _ProductsCategoriesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ProductsCategoriesProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin ProductsCategoriesRef
    on AutoDisposeAsyncNotifierProviderRef<List<ProductCategory>> {
  /// The parameter `id` of this provider.
  String get id;
}

class _ProductsCategoriesProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<ProductsCategories,
        List<ProductCategory>> with ProductsCategoriesRef {
  _ProductsCategoriesProviderElement(super.provider);

  @override
  String get id => (origin as ProductsCategoriesProvider).id;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
