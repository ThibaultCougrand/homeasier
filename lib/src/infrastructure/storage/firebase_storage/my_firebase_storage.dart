import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:homeasier/src/infrastructure/storage/i_storage.dart';

class MyFirebaseStorage implements IStorage {
  @override
  Future<void> getImage(String path) {
    // TODO: implement getImage
    throw UnimplementedError();
  }

  @override
  Future<String> setImage(
    String path,
    File image,
  ) async {
    final storageRef = FirebaseStorage.instance.ref(path);
    await storageRef.putFile(image);
    return await storageRef.getDownloadURL();
  }

  @override
  Future<void> deleteImage(String path) {
    // TODO: implement deleteImage
    throw UnimplementedError();
  }
}
