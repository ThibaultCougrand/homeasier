// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shopping_list_input_animation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ShoppingListInputAnimationValue {
  bool get isOpened => throw _privateConstructorUsedError;
  Duration get duration => throw _privateConstructorUsedError;
  Color get overlayColor => throw _privateConstructorUsedError;
  double get overlaySize => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ShoppingListInputAnimationValueCopyWith<ShoppingListInputAnimationValue>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingListInputAnimationValueCopyWith<$Res> {
  factory $ShoppingListInputAnimationValueCopyWith(
          ShoppingListInputAnimationValue value,
          $Res Function(ShoppingListInputAnimationValue) then) =
      _$ShoppingListInputAnimationValueCopyWithImpl<$Res,
          ShoppingListInputAnimationValue>;
  @useResult
  $Res call(
      {bool isOpened,
      Duration duration,
      Color overlayColor,
      double overlaySize});
}

/// @nodoc
class _$ShoppingListInputAnimationValueCopyWithImpl<$Res,
        $Val extends ShoppingListInputAnimationValue>
    implements $ShoppingListInputAnimationValueCopyWith<$Res> {
  _$ShoppingListInputAnimationValueCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isOpened = null,
    Object? duration = null,
    Object? overlayColor = null,
    Object? overlaySize = null,
  }) {
    return _then(_value.copyWith(
      isOpened: null == isOpened
          ? _value.isOpened
          : isOpened // ignore: cast_nullable_to_non_nullable
              as bool,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration,
      overlayColor: null == overlayColor
          ? _value.overlayColor
          : overlayColor // ignore: cast_nullable_to_non_nullable
              as Color,
      overlaySize: null == overlaySize
          ? _value.overlaySize
          : overlaySize // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ShoppingListInputAnimationValueImplCopyWith<$Res>
    implements $ShoppingListInputAnimationValueCopyWith<$Res> {
  factory _$$ShoppingListInputAnimationValueImplCopyWith(
          _$ShoppingListInputAnimationValueImpl value,
          $Res Function(_$ShoppingListInputAnimationValueImpl) then) =
      __$$ShoppingListInputAnimationValueImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isOpened,
      Duration duration,
      Color overlayColor,
      double overlaySize});
}

/// @nodoc
class __$$ShoppingListInputAnimationValueImplCopyWithImpl<$Res>
    extends _$ShoppingListInputAnimationValueCopyWithImpl<$Res,
        _$ShoppingListInputAnimationValueImpl>
    implements _$$ShoppingListInputAnimationValueImplCopyWith<$Res> {
  __$$ShoppingListInputAnimationValueImplCopyWithImpl(
      _$ShoppingListInputAnimationValueImpl _value,
      $Res Function(_$ShoppingListInputAnimationValueImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isOpened = null,
    Object? duration = null,
    Object? overlayColor = null,
    Object? overlaySize = null,
  }) {
    return _then(_$ShoppingListInputAnimationValueImpl(
      isOpened: null == isOpened
          ? _value.isOpened
          : isOpened // ignore: cast_nullable_to_non_nullable
              as bool,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration,
      overlayColor: null == overlayColor
          ? _value.overlayColor
          : overlayColor // ignore: cast_nullable_to_non_nullable
              as Color,
      overlaySize: null == overlaySize
          ? _value.overlaySize
          : overlaySize // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class _$ShoppingListInputAnimationValueImpl
    implements _ShoppingListInputAnimationValue {
  _$ShoppingListInputAnimationValueImpl(
      {required this.isOpened,
      this.duration = const Duration(milliseconds: 500),
      required this.overlayColor,
      required this.overlaySize});

  @override
  final bool isOpened;
  @override
  @JsonKey()
  final Duration duration;
  @override
  final Color overlayColor;
  @override
  final double overlaySize;

  @override
  String toString() {
    return 'ShoppingListInputAnimationValue(isOpened: $isOpened, duration: $duration, overlayColor: $overlayColor, overlaySize: $overlaySize)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingListInputAnimationValueImpl &&
            (identical(other.isOpened, isOpened) ||
                other.isOpened == isOpened) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.overlayColor, overlayColor) ||
                other.overlayColor == overlayColor) &&
            (identical(other.overlaySize, overlaySize) ||
                other.overlaySize == overlaySize));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, isOpened, duration, overlayColor, overlaySize);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingListInputAnimationValueImplCopyWith<
          _$ShoppingListInputAnimationValueImpl>
      get copyWith => __$$ShoppingListInputAnimationValueImplCopyWithImpl<
          _$ShoppingListInputAnimationValueImpl>(this, _$identity);
}

abstract class _ShoppingListInputAnimationValue
    implements ShoppingListInputAnimationValue {
  factory _ShoppingListInputAnimationValue(
          {required final bool isOpened,
          final Duration duration,
          required final Color overlayColor,
          required final double overlaySize}) =
      _$ShoppingListInputAnimationValueImpl;

  @override
  bool get isOpened;
  @override
  Duration get duration;
  @override
  Color get overlayColor;
  @override
  double get overlaySize;
  @override
  @JsonKey(ignore: true)
  _$$ShoppingListInputAnimationValueImplCopyWith<
          _$ShoppingListInputAnimationValueImpl>
      get copyWith => throw _privateConstructorUsedError;
}
