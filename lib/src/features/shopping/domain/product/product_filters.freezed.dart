// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_filters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$ProductFilters {
  List<Product>? get list => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<Product>? list, String id) getOne,
    required TResult Function(List<Product>? list, String id) byCategoryId,
    required TResult Function(List<Product>? list, bool flag) byChecked,
    required TResult Function(List<Product>? list, bool flag) byArchived,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<Product>? list, String id)? getOne,
    TResult? Function(List<Product>? list, String id)? byCategoryId,
    TResult? Function(List<Product>? list, bool flag)? byChecked,
    TResult? Function(List<Product>? list, bool flag)? byArchived,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<Product>? list, String id)? getOne,
    TResult Function(List<Product>? list, String id)? byCategoryId,
    TResult Function(List<Product>? list, bool flag)? byChecked,
    TResult Function(List<Product>? list, bool flag)? byArchived,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetOne value) getOne,
    required TResult Function(_ByCategoryId value) byCategoryId,
    required TResult Function(_ByChecked value) byChecked,
    required TResult Function(_ByArchived value) byArchived,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetOne value)? getOne,
    TResult? Function(_ByCategoryId value)? byCategoryId,
    TResult? Function(_ByChecked value)? byChecked,
    TResult? Function(_ByArchived value)? byArchived,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetOne value)? getOne,
    TResult Function(_ByCategoryId value)? byCategoryId,
    TResult Function(_ByChecked value)? byChecked,
    TResult Function(_ByArchived value)? byArchived,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ProductFiltersCopyWith<ProductFilters> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductFiltersCopyWith<$Res> {
  factory $ProductFiltersCopyWith(
          ProductFilters value, $Res Function(ProductFilters) then) =
      _$ProductFiltersCopyWithImpl<$Res, ProductFilters>;
  @useResult
  $Res call({List<Product>? list});
}

/// @nodoc
class _$ProductFiltersCopyWithImpl<$Res, $Val extends ProductFilters>
    implements $ProductFiltersCopyWith<$Res> {
  _$ProductFiltersCopyWithImpl(this._value, this._then);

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
abstract class _$$_GetOneCopyWith<$Res>
    implements $ProductFiltersCopyWith<$Res> {
  factory _$$_GetOneCopyWith(_$_GetOne value, $Res Function(_$_GetOne) then) =
      __$$_GetOneCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Product>? list, String id});
}

/// @nodoc
class __$$_GetOneCopyWithImpl<$Res>
    extends _$ProductFiltersCopyWithImpl<$Res, _$_GetOne>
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
              as List<Product>?,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$_GetOne extends _GetOne {
  _$_GetOne({final List<Product>? list, required this.id})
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
  final String id;

  @override
  String toString() {
    return 'ProductFilters.getOne(list: $list, id: $id)';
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
    required TResult Function(List<Product>? list, String id) getOne,
    required TResult Function(List<Product>? list, String id) byCategoryId,
    required TResult Function(List<Product>? list, bool flag) byChecked,
    required TResult Function(List<Product>? list, bool flag) byArchived,
  }) {
    return getOne(list, id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<Product>? list, String id)? getOne,
    TResult? Function(List<Product>? list, String id)? byCategoryId,
    TResult? Function(List<Product>? list, bool flag)? byChecked,
    TResult? Function(List<Product>? list, bool flag)? byArchived,
  }) {
    return getOne?.call(list, id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<Product>? list, String id)? getOne,
    TResult Function(List<Product>? list, String id)? byCategoryId,
    TResult Function(List<Product>? list, bool flag)? byChecked,
    TResult Function(List<Product>? list, bool flag)? byArchived,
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
    required TResult Function(_ByCategoryId value) byCategoryId,
    required TResult Function(_ByChecked value) byChecked,
    required TResult Function(_ByArchived value) byArchived,
  }) {
    return getOne(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetOne value)? getOne,
    TResult? Function(_ByCategoryId value)? byCategoryId,
    TResult? Function(_ByChecked value)? byChecked,
    TResult? Function(_ByArchived value)? byArchived,
  }) {
    return getOne?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetOne value)? getOne,
    TResult Function(_ByCategoryId value)? byCategoryId,
    TResult Function(_ByChecked value)? byChecked,
    TResult Function(_ByArchived value)? byArchived,
    required TResult orElse(),
  }) {
    if (getOne != null) {
      return getOne(this);
    }
    return orElse();
  }
}

abstract class _GetOne extends ProductFilters {
  factory _GetOne({final List<Product>? list, required final String id}) =
      _$_GetOne;
  _GetOne._() : super._();

  @override
  List<Product>? get list;
  String get id;
  @override
  @JsonKey(ignore: true)
  _$$_GetOneCopyWith<_$_GetOne> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$_ByCategoryIdCopyWith<$Res>
    implements $ProductFiltersCopyWith<$Res> {
  factory _$$_ByCategoryIdCopyWith(
          _$_ByCategoryId value, $Res Function(_$_ByCategoryId) then) =
      __$$_ByCategoryIdCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Product>? list, String id});
}

