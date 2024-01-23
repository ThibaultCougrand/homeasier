// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_category_filters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$ProductCategoryFilters {
  List<ProductCategory>? get list => throw _privateConstructorUsedError;
  String get id => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ProductCategory>? list, String id) getOne,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ProductCategory>? list, String id)? getOne,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ProductCategory>? list, String id)? getOne,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetOne value) getOne,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetOne value)? getOne,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetOne value)? getOne,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ProductCategoryFiltersCopyWith<ProductCategoryFilters> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductCategoryFiltersCopyWith<$Res> {
  factory $ProductCategoryFiltersCopyWith(ProductCategoryFilters value,
          $Res Function(ProductCategoryFilters) then) =
      _$ProductCategoryFiltersCopyWithImpl<$Res, ProductCategoryFilters>;
  @useResult
  $Res call({List<ProductCategory>? list, String id});
}

/// @nodoc
class _$ProductCategoryFiltersCopyWithImpl<$Res,
        $Val extends ProductCategoryFilters>
    implements $ProductCategoryFiltersCopyWith<$Res> {
  _$ProductCategoryFiltersCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
    Object? id = null,
  }) {
    return _then(_value.copyWith(
      list: freezed == list
          ? _value.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ProductCategory>?,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_GetOneCopyWith<$Res>
    implements $ProductCategoryFiltersCopyWith<$Res> {
  factory _$$_GetOneCopyWith(_$_GetOne value, $Res Function(_$_GetOne) then) =
      __$$_GetOneCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ProductCategory>? list, String id});
}

/// @nodoc
class __$$_GetOneCopyWithImpl<$Res>
    extends _$ProductCategoryFiltersCopyWithImpl<$Res, _$_GetOne>
    implements _$$_GetOneCopyWith<$Res> {
  __$$_GetOneCopyWithImpl(_$_GetOne _value, $Res Function(_$_GetOne) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
    Object? id = null,
  }) {
    return _then(_$_GetOne(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ProductCategory>?,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$_GetOne extends _GetOne {
  _$_GetOne({final List<ProductCategory>? list, required this.id})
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
  final String id;

  @override
  String toString() {
    return 'ProductCategoryFilters.getOne(list: $list, id: $id)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_GetOne &&
            const DeepCollectionEquality().equals(other._list, _list) &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list), id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_GetOneCopyWith<_$_GetOne> get copyWith =>
      __$$_GetOneCopyWithImpl<_$_GetOne>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ProductCategory>? list, String id) getOne,
  }) {
    return getOne(list, id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ProductCategory>? list, String id)? getOne,
  }) {
    return getOne?.call(list, id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ProductCategory>? list, String id)? getOne,
    required TResult orElse(),
  }) {
    if (getOne != null) {
      return getOne(list, id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetOne value) getOne,
  }) {
    return getOne(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetOne value)? getOne,
  }) {
    return getOne?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetOne value)? getOne,
    required TResult orElse(),
  }) {
    if (getOne != null) {
      return getOne(this);
    }
    return orElse();
  }
}

abstract class _GetOne extends ProductCategoryFilters {
  factory _GetOne(
      {final List<ProductCategory>? list,
      required final String id}) = _$_GetOne;
  _GetOne._() : super._();

  @override
  List<ProductCategory>? get list;
  @override
  String get id;
  @override
  @JsonKey(ignore: true)
  _$$_GetOneCopyWith<_$_GetOne> get copyWith =>
      throw _privateConstructorUsedError;
}
