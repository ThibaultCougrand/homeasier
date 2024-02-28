import 'dart:io';

import 'package:homeasier/src/infrastructure/storage/firebase_storage/my_firebase_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_storage.g.dart';

abstract class IStorage {
  Future<void> getImage(String path);
  Future<String> setImage(String path, File image);
  Future<void> deleteImage(String path);
}

@Riverpod(keepAlive: true)
IStorage storage(StorageRef ref) {
  return MyFirebaseStorage();
}
