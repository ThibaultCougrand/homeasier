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
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ProductCategoryFilters {
  List<ProductCategory>? get list => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ProductCategory>? list, String id) byId,
    required TResult Function(List<ProductCategory>? list, String name) byName,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ProductCategory>? list, String id)? byId,
    TResult? Function(List<ProductCategory>? list, String name)? byName,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ProductCategory>? list, String id)? byId,
    TResult Function(List<ProductCategory>? list, String name)? byName,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ById value) byId,
    required TResult Function(_ByName value) byName,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ById value)? byId,
    TResult? Function(_ByName value)? byName,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ById value)? byId,
    TResult Function(_ByName value)? byName,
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
  $Res call({List<ProductCategory>? list});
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
abstract class _$$ByIdImplCopyWith<$Res>
    implements $ProductCategoryFiltersCopyWith<$Res> {
  factory _$$ByIdImplCopyWith(
          _$ByIdImpl value, $Res Function(_$ByIdImpl) then) =
      __$$ByIdImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ProductCategory>? list, String id});
}

/// @nodoc
class __$$ByIdImplCopyWithImpl<$Res>
    extends _$ProductCategoryFiltersCopyWithImpl<$Res, _$ByIdImpl>
    implements _$$ByIdImplCopyWith<$Res> {
  __$$ByIdImplCopyWithImpl(_$ByIdImpl _value, $Res Function(_$ByIdImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
    Object? id = null,
  }) {
    return _then(_$ByIdImpl(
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

class _$ByIdImpl extends _ById {
  _$ByIdImpl({final List<ProductCategory>? list, required this.id})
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
    return 'ProductCategoryFilters.byId(list: $list, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ByIdImpl &&
            const DeepCollectionEquality().equals(other._list, _list) &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list), id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ByIdImplCopyWith<_$ByIdImpl> get copyWith =>
      __$$ByIdImplCopyWithImpl<_$ByIdImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ProductCategory>? list, String id) byId,
    required TResult Function(List<ProductCategory>? list, String name) byName,
  }) {
    return byId(list, id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ProductCategory>? list, String id)? byId,
    TResult? Function(List<ProductCategory>? list, String name)? byName,
  }) {
    return byId?.call(list, id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ProductCategory>? list, String id)? byId,
    TResult Function(List<ProductCategory>? list, String name)? byName,
    required TResult orElse(),
  }) {
    if (byId != null) {
      return byId(list, id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ById value) byId,
    required TResult Function(_ByName value) byName,
  }) {
    return byId(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ById value)? byId,
    TResult? Function(_ByName value)? byName,
  }) {
    return byId?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ById value)? byId,
    TResult Function(_ByName value)? byName,
    required TResult orElse(),
  }) {
    if (byId != null) {
      return byId(this);
    }
    return orElse();
  }
}

abstract class _ById extends ProductCategoryFilters {
  factory _ById({final List<ProductCategory>? list, required final String id}) =
      _$ByIdImpl;
  _ById._() : super._();

  @override
  List<ProductCategory>? get list;
  String get id;
  @override
  @JsonKey(ignore: true)
  _$$ByIdImplCopyWith<_$ByIdImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ByNameImplCopyWith<$Res>
    implements $ProductCategoryFiltersCopyWith<$Res> {
  factory _$$ByNameImplCopyWith(
          _$ByNameImpl value, $Res Function(_$ByNameImpl) then) =
      __$$ByNameImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ProductCategory>? list, String name});
}

/// @nodoc
class __$$ByNameImplCopyWithImpl<$Res>
    extends _$ProductCategoryFiltersCopyWithImpl<$Res, _$ByNameImpl>
    implements _$$ByNameImplCopyWith<$Res> {
  __$$ByNameImplCopyWithImpl(
      _$ByNameImpl _value, $Res Function(_$ByNameImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
    Object? name = null,
  }) {
    return _then(_$ByNameImpl(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ProductCategory>?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ByNameImpl extends _ByName {
  _$ByNameImpl({final List<ProductCategory>? list, required this.name})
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
  final String name;

  @override
  String toString() {
    return 'ProductCategoryFilters.byName(list: $list, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ByNameImpl &&
            const DeepCollectionEquality().equals(other._list, _list) &&
            (identical(other.name, name) || other.name == name));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_list), name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ByNameImplCopyWith<_$ByNameImpl> get copyWith =>
      __$$ByNameImplCopyWithImpl<_$ByNameImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ProductCategory>? list, String id) byId,
    required TResult Function(List<ProductCategory>? list, String name) byName,
  }) {
    return byName(list, name);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ProductCategory>? list, String id)? byId,
    TResult? Function(List<ProductCategory>? list, String name)? byName,
  }) {
    return byName?.call(list, name);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ProductCategory>? list, String id)? byId,
    TResult Function(List<ProductCategory>? list, String name)? byName,
    required TResult orElse(),
  }) {
    if (byName != null) {
      return byName(list, name);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ById value) byId,
    required TResult Function(_ByName value) byName,
  }) {
    return byName(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ById value)? byId,
    TResult? Function(_ByName value)? byName,
  }) {
    return byName?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ById value)? byId,
    TResult Function(_ByName value)? byName,
    required TResult orElse(),
  }) {
    if (byName != null) {
      return byName(this);
    }
    return orElse();
  }
}

abstract class _ByName extends ProductCategoryFilters {
  factory _ByName(
      {final List<ProductCategory>? list,
      required final String name}) = _$ByNameImpl;
  _ByName._() : super._();

  @override
  List<ProductCategory>? get list;
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$ByNameImplCopyWith<_$ByNameImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
