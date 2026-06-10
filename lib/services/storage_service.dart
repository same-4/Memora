import 'dart:io';

class StorageService {
  Future<String> uploadImage(
    File image,
    String imageId,
  ) async {
    return image.path;
  }

  Future<void> deleteImage(
    String imageId,
  ) async {}
}