/// @nodoc
class __$$_ByCategoryIdCopyWithImpl<$Res>
    extends _$ProductFiltersCopyWithImpl<$Res, _$_ByCategoryId>
    implements _$$_ByCategoryIdCopyWith<$Res> {
  __$$_ByCategoryIdCopyWithImpl(
      _$_ByCategoryId _value, $Res Function(_$_ByCategoryId) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
    Object? id = null,
  }) {
    return _then(_$_ByCategoryId(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<Product>?,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$_ByCategoryId extends _ByCategoryId {
  _$_ByCategoryId({final List<Product>? list, required this.id})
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
  final String id;

  @override
  String toString() {
    return 'ProductFilters.byCategoryId(list: $list, id: $id)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_ByCategoryId &&
            const DeepCollectionEquality().equals(other._list, _list) &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list), id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_ByCategoryIdCopyWith<_$_ByCategoryId> get copyWith =>
      __$$_ByCategoryIdCopyWithImpl<_$_ByCategoryId>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<Product>? list, String id) getOne,
    required TResult Function(List<Product>? list, String id) byCategoryId,
    required TResult Function(List<Product>? list, bool flag) byChecked,
    required TResult Function(List<Product>? list, bool flag) byArchived,
  }) {
    return byCategoryId(list, id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<Product>? list, String id)? getOne,
    TResult? Function(List<Product>? list, String id)? byCategoryId,
    TResult? Function(List<Product>? list, bool flag)? byChecked,
    TResult? Function(List<Product>? list, bool flag)? byArchived,
  }) {
    return byCategoryId?.call(list, id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<Product>? list, String id)? getOne,
    TResult Function(List<Product>? list, String id)? byCategoryId,
    TResult Function(List<Product>? list, bool flag)? byChecked,
    TResult Function(List<Product>? list, bool flag)? byArchived,
    required TResult orElse(),
  }) {
    if (byCategoryId != null) {
      return byCategoryId(list, id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetOne value) getOne,
    required TResult Function(_ByCategoryId value) byCategoryId,
    required TResult Function(_ByChecked value) byChecked,
    required TResult Function(_ByArchived value) byArchived,
  }) {
    return byCategoryId(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetOne value)? getOne,
    TResult? Function(_ByCategoryId value)? byCategoryId,
    TResult? Function(_ByChecked value)? byChecked,
    TResult? Function(_ByArchived value)? byArchived,
  }) {
    return byCategoryId?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetOne value)? getOne,
    TResult Function(_ByCategoryId value)? byCategoryId,
    TResult Function(_ByChecked value)? byChecked,
    TResult Function(_ByArchived value)? byArchived,
    required TResult orElse(),
  }) {
    if (byCategoryId != null) {
      return byCategoryId(this);
    }
    return orElse();
  }
}

abstract class _ByCategoryId extends ProductFilters {
  factory _ByCategoryId({final List<Product>? list, required final String id}) =
      _$_ByCategoryId;
  _ByCategoryId._() : super._();

  @override
  List<Product>? get list;
  String get id;
  @override
  @JsonKey(ignore: true)
  _$$_ByCategoryIdCopyWith<_$_ByCategoryId> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$_ByCheckedCopyWith<$Res>
    implements $ProductFiltersCopyWith<$Res> {
  factory _$$_ByCheckedCopyWith(
          _$_ByChecked value, $Res Function(_$_ByChecked) then) =
      __$$_ByCheckedCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Product>? list, bool flag});
}

/// @nodoc
class __$$_ByCheckedCopyWithImpl<$Res>
    extends _$ProductFiltersCopyWithImpl<$Res, _$_ByChecked>
    implements _$$_ByCheckedCopyWith<$Res> {
  __$$_ByCheckedCopyWithImpl(
      _$_ByChecked _value, $Res Function(_$_ByChecked) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
    Object? flag = null,
  }) {
    return _then(_$_ByChecked(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<Product>?,
      flag: null == flag
          ? _value.flag
          : flag // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$_ByChecked extends _ByChecked {
  _$_ByChecked({final List<Product>? list, required this.flag})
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
  final bool flag;

  @override
  String toString() {
    return 'ProductFilters.byChecked(list: $list, flag: $flag)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_ByChecked &&
            const DeepCollectionEquality().equals(other._list, _list) &&
            (identical(other.flag, flag) || other.flag == flag));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_list), flag);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_ByCheckedCopyWith<_$_ByChecked> get copyWith =>
      __$$_ByCheckedCopyWithImpl<_$_ByChecked>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<Product>? list, String id) getOne,
    required TResult Function(List<Product>? list, String id) byCategoryId,
    required TResult Function(List<Product>? list, bool flag) byChecked,
    required TResult Function(List<Product>? list, bool flag) byArchived,
  }) {
    return byChecked(list, flag);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<Product>? list, String id)? getOne,
    TResult? Function(List<Product>? list, String id)? byCategoryId,
    TResult? Function(List<Product>? list, bool flag)? byChecked,
    TResult? Function(List<Product>? list, bool flag)? byArchived,
  }) {
    return byChecked?.call(list, flag);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<Product>? list, String id)? getOne,
    TResult Function(List<Product>? list, String id)? byCategoryId,
    TResult Function(List<Product>? list, bool flag)? byChecked,
    TResult Function(List<Product>? list, bool flag)? byArchived,
    required TResult orElse(),
  }) {
    if (byChecked != null) {
      return byChecked(list, flag);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetOne value) getOne,
    required TResult Function(_ByCategoryId value) byCategoryId,
    required TResult Function(_ByChecked value) byChecked,
    required TResult Function(_ByArchived value) byArchived,
  }) {
    return byChecked(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetOne value)? getOne,
    TResult? Function(_ByCategoryId value)? byCategoryId,
    TResult? Function(_ByChecked value)? byChecked,
    TResult? Function(_ByArchived value)? byArchived,
  }) {
    return byChecked?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetOne value)? getOne,
    TResult Function(_ByCategoryId value)? byCategoryId,
    TResult Function(_ByChecked value)? byChecked,
    TResult Function(_ByArchived value)? byArchived,
    required TResult orElse(),
  }) {
    if (byChecked != null) {
      return byChecked(this);
    }
    return orElse();
  }
}

