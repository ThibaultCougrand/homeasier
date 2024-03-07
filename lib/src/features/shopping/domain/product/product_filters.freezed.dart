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
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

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
abstract class _$$GetOneImplCopyWith<$Res>
    implements $ProductFiltersCopyWith<$Res> {
  factory _$$GetOneImplCopyWith(
          _$GetOneImpl value, $Res Function(_$GetOneImpl) then) =
      __$$GetOneImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Product>? list, String id});
}

/// @nodoc
class __$$GetOneImplCopyWithImpl<$Res>
    extends _$ProductFiltersCopyWithImpl<$Res, _$GetOneImpl>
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
              as List<Product>?,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetOneImpl extends _GetOne {
  _$GetOneImpl({final List<Product>? list, required this.id})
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
      _$GetOneImpl;
  _GetOne._() : super._();

  @override
  List<Product>? get list;
  String get id;
  @override
  @JsonKey(ignore: true)
  _$$GetOneImplCopyWith<_$GetOneImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ByCategoryIdImplCopyWith<$Res>
    implements $ProductFiltersCopyWith<$Res> {
  factory _$$ByCategoryIdImplCopyWith(
          _$ByCategoryIdImpl value, $Res Function(_$ByCategoryIdImpl) then) =
      __$$ByCategoryIdImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Product>? list, String id});
}

/// @nodoc
class __$$ByCategoryIdImplCopyWithImpl<$Res>
    extends _$ProductFiltersCopyWithImpl<$Res, _$ByCategoryIdImpl>
    implements _$$ByCategoryIdImplCopyWith<$Res> {
  __$$ByCategoryIdImplCopyWithImpl(
      _$ByCategoryIdImpl _value, $Res Function(_$ByCategoryIdImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
    Object? id = null,
  }) {
    return _then(_$ByCategoryIdImpl(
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

class _$ByCategoryIdImpl extends _ByCategoryId {
  _$ByCategoryIdImpl({final List<Product>? list, required this.id})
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
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ByCategoryIdImpl &&
            const DeepCollectionEquality().equals(other._list, _list) &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list), id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ByCategoryIdImplCopyWith<_$ByCategoryIdImpl> get copyWith =>
      __$$ByCategoryIdImplCopyWithImpl<_$ByCategoryIdImpl>(this, _$identity);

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
      _$ByCategoryIdImpl;
  _ByCategoryId._() : super._();

  @override
  List<Product>? get list;
  String get id;
  @override
  @JsonKey(ignore: true)
  _$$ByCategoryIdImplCopyWith<_$ByCategoryIdImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ByCheckedImplCopyWith<$Res>
    implements $ProductFiltersCopyWith<$Res> {
  factory _$$ByCheckedImplCopyWith(
          _$ByCheckedImpl value, $Res Function(_$ByCheckedImpl) then) =
      __$$ByCheckedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Product>? list, bool flag});
}

/// @nodoc
class __$$ByCheckedImplCopyWithImpl<$Res>
    extends _$ProductFiltersCopyWithImpl<$Res, _$ByCheckedImpl>
    implements _$$ByCheckedImplCopyWith<$Res> {
  __$$ByCheckedImplCopyWithImpl(
      _$ByCheckedImpl _value, $Res Function(_$ByCheckedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
    Object? flag = null,
  }) {
    return _then(_$ByCheckedImpl(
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

class _$ByCheckedImpl extends _ByChecked {
  _$ByCheckedImpl({final List<Product>? list, required this.flag})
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
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ByCheckedImpl &&
            const DeepCollectionEquality().equals(other._list, _list) &&
            (identical(other.flag, flag) || other.flag == flag));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_list), flag);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ByCheckedImplCopyWith<_$ByCheckedImpl> get copyWith =>
      __$$ByCheckedImplCopyWithImpl<_$ByCheckedImpl>(this, _$identity);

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
      _$ByCheckedImpl;
  _ByChecked._() : super._();

  @override
  List<Product>? get list;
  bool get flag;
  @override
  @JsonKey(ignore: true)
  _$$ByCheckedImplCopyWith<_$ByCheckedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ByArchivedImplCopyWith<$Res>
    implements $ProductFiltersCopyWith<$Res> {
  factory _$$ByArchivedImplCopyWith(
          _$ByArchivedImpl value, $Res Function(_$ByArchivedImpl) then) =
      __$$ByArchivedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Product>? list, bool flag});
}

/// @nodoc
class __$$ByArchivedImplCopyWithImpl<$Res>
    extends _$ProductFiltersCopyWithImpl<$Res, _$ByArchivedImpl>
    implements _$$ByArchivedImplCopyWith<$Res> {
  __$$ByArchivedImplCopyWithImpl(
      _$ByArchivedImpl _value, $Res Function(_$ByArchivedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
    Object? flag = null,
  }) {
    return _then(_$ByArchivedImpl(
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

class _$ByArchivedImpl extends _ByArchived {
  _$ByArchivedImpl({final List<Product>? list, required this.flag})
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
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ByArchivedImpl &&
            const DeepCollectionEquality().equals(other._list, _list) &&
            (identical(other.flag, flag) || other.flag == flag));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_list), flag);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ByArchivedImplCopyWith<_$ByArchivedImpl> get copyWith =>
      __$$ByArchivedImplCopyWithImpl<_$ByArchivedImpl>(this, _$identity);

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
      _$ByArchivedImpl;
  _ByArchived._() : super._();

  @override
  List<Product>? get list;
  bool get flag;
  @override
  @JsonKey(ignore: true)
  _$$ByArchivedImplCopyWith<_$ByArchivedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
