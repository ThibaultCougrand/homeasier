import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

part 'image_picker_exception.freezed.dart';

@freezed
class ImagePickerException extends IAppException with _$ImagePickerException {
  ImagePickerException._();

  factory ImagePickerException.noPhotoTaken() = _NoPhotoTaken;

  factory ImagePickerException.noPhotoPicked() = _NoPhotoPicked;

  @override
  String get message {
    return when(
        noPhotoTaken: () => "Aucune photo n'a été prise.".hardcoded,
        noPhotoPicked: () => "Vous n'avez pas sélectionné de photo.".hardcoded);
  }
}
