import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final ImagePicker _picker = ImagePicker();

  Future<File?> pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 80,
      );
      if (image == null) return null;
      return File(image.path);
    } catch (e) {
      print('DEBUG pickImage Error: $e');
      return null;
    }
  }

  Future<String?> uploadItemImage({
    required String itemId,
    required File imageFile,
  }) async {
    try {
      final ref = _storage.ref().child('item_images').child('$itemId.jpg');
      final uploadTask = await ref.putFile(imageFile);
      final downloadUrl = await uploadTask.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print('DEBUG uploadItemImage Error: $e');
      return null;
    }
  }
}
