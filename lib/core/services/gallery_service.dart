import 'dart:developer';
import 'package:gal/gal.dart';

class GalleryService {
  /// Save image to device gallery
  /// Uses 'gal' package - much simpler and better maintained!
  Future<bool> saveToGallery(String imagePath) async {
    try {
      log('💾 Saving to gallery: $imagePath');

      // Gal handles permissions automatically!
      await Gal.putImage(imagePath);

      log('✅ Image saved to gallery successfully');
      return true;
    } on GalException catch (e) {
      log('❌ Gallery save error: ${e.type}');

      // Handle specific errors
      switch (e.type) {
        case GalExceptionType.accessDenied:
          log('Permission denied by user');
          break;
        case GalExceptionType.notEnoughSpace:
          log('Not enough storage space');
          break;
        case GalExceptionType.notSupportedFormat:
          log('Image format not supported');
          break;
        case GalExceptionType.unexpected:
          log('Unexpected error occurred');
          break;
      }

      return false;
    } catch (e) {
      log('❌ Unexpected error: $e');
      return false;
    }
  }

  /// Check if gallery access is granted (optional check)
  Future<bool> hasAccess() async {
    try {
      return await Gal.hasAccess();
    } catch (e) {
      log('Error checking access: $e');
      return false;
    }
  }

  /// Request gallery access (optional - Gal does this automatically)
  Future<bool> requestAccess() async {
    try {
      return await Gal.requestAccess();
    } catch (e) {
      log('Error requesting access: $e');
      return false;
    }
  }
}
