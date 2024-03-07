import 'dart:io';
import 'dart:typed_data';

class ImagePicked {
  ImagePicked({
    required this.file,
    required this.fileBytes,
    required this.extention,
  });

  final File file;
  final Uint8List fileBytes;
  final String extention;
}
