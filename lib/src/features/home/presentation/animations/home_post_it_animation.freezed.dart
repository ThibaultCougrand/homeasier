// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_post_it_animation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$HomePostItAnimationValue {
  bool get isOpen => throw _privateConstructorUsedError;
  double get height => throw _privateConstructorUsedError;
  double get width => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $HomePostItAnimationValueCopyWith<HomePostItAnimationValue> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomePostItAnimationValueCopyWith<$Res> {
  factory $HomePostItAnimationValueCopyWith(HomePostItAnimationValue value,
          $Res Function(HomePostItAnimationValue) then) =
      _$HomePostItAnimationValueCopyWithImpl<$Res, HomePostItAnimationValue>;
  @useResult
  $Res call({bool isOpen, double height, double width});
}

/// @nodoc
class _$HomePostItAnimationValueCopyWithImpl<$Res,
        $Val extends HomePostItAnimationValue>
    implements $HomePostItAnimationValueCopyWith<$Res> {
  _$HomePostItAnimationValueCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isOpen = null,
    Object? height = null,
    Object? width = null,
  }) {
    return _then(_value.copyWith(
      isOpen: null == isOpen
          ? _value.isOpen
          : isOpen // ignore: cast_nullable_to_non_nullable
              as bool,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_HomePostItAnimationValueCopyWith<$Res>
    implements $HomePostItAnimationValueCopyWith<$Res> {
  factory _$$_HomePostItAnimationValueCopyWith(
          _$_HomePostItAnimationValue value,
          $Res Function(_$_HomePostItAnimationValue) then) =
      __$$_HomePostItAnimationValueCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isOpen, double height, double width});
}

/// @nodoc
class __$$_HomePostItAnimationValueCopyWithImpl<$Res>
    extends _$HomePostItAnimationValueCopyWithImpl<$Res,
        _$_HomePostItAnimationValue>
    implements _$$_HomePostItAnimationValueCopyWith<$Res> {
  __$$_HomePostItAnimationValueCopyWithImpl(_$_HomePostItAnimationValue _value,
      $Res Function(_$_HomePostItAnimationValue) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isOpen = null,
    Object? height = null,
    Object? width = null,
  }) {
    return _then(_$_HomePostItAnimationValue(
      isOpen: null == isOpen
          ? _value.isOpen
          : isOpen // ignore: cast_nullable_to_non_nullable
              as bool,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class _$_HomePostItAnimationValue implements _HomePostItAnimationValue {
  _$_HomePostItAnimationValue(
      {required this.isOpen, required this.height, required this.width});

  @override
  final bool isOpen;
  @override
  final double height;
  @override
  final double width;

  @override
  String toString() {
    return 'HomePostItAnimationValue(isOpen: $isOpen, height: $height, width: $width)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_HomePostItAnimationValue &&
            (identical(other.isOpen, isOpen) || other.isOpen == isOpen) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.width, width) || other.width == width));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isOpen, height, width);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_HomePostItAnimationValueCopyWith<_$_HomePostItAnimationValue>
      get copyWith => __$$_HomePostItAnimationValueCopyWithImpl<
          _$_HomePostItAnimationValue>(this, _$identity);
}

abstract class _HomePostItAnimationValue implements HomePostItAnimationValue {
  factory _HomePostItAnimationValue(
      {required final bool isOpen,
      required final double height,
      required final double width}) = _$_HomePostItAnimationValue;

  @override
  bool get isOpen;
  @override
  double get height;
  @override
  double get width;
  @override
  @JsonKey(ignore: true)
  _$$_HomePostItAnimationValueCopyWith<_$_HomePostItAnimationValue>
      get copyWith => throw _privateConstructorUsedError;
}
