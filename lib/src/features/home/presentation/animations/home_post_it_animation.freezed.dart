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
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$HomePostItContainerAnimationValue {
  bool get onTransit => throw _privateConstructorUsedError;
  bool get isOpen => throw _privateConstructorUsedError;
  double get height => throw _privateConstructorUsedError;
  double get width => throw _privateConstructorUsedError;
  Duration get duration => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $HomePostItContainerAnimationValueCopyWith<HomePostItContainerAnimationValue>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomePostItContainerAnimationValueCopyWith<$Res> {
  factory $HomePostItContainerAnimationValueCopyWith(
          HomePostItContainerAnimationValue value,
          $Res Function(HomePostItContainerAnimationValue) then) =
      _$HomePostItContainerAnimationValueCopyWithImpl<$Res,
          HomePostItContainerAnimationValue>;
  @useResult
  $Res call(
      {bool onTransit,
      bool isOpen,
      double height,
      double width,
      Duration duration});
}

/// @nodoc
class _$HomePostItContainerAnimationValueCopyWithImpl<$Res,
        $Val extends HomePostItContainerAnimationValue>
    implements $HomePostItContainerAnimationValueCopyWith<$Res> {
  _$HomePostItContainerAnimationValueCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? onTransit = null,
    Object? isOpen = null,
    Object? height = null,
    Object? width = null,
    Object? duration = null,
  }) {
    return _then(_value.copyWith(
      onTransit: null == onTransit
          ? _value.onTransit
          : onTransit // ignore: cast_nullable_to_non_nullable
              as bool,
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
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HomePostItContainerAnimationValueImplCopyWith<$Res>
    implements $HomePostItContainerAnimationValueCopyWith<$Res> {
  factory _$$HomePostItContainerAnimationValueImplCopyWith(
          _$HomePostItContainerAnimationValueImpl value,
          $Res Function(_$HomePostItContainerAnimationValueImpl) then) =
      __$$HomePostItContainerAnimationValueImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool onTransit,
      bool isOpen,
      double height,
      double width,
      Duration duration});
}

/// @nodoc
class __$$HomePostItContainerAnimationValueImplCopyWithImpl<$Res>
    extends _$HomePostItContainerAnimationValueCopyWithImpl<$Res,
        _$HomePostItContainerAnimationValueImpl>
    implements _$$HomePostItContainerAnimationValueImplCopyWith<$Res> {
  __$$HomePostItContainerAnimationValueImplCopyWithImpl(
      _$HomePostItContainerAnimationValueImpl _value,
      $Res Function(_$HomePostItContainerAnimationValueImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? onTransit = null,
    Object? isOpen = null,
    Object? height = null,
    Object? width = null,
    Object? duration = null,
  }) {
    return _then(_$HomePostItContainerAnimationValueImpl(
      onTransit: null == onTransit
          ? _value.onTransit
          : onTransit // ignore: cast_nullable_to_non_nullable
              as bool,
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
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration,
    ));
  }
}

/// @nodoc

class _$HomePostItContainerAnimationValueImpl
    implements _HomePostItContainerAnimationValue {
  _$HomePostItContainerAnimationValueImpl(
      {required this.onTransit,
      required this.isOpen,
      required this.height,
      required this.width,
      this.duration = const Duration(milliseconds: 300)});

  @override
  final bool onTransit;
  @override
  final bool isOpen;
  @override
  final double height;
  @override
  final double width;
  @override
  @JsonKey()
  final Duration duration;

  @override
  String toString() {
    return 'HomePostItContainerAnimationValue(onTransit: $onTransit, isOpen: $isOpen, height: $height, width: $width, duration: $duration)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomePostItContainerAnimationValueImpl &&
            (identical(other.onTransit, onTransit) ||
                other.onTransit == onTransit) &&
            (identical(other.isOpen, isOpen) || other.isOpen == isOpen) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.duration, duration) ||
                other.duration == duration));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, onTransit, isOpen, height, width, duration);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HomePostItContainerAnimationValueImplCopyWith<
          _$HomePostItContainerAnimationValueImpl>
      get copyWith => __$$HomePostItContainerAnimationValueImplCopyWithImpl<
          _$HomePostItContainerAnimationValueImpl>(this, _$identity);
}

abstract class _HomePostItContainerAnimationValue
    implements HomePostItContainerAnimationValue {
  factory _HomePostItContainerAnimationValue(
      {required final bool onTransit,
      required final bool isOpen,
      required final double height,
      required final double width,
      final Duration duration}) = _$HomePostItContainerAnimationValueImpl;

  @override
  bool get onTransit;
  @override
  bool get isOpen;
  @override
  double get height;
  @override
  double get width;
  @override
  Duration get duration;
  @override
  @JsonKey(ignore: true)
  _$$HomePostItContainerAnimationValueImplCopyWith<
          _$HomePostItContainerAnimationValueImpl>
      get copyWith => throw _privateConstructorUsedError;
}
