// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_sorts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ProductSorts {
  List<Product>? get list => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<Product>? list) byLastUpdate,
    required TResult Function(List<Product>? list) byIsChecked,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<Product>? list)? byLastUpdate,
    TResult? Function(List<Product>? list)? byIsChecked,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<Product>? list)? byLastUpdate,
    TResult Function(List<Product>? list)? byIsChecked,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ByLastUpdate value) byLastUpdate,
    required TResult Function(_ByIsChecked value) byIsChecked,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ByLastUpdate value)? byLastUpdate,
    TResult? Function(_ByIsChecked value)? byIsChecked,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ByLastUpdate value)? byLastUpdate,
    TResult Function(_ByIsChecked value)? byIsChecked,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ProductSortsCopyWith<ProductSorts> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductSortsCopyWith<$Res> {
  factory $ProductSortsCopyWith(
          ProductSorts value, $Res Function(ProductSorts) then) =
      _$ProductSortsCopyWithImpl<$Res, ProductSorts>;
  @useResult
  $Res call({List<Product>? list});
}

/// @nodoc
class _$ProductSortsCopyWithImpl<$Res, $Val extends ProductSorts>
    implements $ProductSortsCopyWith<$Res> {
  _$ProductSortsCopyWithImpl(this._value, this._then);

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
              as List<Product>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ByLastUpdateImplCopyWith<$Res>
    implements $ProductSortsCopyWith<$Res> {
  factory _$$ByLastUpdateImplCopyWith(
          _$ByLastUpdateImpl value, $Res Function(_$ByLastUpdateImpl) then) =
      __$$ByLastUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Product>? list});
}

/// @nodoc
class __$$ByLastUpdateImplCopyWithImpl<$Res>
    extends _$ProductSortsCopyWithImpl<$Res, _$ByLastUpdateImpl>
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
              as List<Product>?,
    ));
  }
}

/// @nodoc

class _$ByLastUpdateImpl extends _ByLastUpdate {
  _$ByLastUpdateImpl({final List<Product>? list})
      : _list = list,
        super._();

  final List<Product>? _list;
  @override
  List<Product>? get list {
    final value = _list;
    if (value == null) return null;
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'ProductSorts.byLastUpdate(list: $list)';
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
    required TResult Function(List<Product>? list) byLastUpdate,
    required TResult Function(List<Product>? list) byIsChecked,
  }) {
    return byLastUpdate(list);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<Product>? list)? byLastUpdate,
    TResult? Function(List<Product>? list)? byIsChecked,
  }) {
    return byLastUpdate?.call(list);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<Product>? list)? byLastUpdate,
    TResult Function(List<Product>? list)? byIsChecked,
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
    required TResult Function(_ByIsChecked value) byIsChecked,
  }) {
    return byLastUpdate(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ByLastUpdate value)? byLastUpdate,
    TResult? Function(_ByIsChecked value)? byIsChecked,
  }) {
    return byLastUpdate?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ByLastUpdate value)? byLastUpdate,
    TResult Function(_ByIsChecked value)? byIsChecked,
    required TResult orElse(),
  }) {
    if (byLastUpdate != null) {
      return byLastUpdate(this);
    }
    return orElse();
  }
}

abstract class _ByLastUpdate extends ProductSorts {
  factory _ByLastUpdate({final List<Product>? list}) = _$ByLastUpdateImpl;
  _ByLastUpdate._() : super._();

  @override
  List<Product>? get list;
  @override
  @JsonKey(ignore: true)
  _$$ByLastUpdateImplCopyWith<_$ByLastUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ByIsCheckedImplCopyWith<$Res>
    implements $ProductSortsCopyWith<$Res> {
  factory _$$ByIsCheckedImplCopyWith(
          _$ByIsCheckedImpl value, $Res Function(_$ByIsCheckedImpl) then) =
      __$$ByIsCheckedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Product>? list});
}

/// @nodoc
class __$$ByIsCheckedImplCopyWithImpl<$Res>
    extends _$ProductSortsCopyWithImpl<$Res, _$ByIsCheckedImpl>
    implements _$$ByIsCheckedImplCopyWith<$Res> {
  __$$ByIsCheckedImplCopyWithImpl(
      _$ByIsCheckedImpl _value, $Res Function(_$ByIsCheckedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_$ByIsCheckedImpl(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<Product>?,
    ));
  }
}

/// @nodoc

class _$ByIsCheckedImpl extends _ByIsChecked {
  _$ByIsCheckedImpl({final List<Product>? list})
      : _list = list,
        super._();

  final List<Product>? _list;
  @override
  List<Product>? get list {
    final value = _list;
    if (value == null) return null;
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'ProductSorts.byIsChecked(list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ByIsCheckedImpl &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ByIsCheckedImplCopyWith<_$ByIsCheckedImpl> get copyWith =>
      __$$ByIsCheckedImplCopyWithImpl<_$ByIsCheckedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<Product>? list) byLastUpdate,
    required TResult Function(List<Product>? list) byIsChecked,
  }) {
    return byIsChecked(list);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<Product>? list)? byLastUpdate,
    TResult? Function(List<Product>? list)? byIsChecked,
  }) {
    return byIsChecked?.call(list);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<Product>? list)? byLastUpdate,
    TResult Function(List<Product>? list)? byIsChecked,
    required TResult orElse(),
  }) {
    if (byIsChecked != null) {
      return byIsChecked(list);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ByLastUpdate value) byLastUpdate,
    required TResult Function(_ByIsChecked value) byIsChecked,
  }) {
    return byIsChecked(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ByLastUpdate value)? byLastUpdate,
    TResult? Function(_ByIsChecked value)? byIsChecked,
  }) {
    return byIsChecked?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ByLastUpdate value)? byLastUpdate,
    TResult Function(_ByIsChecked value)? byIsChecked,
    required TResult orElse(),
  }) {
    if (byIsChecked != null) {
      return byIsChecked(this);
    }
    return orElse();
  }
}

abstract class _ByIsChecked extends ProductSorts {
  factory _ByIsChecked({final List<Product>? list}) = _$ByIsCheckedImpl;
  _ByIsChecked._() : super._();

  @override
  List<Product>? get list;
  @override
  @JsonKey(ignore: true)
  _$$ByIsCheckedImplCopyWith<_$ByIsCheckedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
