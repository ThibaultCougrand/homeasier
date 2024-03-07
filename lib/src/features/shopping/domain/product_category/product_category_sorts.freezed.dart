// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_category_sorts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ProductCategorySorts {
  List<ProductCategory>? get list => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ProductCategory>? list) byLastUpdate,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ProductCategory>? list)? byLastUpdate,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ProductCategory>? list)? byLastUpdate,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ByLastUpdate value) byLastUpdate,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ByLastUpdate value)? byLastUpdate,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ByLastUpdate value)? byLastUpdate,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ProductCategorySortsCopyWith<ProductCategorySorts> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductCategorySortsCopyWith<$Res> {
  factory $ProductCategorySortsCopyWith(ProductCategorySorts value,
          $Res Function(ProductCategorySorts) then) =
      _$ProductCategorySortsCopyWithImpl<$Res, ProductCategorySorts>;
  @useResult
  $Res call({List<ProductCategory>? list});
}

/// @nodoc
class _$ProductCategorySortsCopyWithImpl<$Res,
        $Val extends ProductCategorySorts>
    implements $ProductCategorySortsCopyWith<$Res> {
  _$ProductCategorySortsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_value.copyWith(
      list: freezed == list
          ? _value.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ProductCategory>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ByLastUpdateImplCopyWith<$Res>
    implements $ProductCategorySortsCopyWith<$Res> {
  factory _$$ByLastUpdateImplCopyWith(
          _$ByLastUpdateImpl value, $Res Function(_$ByLastUpdateImpl) then) =
      __$$ByLastUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ProductCategory>? list});
}

/// @nodoc
class __$$ByLastUpdateImplCopyWithImpl<$Res>
    extends _$ProductCategorySortsCopyWithImpl<$Res, _$ByLastUpdateImpl>
    implements _$$ByLastUpdateImplCopyWith<$Res> {
  __$$ByLastUpdateImplCopyWithImpl(
      _$ByLastUpdateImpl _value, $Res Function(_$ByLastUpdateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_$ByLastUpdateImpl(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ProductCategory>?,
    ));
  }
}

/// @nodoc

class _$ByLastUpdateImpl extends _ByLastUpdate {
  _$ByLastUpdateImpl({final List<ProductCategory>? list})
      : _list = list,
        super._();

  final List<ProductCategory>? _list;
  @override
  List<ProductCategory>? get list {
    final value = _list;
    if (value == null) return null;
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'ProductCategorySorts.byLastUpdate(list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ByLastUpdateImpl &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ByLastUpdateImplCopyWith<_$ByLastUpdateImpl> get copyWith =>
      __$$ByLastUpdateImplCopyWithImpl<_$ByLastUpdateImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ProductCategory>? list) byLastUpdate,
  }) {
    return byLastUpdate(list);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ProductCategory>? list)? byLastUpdate,
  }) {
    return byLastUpdate?.call(list);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ProductCategory>? list)? byLastUpdate,
    required TResult orElse(),
  }) {
    if (byLastUpdate != null) {
      return byLastUpdate(list);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ByLastUpdate value) byLastUpdate,
  }) {
    return byLastUpdate(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ByLastUpdate value)? byLastUpdate,
  }) {
    return byLastUpdate?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ByLastUpdate value)? byLastUpdate,
    required TResult orElse(),
  }) {
    if (byLastUpdate != null) {
      return byLastUpdate(this);
    }
    return orElse();
  }
}

abstract class _ByLastUpdate extends ProductCategorySorts {
  factory _ByLastUpdate({final List<ProductCategory>? list}) =
      _$ByLastUpdateImpl;
  _ByLastUpdate._() : super._();

  @override
  List<ProductCategory>? get list;
  @override
  @JsonKey(ignore: true)
  _$$ByLastUpdateImplCopyWith<_$ByLastUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
