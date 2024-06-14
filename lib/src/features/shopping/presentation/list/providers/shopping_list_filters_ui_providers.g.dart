// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_list_filters_ui_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getOneListHash() => r'00361cc9b02b1ae58601f15449e9d01ace64589e';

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

/// See also [getOneList].
@ProviderFor(getOneList)
const getOneListProvider = GetOneListFamily();

/// See also [getOneList].
class GetOneListFamily extends Family<ShoppingList?> {
  /// See also [getOneList].
  const GetOneListFamily();

  /// See also [getOneList].
  GetOneListProvider call(
    String listID,
  ) {
    return GetOneListProvider(
      listID,
    );
  }

  @override
  GetOneListProvider getProviderOverride(
    covariant GetOneListProvider provider,
  ) {
    return call(
      provider.listID,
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
  String? get name => r'getOneListProvider';
}

/// See also [getOneList].
class GetOneListProvider extends AutoDisposeProvider<ShoppingList?> {
  /// See also [getOneList].
  GetOneListProvider(
    String listID,
  ) : this._internal(
          (ref) => getOneList(
            ref as GetOneListRef,
            listID,
          ),
          from: getOneListProvider,
          name: r'getOneListProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getOneListHash,
          dependencies: GetOneListFamily._dependencies,
          allTransitiveDependencies:
              GetOneListFamily._allTransitiveDependencies,
          listID: listID,
        );

  GetOneListProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.listID,
  }) : super.internal();

  final String listID;

