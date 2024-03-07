import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/infrastructure/storage/firebase_storage/my_firebase_storage_exception.dart';
import 'package:homeasier/src/infrastructure/storage/i_storage.dart';

class MyFirebaseStorage implements IStorage {
  @override
  Future<String> setImage(
    String path,
    File image,
  ) async {
    try {
      final storageRef = FirebaseStorage.instance.ref(path);
      await storageRef.putFile(image);
      return await storageRef.getDownloadURL();
    } on FirebaseException catch (e) {
      throw e.toStorageException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<void> deleteImage(String path) async {
    try {
      final storageRef = FirebaseStorage.instance.ref(path);
      await storageRef.delete();
    } on FirebaseException catch (e) {
      throw e.toStorageException();
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}