abstract class _ByChecked extends ProductFilters {
  factory _ByChecked({final List<Product>? list, required final bool flag}) =
      _$_ByChecked;
  _ByChecked._() : super._();

  @override
  List<Product>? get list;
  bool get flag;
  @override
  @JsonKey(ignore: true)
  _$$_ByCheckedCopyWith<_$_ByChecked> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$_ByArchivedCopyWith<$Res>
    implements $ProductFiltersCopyWith<$Res> {
  factory _$$_ByArchivedCopyWith(
          _$_ByArchived value, $Res Function(_$_ByArchived) then) =
      __$$_ByArchivedCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Product>? list, bool flag});
}

/// @nodoc
class __$$_ByArchivedCopyWithImpl<$Res>
    extends _$ProductFiltersCopyWithImpl<$Res, _$_ByArchived>
    implements _$$_ByArchivedCopyWith<$Res> {
  __$$_ByArchivedCopyWithImpl(
      _$_ByArchived _value, $Res Function(_$_ByArchived) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
    Object? flag = null,
  }) {
    return _then(_$_ByArchived(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<Product>?,
      flag: null == flag
          ? _value.flag
          : flag // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$_ByArchived extends _ByArchived {
  _$_ByArchived({final List<Product>? list, required this.flag})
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
  final bool flag;

  @override
  String toString() {
    return 'ProductFilters.byArchived(list: $list, flag: $flag)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_ByArchived &&
            const DeepCollectionEquality().equals(other._list, _list) &&
            (identical(other.flag, flag) || other.flag == flag));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_list), flag);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_ByArchivedCopyWith<_$_ByArchived> get copyWith =>
      __$$_ByArchivedCopyWithImpl<_$_ByArchived>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<Product>? list, String id) getOne,
    required TResult Function(List<Product>? list, String id) byCategoryId,
    required TResult Function(List<Product>? list, bool flag) byChecked,
    required TResult Function(List<Product>? list, bool flag) byArchived,
  }) {
    return byArchived(list, flag);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<Product>? list, String id)? getOne,
    TResult? Function(List<Product>? list, String id)? byCategoryId,
    TResult? Function(List<Product>? list, bool flag)? byChecked,
    TResult? Function(List<Product>? list, bool flag)? byArchived,
  }) {
    return byArchived?.call(list, flag);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<Product>? list, String id)? getOne,
    TResult Function(List<Product>? list, String id)? byCategoryId,
    TResult Function(List<Product>? list, bool flag)? byChecked,
    TResult Function(List<Product>? list, bool flag)? byArchived,
    required TResult orElse(),
  }) {
    if (byArchived != null) {
      return byArchived(list, flag);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetOne value) getOne,
    required TResult Function(_ByCategoryId value) byCategoryId,
    required TResult Function(_ByChecked value) byChecked,
    required TResult Function(_ByArchived value) byArchived,
  }) {
    return byArchived(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetOne value)? getOne,
    TResult? Function(_ByCategoryId value)? byCategoryId,
    TResult? Function(_ByChecked value)? byChecked,
    TResult? Function(_ByArchived value)? byArchived,
  }) {
    return byArchived?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetOne value)? getOne,
    TResult Function(_ByCategoryId value)? byCategoryId,
    TResult Function(_ByChecked value)? byChecked,
    TResult Function(_ByArchived value)? byArchived,
    required TResult orElse(),
  }) {
    if (byArchived != null) {
      return byArchived(this);
    }
    return orElse();
  }
}

abstract class _ByArchived extends ProductFilters {
  factory _ByArchived({final List<Product>? list, required final bool flag}) =
      _$_ByArchived;
  _ByArchived._() : super._();

  @override
  List<Product>? get list;
  bool get flag;
  @override
  @JsonKey(ignore: true)
  _$$_ByArchivedCopyWith<_$_ByArchived> get copyWith =>
      throw _privateConstructorUsedError;
}
