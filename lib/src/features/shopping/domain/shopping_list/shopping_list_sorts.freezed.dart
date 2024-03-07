// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shopping_list_sorts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ShoppingListSorts {
  List<ShoppingList>? get list => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ShoppingList>? list) byLastUpdate,
    required TResult Function(List<ShoppingList>? list) byPosition,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ShoppingList>? list)? byLastUpdate,
    TResult? Function(List<ShoppingList>? list)? byPosition,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ShoppingList>? list)? byLastUpdate,
    TResult Function(List<ShoppingList>? list)? byPosition,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ByLastUpdate value) byLastUpdate,
    required TResult Function(_ByPosition value) byPosition,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ByLastUpdate value)? byLastUpdate,
    TResult? Function(_ByPosition value)? byPosition,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ByLastUpdate value)? byLastUpdate,
    TResult Function(_ByPosition value)? byPosition,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ShoppingListSortsCopyWith<ShoppingListSorts> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingListSortsCopyWith<$Res> {
  factory $ShoppingListSortsCopyWith(
          ShoppingListSorts value, $Res Function(ShoppingListSorts) then) =
      _$ShoppingListSortsCopyWithImpl<$Res, ShoppingListSorts>;
  @useResult
  $Res call({List<ShoppingList>? list});
}

/// @nodoc
class _$ShoppingListSortsCopyWithImpl<$Res, $Val extends ShoppingListSorts>
    implements $ShoppingListSortsCopyWith<$Res> {
  _$ShoppingListSortsCopyWithImpl(this._value, this._then);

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
              as List<ShoppingList>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ByLastUpdateImplCopyWith<$Res>
    implements $ShoppingListSortsCopyWith<$Res> {
  factory _$$ByLastUpdateImplCopyWith(
          _$ByLastUpdateImpl value, $Res Function(_$ByLastUpdateImpl) then) =
      __$$ByLastUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ShoppingList>? list});
}

/// @nodoc
class __$$ByLastUpdateImplCopyWithImpl<$Res>
    extends _$ShoppingListSortsCopyWithImpl<$Res, _$ByLastUpdateImpl>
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
              as List<ShoppingList>?,
    ));
  }
}

/// @nodoc

class _$ByLastUpdateImpl extends _ByLastUpdate {
  _$ByLastUpdateImpl({final List<ShoppingList>? list})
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
  String toString() {
    return 'ShoppingListSorts.byLastUpdate(list: $list)';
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
    required TResult Function(List<ShoppingList>? list) byLastUpdate,
    required TResult Function(List<ShoppingList>? list) byPosition,
  }) {
    return byLastUpdate(list);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ShoppingList>? list)? byLastUpdate,
    TResult? Function(List<ShoppingList>? list)? byPosition,
  }) {
    return byLastUpdate?.call(list);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ShoppingList>? list)? byLastUpdate,
    TResult Function(List<ShoppingList>? list)? byPosition,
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
    required TResult Function(_ByPosition value) byPosition,
  }) {
    return byLastUpdate(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ByLastUpdate value)? byLastUpdate,
    TResult? Function(_ByPosition value)? byPosition,
  }) {
    return byLastUpdate?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ByLastUpdate value)? byLastUpdate,
    TResult Function(_ByPosition value)? byPosition,
    required TResult orElse(),
  }) {
    if (byLastUpdate != null) {
      return byLastUpdate(this);
    }
    return orElse();
  }
}

abstract class _ByLastUpdate extends ShoppingListSorts {
  factory _ByLastUpdate({final List<ShoppingList>? list}) = _$ByLastUpdateImpl;
  _ByLastUpdate._() : super._();

  @override
  List<ShoppingList>? get list;
  @override
  @JsonKey(ignore: true)
  _$$ByLastUpdateImplCopyWith<_$ByLastUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ByPositionImplCopyWith<$Res>
    implements $ShoppingListSortsCopyWith<$Res> {
  factory _$$ByPositionImplCopyWith(
          _$ByPositionImpl value, $Res Function(_$ByPositionImpl) then) =
      __$$ByPositionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ShoppingList>? list});
}

/// @nodoc
class __$$ByPositionImplCopyWithImpl<$Res>
    extends _$ShoppingListSortsCopyWithImpl<$Res, _$ByPositionImpl>
    implements _$$ByPositionImplCopyWith<$Res> {
  __$$ByPositionImplCopyWithImpl(
      _$ByPositionImpl _value, $Res Function(_$ByPositionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_$ByPositionImpl(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ShoppingList>?,
    ));
  }
}

/// @nodoc

class _$ByPositionImpl extends _ByPosition {
  _$ByPositionImpl({final List<ShoppingList>? list})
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
  String toString() {
    return 'ShoppingListSorts.byPosition(list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ByPositionImpl &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ByPositionImplCopyWith<_$ByPositionImpl> get copyWith =>
      __$$ByPositionImplCopyWithImpl<_$ByPositionImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ShoppingList>? list) byLastUpdate,
    required TResult Function(List<ShoppingList>? list) byPosition,
  }) {
    return byPosition(list);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ShoppingList>? list)? byLastUpdate,
    TResult? Function(List<ShoppingList>? list)? byPosition,
  }) {
    return byPosition?.call(list);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ShoppingList>? list)? byLastUpdate,
    TResult Function(List<ShoppingList>? list)? byPosition,
    required TResult orElse(),
  }) {
    if (byPosition != null) {
      return byPosition(list);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ByLastUpdate value) byLastUpdate,
    required TResult Function(_ByPosition value) byPosition,
  }) {
    return byPosition(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ByLastUpdate value)? byLastUpdate,
    TResult? Function(_ByPosition value)? byPosition,
  }) {
    return byPosition?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ByLastUpdate value)? byLastUpdate,
    TResult Function(_ByPosition value)? byPosition,
    required TResult orElse(),
  }) {
    if (byPosition != null) {
      return byPosition(this);
    }
    return orElse();
  }
}

abstract class _ByPosition extends ShoppingListSorts {
  factory _ByPosition({final List<ShoppingList>? list}) = _$ByPositionImpl;
  _ByPosition._() : super._();

  @override
  List<ShoppingList>? get list;
  @override
  @JsonKey(ignore: true)
  _$$ByPositionImplCopyWith<_$ByPositionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
