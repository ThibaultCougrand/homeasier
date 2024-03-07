// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shopping_list_filters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ShoppingListFilters {
  List<ShoppingList>? get list => throw _privateConstructorUsedError;
  String get id => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ShoppingList>? list, String id) getOne,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ShoppingList>? list, String id)? getOne,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ShoppingList>? list, String id)? getOne,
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
  $ShoppingListFiltersCopyWith<ShoppingListFilters> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingListFiltersCopyWith<$Res> {
  factory $ShoppingListFiltersCopyWith(
          ShoppingListFilters value, $Res Function(ShoppingListFilters) then) =
      _$ShoppingListFiltersCopyWithImpl<$Res, ShoppingListFilters>;
  @useResult
  $Res call({List<ShoppingList>? list, String id});
}

/// @nodoc
class _$ShoppingListFiltersCopyWithImpl<$Res, $Val extends ShoppingListFilters>
    implements $ShoppingListFiltersCopyWith<$Res> {
  _$ShoppingListFiltersCopyWithImpl(this._value, this._then);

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
              as List<ShoppingList>?,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetOneImplCopyWith<$Res>
    implements $ShoppingListFiltersCopyWith<$Res> {
  factory _$$GetOneImplCopyWith(
          _$GetOneImpl value, $Res Function(_$GetOneImpl) then) =
      __$$GetOneImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ShoppingList>? list, String id});
}

/// @nodoc
class __$$GetOneImplCopyWithImpl<$Res>
    extends _$ShoppingListFiltersCopyWithImpl<$Res, _$GetOneImpl>
    implements _$$GetOneImplCopyWith<$Res> {
  __$$GetOneImplCopyWithImpl(
      _$GetOneImpl _value, $Res Function(_$GetOneImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
    Object? id = null,
  }) {
    return _then(_$GetOneImpl(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ShoppingList>?,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetOneImpl extends _GetOne {
  _$GetOneImpl({final List<ShoppingList>? list, required this.id})
      : _list = list,
        super._();

  final List<ShoppingList>? _list;
  @override
  List<ShoppingList>? get list {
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
    return 'ShoppingListFilters.getOne(list: $list, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetOneImpl &&
            const DeepCollectionEquality().equals(other._list, _list) &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list), id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GetOneImplCopyWith<_$GetOneImpl> get copyWith =>
      __$$GetOneImplCopyWithImpl<_$GetOneImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ShoppingList>? list, String id) getOne,
  }) {
    return getOne(list, id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ShoppingList>? list, String id)? getOne,
  }) {
    return getOne?.call(list, id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ShoppingList>? list, String id)? getOne,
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

abstract class _GetOne extends ShoppingListFilters {
  factory _GetOne({final List<ShoppingList>? list, required final String id}) =
      _$GetOneImpl;
  _GetOne._() : super._();

  @override
  List<ShoppingList>? get list;
  @override
  String get id;
  @override
  @JsonKey(ignore: true)
  _$$GetOneImplCopyWith<_$GetOneImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
