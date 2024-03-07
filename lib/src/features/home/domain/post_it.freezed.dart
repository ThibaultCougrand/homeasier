// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'post_it.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PostIt _$PostItFromJson(Map<String, dynamic> json) {
  return _PostIt.fromJson(json);
}

/// @nodoc
mixin _$PostIt {
  String get id => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;
  String get author => throw _privateConstructorUsedError;
  DateTime get lastUpdate => throw _privateConstructorUsedError;
  String get parentId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PostItCopyWith<PostIt> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostItCopyWith<$Res> {
  factory $PostItCopyWith(PostIt value, $Res Function(PostIt) then) =
      _$PostItCopyWithImpl<$Res, PostIt>;
  @useResult
  $Res call(
      {String id,
      String text,
      String author,
      DateTime lastUpdate,
      String parentId});
}

/// @nodoc
class _$PostItCopyWithImpl<$Res, $Val extends PostIt>
    implements $PostItCopyWith<$Res> {
  _$PostItCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? text = null,
    Object? author = null,
    Object? lastUpdate = null,
    Object? parentId = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      author: null == author
          ? _value.author
          : author // ignore: cast_nullable_to_non_nullable
              as String,
      lastUpdate: null == lastUpdate
          ? _value.lastUpdate
          : lastUpdate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      parentId: null == parentId
          ? _value.parentId
          : parentId // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PostItImplCopyWith<$Res> implements $PostItCopyWith<$Res> {
  factory _$$PostItImplCopyWith(
          _$PostItImpl value, $Res Function(_$PostItImpl) then) =
      __$$PostItImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String text,
      String author,
      DateTime lastUpdate,
      String parentId});
}

/// @nodoc
class __$$PostItImplCopyWithImpl<$Res>
    extends _$PostItCopyWithImpl<$Res, _$PostItImpl>
    implements _$$PostItImplCopyWith<$Res> {
  __$$PostItImplCopyWithImpl(
      _$PostItImpl _value, $Res Function(_$PostItImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? text = null,
    Object? author = null,
    Object? lastUpdate = null,
    Object? parentId = null,
  }) {
    return _then(_$PostItImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      author: null == author
          ? _value.author
          : author // ignore: cast_nullable_to_non_nullable
              as String,
      lastUpdate: null == lastUpdate
          ? _value.lastUpdate
          : lastUpdate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      parentId: null == parentId
          ? _value.parentId
          : parentId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PostItImpl implements _PostIt {
  _$PostItImpl(
      {this.id = "",
      required this.text,
      required this.author,
      required this.lastUpdate,
      required this.parentId});

  factory _$PostItImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostItImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  final String text;
  @override
  final String author;
  @override
  final DateTime lastUpdate;
  @override
  final String parentId;

  @override
  String toString() {
    return 'PostIt(id: $id, text: $text, author: $author, lastUpdate: $lastUpdate, parentId: $parentId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostItImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.author, author) || other.author == author) &&
            (identical(other.lastUpdate, lastUpdate) ||
                other.lastUpdate == lastUpdate) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, text, author, lastUpdate, parentId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PostItImplCopyWith<_$PostItImpl> get copyWith =>
      __$$PostItImplCopyWithImpl<_$PostItImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostItImplToJson(
      this,
    );
  }
}

abstract class _PostIt implements PostIt {
  factory _PostIt(
      {final String id,
      required final String text,
      required final String author,
      required final DateTime lastUpdate,
      required final String parentId}) = _$PostItImpl;

  factory _PostIt.fromJson(Map<String, dynamic> json) = _$PostItImpl.fromJson;

  @override
  String get id;
  @override
  String get text;
  @override
  String get author;
  @override
  DateTime get lastUpdate;
  @override
  String get parentId;
  @override
  @JsonKey(ignore: true)
  _$$PostItImplCopyWith<_$PostItImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
