import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
import 'dart:io';

part 'image_upload_state.freezed.dart';

@freezed
class ImageUploadState with _$ImageUploadState {
  const factory ImageUploadState({
    File? selectedImage,
    @Default(false) bool isUploading,
    String? uploadedImageUrl,
    String? errorMessage,
    @Default(false) bool uploadSuccess,
  }) = _ImageUploadState;
}
