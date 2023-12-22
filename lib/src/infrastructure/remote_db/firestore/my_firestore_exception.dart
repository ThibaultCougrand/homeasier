import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/exceptions/remote_db_exception.dart';

extension MyFirestoreException on FirebaseException {
  /// Méthode pour convertir une Exception FirebaseAuth en AppException
  IAppException toRemoteDbException() {
    switch (code) {
      case 'permission-denied':
        return RemoteDbException.permissionDenied();

      case 'unauthenticated':
        return RemoteDbException.unauthenticated();

      default:
        return AppException.unknownError();
    }
  }
}
