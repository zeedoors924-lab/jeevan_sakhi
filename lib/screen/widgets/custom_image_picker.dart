import 'dart:io';
import 'package:image_picker/image_picker.dart';

class CustomImagePicker {
  static final ImagePicker _picker = ImagePicker();

  static Future<File?> pickImage({bool fromCamera = false}) async {
    final XFile? file = await _picker.pickImage(
      source: fromCamera ? ImageSource.camera : ImageSource.gallery,
      imageQuality: 80,
    );

    if (file == null) return null;

    return File(file.path);
  }
}
