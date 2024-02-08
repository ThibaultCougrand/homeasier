// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_list_category_animation.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$shoppingListCategoryAnimationHash() =>
    r'c5ecc9f5216576aebfd6215492a13b616a4b7887';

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

abstract class _$ShoppingListCategoryAnimation
    extends BuildlessNotifier<ShoppingListCategoryAnimationValue> {
  late final ProductCategory category;

  ShoppingListCategoryAnimationValue build(
    ProductCategory category,
  );
}

/// See also [ShoppingListCategoryAnimation].
@ProviderFor(ShoppingListCategoryAnimation)
const shoppingListCategoryAnimationProvider =
    ShoppingListCategoryAnimationFamily();

/// See also [ShoppingListCategoryAnimation].
class ShoppingListCategoryAnimationFamily
    extends Family<ShoppingListCategoryAnimationValue> {
  /// See also [ShoppingListCategoryAnimation].
  const ShoppingListCategoryAnimationFamily();

  /// See also [ShoppingListCategoryAnimation].
  ShoppingListCategoryAnimationProvider call(
    ProductCategory category,
  ) {
    return ShoppingListCategoryAnimationProvider(
      category,
    );
  }

  @override
  ShoppingListCategoryAnimationProvider getProviderOverride(
    covariant ShoppingListCategoryAnimationProvider provider,
  ) {
    return call(
      provider.category,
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
  String? get name => r'shoppingListCategoryAnimationProvider';
}

/// See also [ShoppingListCategoryAnimation].
class ShoppingListCategoryAnimationProvider extends NotifierProviderImpl<
    ShoppingListCategoryAnimation, ShoppingListCategoryAnimationValue> {
  /// See also [ShoppingListCategoryAnimation].
  ShoppingListCategoryAnimationProvider(
    ProductCategory category,
  ) : this._internal(
          () => ShoppingListCategoryAnimation()..category = category,
          from: shoppingListCategoryAnimationProvider,
          name: r'shoppingListCategoryAnimationProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$shoppingListCategoryAnimationHash,
          dependencies: ShoppingListCategoryAnimationFamily._dependencies,
          allTransitiveDependencies:
              ShoppingListCategoryAnimationFamily._allTransitiveDependencies,
          category: category,
        );

  ShoppingListCategoryAnimationProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.category,
  }) : super.internal();

  final ProductCategory category;

  @override
  ShoppingListCategoryAnimationValue runNotifierBuild(
    covariant ShoppingListCategoryAnimation notifier,
  ) {
    return notifier.build(
      category,
    );
  }

  @override
  Override overrideWith(ShoppingListCategoryAnimation Function() create) {
    return ProviderOverride(
      origin: this,
      override: ShoppingListCategoryAnimationProvider._internal(
        () => create()..category = category,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        category: category,
      ),
    );
  }

  @override
  NotifierProviderElement<ShoppingListCategoryAnimation,
      ShoppingListCategoryAnimationValue> createElement() {
    return _ShoppingListCategoryAnimationProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ShoppingListCategoryAnimationProvider &&
        other.category == category;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, category.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin ShoppingListCategoryAnimationRef
    on NotifierProviderRef<ShoppingListCategoryAnimationValue> {
  /// The parameter `category` of this provider.
  ProductCategory get category;
}

class _ShoppingListCategoryAnimationProviderElement
    extends NotifierProviderElement<ShoppingListCategoryAnimation,
        ShoppingListCategoryAnimationValue>
    with ShoppingListCategoryAnimationRef {
  _ShoppingListCategoryAnimationProviderElement(super.provider);

  @override
  ProductCategory get category =>
      (origin as ShoppingListCategoryAnimationProvider).category;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
