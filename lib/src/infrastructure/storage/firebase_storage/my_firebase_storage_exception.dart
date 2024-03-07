import 'package:firebase_storage/firebase_storage.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/exceptions/storage_exception.dart';

extension MyFirebaseStorageException on FirebaseException {
  /// Méthode pour convertir une Exception Firebase en AppException
  IAppException toStorageException() {
    switch (code) {
      case "unauthorized":
        return StorageException.unauthorized();

      case "unauthenticated":
        return StorageException.unauthenticated();

      default:
        return AppException.unknownError();
    }
  }
}