  @override
  Override overrideWith(
    ShoppingList? Function(GetOneListRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetOneListProvider._internal(
        (ref) => create(ref as GetOneListRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        listID: listID,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<ShoppingList?> createElement() {
    return _GetOneListProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetOneListProvider && other.listID == listID;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, listID.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin GetOneListRef on AutoDisposeProviderRef<ShoppingList?> {
  /// The parameter `listID` of this provider.
  String get listID;
}

class _GetOneListProviderElement
    extends AutoDisposeProviderElement<ShoppingList?> with GetOneListRef {
  _GetOneListProviderElement(super.provider);

  @override
  String get listID => (origin as GetOneListProvider).listID;
}

String _$getOneCategoryHash() => r'a5b6f7c04282eda3ed1a9530ea595c19c66c0c1d';

/// See also [getOneCategory].
@ProviderFor(getOneCategory)
const getOneCategoryProvider = GetOneCategoryFamily();

/// See also [getOneCategory].
class GetOneCategoryFamily extends Family<ProductCategory> {
  /// See also [getOneCategory].
  const GetOneCategoryFamily();

  /// See also [getOneCategory].
  GetOneCategoryProvider call(
    int index,
    String listID,
  ) {
    return GetOneCategoryProvider(
      index,
      listID,
    );
  }

  @override
  GetOneCategoryProvider getProviderOverride(
    covariant GetOneCategoryProvider provider,
  ) {
    return call(
      provider.index,
      provider.listID,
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
  String? get name => r'getOneCategoryProvider';
}

/// See also [getOneCategory].
class GetOneCategoryProvider extends AutoDisposeProvider<ProductCategory> {
  /// See also [getOneCategory].
  GetOneCategoryProvider(
    int index,
    String listID,
  ) : this._internal(
          (ref) => getOneCategory(
            ref as GetOneCategoryRef,
            index,
            listID,
          ),
          from: getOneCategoryProvider,
          name: r'getOneCategoryProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getOneCategoryHash,
          dependencies: GetOneCategoryFamily._dependencies,
          allTransitiveDependencies:
              GetOneCategoryFamily._allTransitiveDependencies,
          index: index,
          listID: listID,
        );

  GetOneCategoryProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.index,
    required this.listID,
  }) : super.internal();

  final int index;
  final String listID;

  @override
  Override overrideWith(
    ProductCategory Function(GetOneCategoryRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetOneCategoryProvider._internal(
        (ref) => create(ref as GetOneCategoryRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        index: index,
        listID: listID,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<ProductCategory> createElement() {
    return _GetOneCategoryProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetOneCategoryProvider &&
        other.index == index &&
        other.listID == listID;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, index.hashCode);
    hash = _SystemHash.combine(hash, listID.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin GetOneCategoryRef on AutoDisposeProviderRef<ProductCategory> {
  /// The parameter `index` of this provider.
  int get index;

  /// The parameter `listID` of this provider.
  String get listID;
}

class _GetOneCategoryProviderElement
    extends AutoDisposeProviderElement<ProductCategory> with GetOneCategoryRef {
  _GetOneCategoryProviderElement(super.provider);

  @override
  int get index => (origin as GetOneCategoryProvider).index;
  @override
  String get listID => (origin as GetOneCategoryProvider).listID;
}

String _$getNotifProductCheckedHash() =>
    r'd044fed1a29e9c0aec5a1e86fc8101afe89da5d6';

/// See also [getNotifProductChecked].
@ProviderFor(getNotifProductChecked)
const getNotifProductCheckedProvider = GetNotifProductCheckedFamily();

/// See also [getNotifProductChecked].
class GetNotifProductCheckedFamily extends Family<int> {
  /// See also [getNotifProductChecked].
  const GetNotifProductCheckedFamily();

  /// See also [getNotifProductChecked].
  GetNotifProductCheckedProvider call(
    String categoryId,
    String listID,
  ) {
    return GetNotifProductCheckedProvider(
      categoryId,
      listID,
    );
  }

  @override
  GetNotifProductCheckedProvider getProviderOverride(
    covariant GetNotifProductCheckedProvider provider,
  ) {
    return call(
      provider.categoryId,
      provider.listID,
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
  String? get name => r'getNotifProductCheckedProvider';
}

/// See also [getNotifProductChecked].
class GetNotifProductCheckedProvider extends AutoDisposeProvider<int> {
  /// See also [getNotifProductChecked].
  GetNotifProductCheckedProvider(
    String categoryId,
    String listID,
  ) : this._internal(
          (ref) => getNotifProductChecked(
            ref as GetNotifProductCheckedRef,
            categoryId,
            listID,
          ),
          from: getNotifProductCheckedProvider,
          name: r'getNotifProductCheckedProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getNotifProductCheckedHash,
          dependencies: GetNotifProductCheckedFamily._dependencies,
          allTransitiveDependencies:
              GetNotifProductCheckedFamily._allTransitiveDependencies,
          categoryId: categoryId,
          listID: listID,
        );

  GetNotifProductCheckedProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.categoryId,
    required this.listID,
  }) : super.internal();

  final String categoryId;
  final String listID;

  @override
  Override overrideWith(
    int Function(GetNotifProductCheckedRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetNotifProductCheckedProvider._internal(
        (ref) => create(ref as GetNotifProductCheckedRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        categoryId: categoryId,
        listID: listID,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<int> createElement() {
    return _GetNotifProductCheckedProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetNotifProductCheckedProvider &&
        other.categoryId == categoryId &&
        other.listID == listID;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, categoryId.hashCode);
    hash = _SystemHash.combine(hash, listID.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin GetNotifProductCheckedRef on AutoDisposeProviderRef<int> {
  /// The parameter `categoryId` of this provider.
  String get categoryId;

  /// The parameter `listID` of this provider.
  String get listID;
}

class _GetNotifProductCheckedProviderElement
    extends AutoDisposeProviderElement<int> with GetNotifProductCheckedRef {
  _GetNotifProductCheckedProviderElement(super.provider);

  @override
  String get categoryId =>
      (origin as GetNotifProductCheckedProvider).categoryId;
  @override
  String get listID => (origin as GetNotifProductCheckedProvider).listID;
}

String _$productsLengthHash() => r'dbfe4ec85d7779c82ae067204d344b1b74960842';

/// See also [productsLength].
@ProviderFor(productsLength)
const productsLengthProvider = ProductsLengthFamily();

/// See also [productsLength].
class ProductsLengthFamily extends Family<int> {
  /// See also [productsLength].
  const ProductsLengthFamily();

  /// See also [productsLength].
  ProductsLengthProvider call(
    String categoryId,
    String listID,
  ) {
    return ProductsLengthProvider(
      categoryId,
      listID,
    );
  }

  @override
  ProductsLengthProvider getProviderOverride(
    covariant ProductsLengthProvider provider,
  ) {
    return call(
      provider.categoryId,
      provider.listID,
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
  String? get name => r'productsLengthProvider';
}

/// See also [productsLength].
class ProductsLengthProvider extends AutoDisposeProvider<int> {
  /// See also [productsLength].
  ProductsLengthProvider(
    String categoryId,
    String listID,
  ) : this._internal(
          (ref) => productsLength(
            ref as ProductsLengthRef,
            categoryId,
            listID,
          ),
          from: productsLengthProvider,
          name: r'productsLengthProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$productsLengthHash,
          dependencies: ProductsLengthFamily._dependencies,
          allTransitiveDependencies:
              ProductsLengthFamily._allTransitiveDependencies,
          categoryId: categoryId,
          listID: listID,
        );

  ProductsLengthProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.categoryId,
    required this.listID,
  }) : super.internal();

  final String categoryId;
  final String listID;

  @override
  Override overrideWith(
    int Function(ProductsLengthRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ProductsLengthProvider._internal(
        (ref) => create(ref as ProductsLengthRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        categoryId: categoryId,
        listID: listID,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<int> createElement() {
    return _ProductsLengthProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ProductsLengthProvider &&
        other.categoryId == categoryId &&
        other.listID == listID;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, categoryId.hashCode);
    hash = _SystemHash.combine(hash, listID.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin ProductsLengthRef on AutoDisposeProviderRef<int> {
  /// The parameter `categoryId` of this provider.
  String get categoryId;

  /// The parameter `listID` of this provider.
  String get listID;
}

class _ProductsLengthProviderElement extends AutoDisposeProviderElement<int>
    with ProductsLengthRef {
  _ProductsLengthProviderElement(super.provider);

  @override
  String get categoryId => (origin as ProductsLengthProvider).categoryId;
  @override
  String get listID => (origin as ProductsLengthProvider).listID;
}

String _$getOneProductHash() => r'8f41c3191de27aaee141317daa61a8ffeb5a405c';

/// See also [getOneProduct].
@ProviderFor(getOneProduct)
const getOneProductProvider = GetOneProductFamily();

/// See also [getOneProduct].
class GetOneProductFamily extends Family<Product> {
  /// See also [getOneProduct].
  const GetOneProductFamily();

  /// See also [getOneProduct].
  GetOneProductProvider call(
    int index,
    String categoryId,
    String listID,
  ) {
    return GetOneProductProvider(
      index,
      categoryId,
      listID,
    );
  }

  @override
  GetOneProductProvider getProviderOverride(
    covariant GetOneProductProvider provider,
  ) {
    return call(
      provider.index,
      provider.categoryId,
      provider.listID,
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
  String? get name => r'getOneProductProvider';
}

/// See also [getOneProduct].
class GetOneProductProvider extends AutoDisposeProvider<Product> {
  /// See also [getOneProduct].
  GetOneProductProvider(
    int index,
    String categoryId,
    String listID,
  ) : this._internal(
          (ref) => getOneProduct(
            ref as GetOneProductRef,
            index,
            categoryId,
            listID,
          ),
          from: getOneProductProvider,
          name: r'getOneProductProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getOneProductHash,
          dependencies: GetOneProductFamily._dependencies,
          allTransitiveDependencies:
              GetOneProductFamily._allTransitiveDependencies,
          index: index,
          categoryId: categoryId,
          listID: listID,
        );

  GetOneProductProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.index,
    required this.categoryId,
    required this.listID,
  }) : super.internal();

  final int index;
  final String categoryId;
  final String listID;

  @override
  Override overrideWith(
    Product Function(GetOneProductRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetOneProductProvider._internal(
        (ref) => create(ref as GetOneProductRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        index: index,
        categoryId: categoryId,
        listID: listID,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<Product> createElement() {
    return _GetOneProductProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetOneProductProvider &&
        other.index == index &&
        other.categoryId == categoryId &&
        other.listID == listID;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, index.hashCode);
    hash = _SystemHash.combine(hash, categoryId.hashCode);
    hash = _SystemHash.combine(hash, listID.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin GetOneProductRef on AutoDisposeProviderRef<Product> {
  /// The parameter `index` of this provider.
  int get index;

  /// The parameter `categoryId` of this provider.
  String get categoryId;

  /// The parameter `listID` of this provider.
  String get listID;
}

class _GetOneProductProviderElement extends AutoDisposeProviderElement<Product>
    with GetOneProductRef {
  _GetOneProductProviderElement(super.provider);

  @override
  int get index => (origin as GetOneProductProvider).index;
  @override
  String get categoryId => (origin as GetOneProductProvider).categoryId;
  @override
  String get listID => (origin as GetOneProductProvider).listID;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
