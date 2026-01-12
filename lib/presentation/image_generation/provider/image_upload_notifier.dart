// lib/presentation/home/provider/image_upload_notifier.dart

import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:what_if/core/services/local_image_service.dart';

class ImageUploadState {
  final File? selectedImage;
  final bool isUploading;
  final String? uploadedUrl; // ← Now stores public URL
  final String? errorMessage;
  final bool uploadSuccess;

  const ImageUploadState({
    this.selectedImage,
    this.isUploading = false,
    this.uploadedUrl,
    this.errorMessage,
    this.uploadSuccess = false,
  });

  ImageUploadState copyWith({
    File? selectedImage,
    bool? isUploading,
    String? uploadedUrl,
    String? errorMessage,
    bool? uploadSuccess,
    bool clearSelectedImage = false,
    bool clearUploadedUrl = false,
    bool clearErrorMessage = false,
  }) {
    return ImageUploadState(
      selectedImage:
          clearSelectedImage ? null : (selectedImage ?? this.selectedImage),
      isUploading: isUploading ?? this.isUploading,
      uploadedUrl: clearUploadedUrl ? null : (uploadedUrl ?? this.uploadedUrl),
      errorMessage:
          clearErrorMessage ? null : (errorMessage ?? this.errorMessage),
      uploadSuccess: uploadSuccess ?? this.uploadSuccess,
    );
  }
}

class ImageUploadNotifier extends StateNotifier<ImageUploadState> {
  final ImagePicker _picker = ImagePicker();
  final _localService = LocalImageService();

  ImageUploadNotifier() : super(const ImageUploadState());

  Future<void> pickImageFromCamera() async => _pick(ImageSource.camera);
  Future<void> pickImageFromGallery() async => _pick(ImageSource.gallery);

  Future<void> _pick(ImageSource source) async {
    try {
      final picked = await _picker.pickImage(source: source, imageQuality: 85);
      if (picked != null) {
        state = state.copyWith(
          selectedImage: File(picked.path),
          clearErrorMessage: true,
          uploadSuccess: false,
          clearUploadedUrl: true,
        );
      }
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to pick image');
    }
  }

  Future<void> uploadImage() async {
    if (state.selectedImage == null) return;

    state = state.copyWith(isUploading: true, clearErrorMessage: true);

    final localPath = await _localService.saveImage(state.selectedImage!.path);

    if (localPath != null) {
      state = state.copyWith(
        isUploading: false,
        uploadedUrl: localPath, // Local path instead of URL
        uploadSuccess: true,
      );
    } else {
      state = state.copyWith(
        isUploading: false,
        errorMessage: 'Save failed. Try again.',
        uploadSuccess: false,
      );
    }
  }

  void removeImage() {
    state = state.copyWith(
      clearSelectedImage: true,
      clearUploadedUrl: true,
      uploadSuccess: false,
      clearErrorMessage: true,
    );
  }
}
