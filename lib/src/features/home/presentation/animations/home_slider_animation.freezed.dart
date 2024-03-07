// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_slider_animation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$HomeSliderAnimationValue {
  bool get isOpen => throw _privateConstructorUsedError;
  double get rotation => throw _privateConstructorUsedError;
  double get left => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $HomeSliderAnimationValueCopyWith<HomeSliderAnimationValue> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeSliderAnimationValueCopyWith<$Res> {
  factory $HomeSliderAnimationValueCopyWith(HomeSliderAnimationValue value,
          $Res Function(HomeSliderAnimationValue) then) =
      _$HomeSliderAnimationValueCopyWithImpl<$Res, HomeSliderAnimationValue>;
  @useResult
  $Res call({bool isOpen, double rotation, double left});
}

/// @nodoc
class _$HomeSliderAnimationValueCopyWithImpl<$Res,
        $Val extends HomeSliderAnimationValue>
    implements $HomeSliderAnimationValueCopyWith<$Res> {
  _$HomeSliderAnimationValueCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isOpen = null,
    Object? rotation = null,
    Object? left = null,
  }) {
    return _then(_value.copyWith(
      isOpen: null == isOpen
          ? _value.isOpen
          : isOpen // ignore: cast_nullable_to_non_nullable
              as bool,
      rotation: null == rotation
          ? _value.rotation
          : rotation // ignore: cast_nullable_to_non_nullable
              as double,
      left: null == left
          ? _value.left
          : left // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HomeSliderAnimationValueImplCopyWith<$Res>
    implements $HomeSliderAnimationValueCopyWith<$Res> {
  factory _$$HomeSliderAnimationValueImplCopyWith(
          _$HomeSliderAnimationValueImpl value,
          $Res Function(_$HomeSliderAnimationValueImpl) then) =
      __$$HomeSliderAnimationValueImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isOpen, double rotation, double left});
}

/// @nodoc
class __$$HomeSliderAnimationValueImplCopyWithImpl<$Res>
    extends _$HomeSliderAnimationValueCopyWithImpl<$Res,
        _$HomeSliderAnimationValueImpl>
    implements _$$HomeSliderAnimationValueImplCopyWith<$Res> {
  __$$HomeSliderAnimationValueImplCopyWithImpl(
      _$HomeSliderAnimationValueImpl _value,
      $Res Function(_$HomeSliderAnimationValueImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isOpen = null,
    Object? rotation = null,
    Object? left = null,
  }) {
    return _then(_$HomeSliderAnimationValueImpl(
      isOpen: null == isOpen
          ? _value.isOpen
          : isOpen // ignore: cast_nullable_to_non_nullable
              as bool,
      rotation: null == rotation
          ? _value.rotation
          : rotation // ignore: cast_nullable_to_non_nullable
              as double,
      left: null == left
          ? _value.left
          : left // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class _$HomeSliderAnimationValueImpl implements _HomeSliderAnimationValue {
  _$HomeSliderAnimationValueImpl(
      {required this.isOpen, required this.rotation, required this.left});

  @override
  final bool isOpen;
  @override
  final double rotation;
  @override
  final double left;

  @override
  String toString() {
    return 'HomeSliderAnimationValue(isOpen: $isOpen, rotation: $rotation, left: $left)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeSliderAnimationValueImpl &&
            (identical(other.isOpen, isOpen) || other.isOpen == isOpen) &&
            (identical(other.rotation, rotation) ||
                other.rotation == rotation) &&
            (identical(other.left, left) || other.left == left));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isOpen, rotation, left);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeSliderAnimationValueImplCopyWith<_$HomeSliderAnimationValueImpl>
      get copyWith => __$$HomeSliderAnimationValueImplCopyWithImpl<
          _$HomeSliderAnimationValueImpl>(this, _$identity);
}

abstract class _HomeSliderAnimationValue implements HomeSliderAnimationValue {
  factory _HomeSliderAnimationValue(
      {required final bool isOpen,
      required final double rotation,
      required final double left}) = _$HomeSliderAnimationValueImpl;

  @override
  bool get isOpen;
  @override
  double get rotation;
  @override
  double get left;
  @override
  @JsonKey(ignore: true)
  _$$HomeSliderAnimationValueImplCopyWith<_$HomeSliderAnimationValueImpl>
      get copyWith => throw _privateConstructorUsedError;
}
