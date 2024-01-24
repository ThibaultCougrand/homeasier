// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_category_list.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$productCategoryListHash() =>
    r'fcddf1d2d14c95b7b5e92ac612f5f9497dfd8327';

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

abstract class _$ProductCategoryList
    extends BuildlessAsyncNotifier<List<ProductCategory>> {
  late final String id;

  FutureOr<List<ProductCategory>> build(
    String id,
  );
}

/// See also [ProductCategoryList].
@ProviderFor(ProductCategoryList)
const productCategoryListProvider = ProductCategoryListFamily();

/// See also [ProductCategoryList].
class ProductCategoryListFamily
    extends Family<AsyncValue<List<ProductCategory>>> {
  /// See also [ProductCategoryList].
  const ProductCategoryListFamily();

  /// See also [ProductCategoryList].
  ProductCategoryListProvider call(
    String id,
  ) {
    return ProductCategoryListProvider(
      id,
    );
  }

  @override
  ProductCategoryListProvider getProviderOverride(
    covariant ProductCategoryListProvider provider,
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
  String? get name => r'productCategoryListProvider';
}

/// See also [ProductCategoryList].
class ProductCategoryListProvider extends AsyncNotifierProviderImpl<
    ProductCategoryList, List<ProductCategory>> {
  /// See also [ProductCategoryList].
  ProductCategoryListProvider(
    String id,
  ) : this._internal(
          () => ProductCategoryList()..id = id,
          from: productCategoryListProvider,
          name: r'productCategoryListProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$productCategoryListHash,
          dependencies: ProductCategoryListFamily._dependencies,
          allTransitiveDependencies:
              ProductCategoryListFamily._allTransitiveDependencies,
          id: id,
        );

  ProductCategoryListProvider._internal(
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
    covariant ProductCategoryList notifier,
  ) {
    return notifier.build(
      id,
    );
  }

  @override
  Override overrideWith(ProductCategoryList Function() create) {
    return ProviderOverride(
      origin: this,
      override: ProductCategoryListProvider._internal(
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
  AsyncNotifierProviderElement<ProductCategoryList, List<ProductCategory>>
      createElement() {
    return _ProductCategoryListProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ProductCategoryListProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin ProductCategoryListRef
    on AsyncNotifierProviderRef<List<ProductCategory>> {
  /// The parameter `id` of this provider.
  String get id;
}

class _ProductCategoryListProviderElement extends AsyncNotifierProviderElement<
    ProductCategoryList, List<ProductCategory>> with ProductCategoryListRef {
  _ProductCategoryListProviderElement(super.provider);

  @override
  String get id => (origin as ProductCategoryListProvider).id;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
