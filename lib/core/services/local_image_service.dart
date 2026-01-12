// lib/core/services/local_image_service.dart

import 'dart:developer';
import 'dart:io';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

class LocalImageService {
  static const String _boxName = 'images';
  static const String _dirName = 'what_if_images';

  Future<String?> saveImage(String filePath) async {
    try {
      final box = Hive.box(_boxName);
      final appDir = await getApplicationDocumentsDirectory();
      final imageDir = Directory(path.join(appDir.path, _dirName));
      if (!await imageDir.exists()) await imageDir.create(recursive: true);

      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = '$timestamp${path.extension(filePath)}';
      final newPath = path.join(imageDir.path, fileName);

      // Copy file to local dir
      await File(filePath).copy(newPath);

      // Save metadata to Hive (key = filename, value = path)
      await box.put(fileName, newPath);

      log('✅ Saved locally: $newPath');
      return newPath; // Return local path for AI use
    } catch (e) {
      log('❌ Local save error: $e');
      return null;
    }
  }

  Future<List<String>> getAllImages() async {
    final box = Hive.box(_boxName);
    return box.values.cast<String>().toList();
  }

  Future<void> deleteImage(String fileName) async {
    final box = Hive.box(_boxName);
    final path = box.get(fileName);
    if (path != null) {
      await File(path).delete();
      await box.delete(fileName);
    }
  }
}
