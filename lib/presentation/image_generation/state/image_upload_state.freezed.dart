// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_upload_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ImageUploadState {
  File? get selectedImage => throw _privateConstructorUsedError;
  bool get isUploading => throw _privateConstructorUsedError;
  String? get uploadedImageUrl => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  bool get uploadSuccess => throw _privateConstructorUsedError;

  /// Create a copy of ImageUploadState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImageUploadStateCopyWith<ImageUploadState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImageUploadStateCopyWith<$Res> {
  factory $ImageUploadStateCopyWith(
          ImageUploadState value, $Res Function(ImageUploadState) then) =
      _$ImageUploadStateCopyWithImpl<$Res, ImageUploadState>;
  @useResult
  $Res call(
      {File? selectedImage,
      bool isUploading,
      String? uploadedImageUrl,
      String? errorMessage,
      bool uploadSuccess});
}

/// @nodoc
class _$ImageUploadStateCopyWithImpl<$Res, $Val extends ImageUploadState>
    implements $ImageUploadStateCopyWith<$Res> {
  _$ImageUploadStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImageUploadState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedImage = freezed,
    Object? isUploading = null,
    Object? uploadedImageUrl = freezed,
    Object? errorMessage = freezed,
    Object? uploadSuccess = null,
  }) {
    return _then(_value.copyWith(
      selectedImage: freezed == selectedImage
          ? _value.selectedImage
          : selectedImage // ignore: cast_nullable_to_non_nullable
              as File?,
      isUploading: null == isUploading
          ? _value.isUploading
          : isUploading // ignore: cast_nullable_to_non_nullable
              as bool,
      uploadedImageUrl: freezed == uploadedImageUrl
          ? _value.uploadedImageUrl
          : uploadedImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      uploadSuccess: null == uploadSuccess
          ? _value.uploadSuccess
          : uploadSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ImageUploadStateImplCopyWith<$Res>
    implements $ImageUploadStateCopyWith<$Res> {
  factory _$$ImageUploadStateImplCopyWith(_$ImageUploadStateImpl value,
          $Res Function(_$ImageUploadStateImpl) then) =
      __$$ImageUploadStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {File? selectedImage,
      bool isUploading,
      String? uploadedImageUrl,
      String? errorMessage,
      bool uploadSuccess});
}

/// @nodoc
class __$$ImageUploadStateImplCopyWithImpl<$Res>
    extends _$ImageUploadStateCopyWithImpl<$Res, _$ImageUploadStateImpl>
    implements _$$ImageUploadStateImplCopyWith<$Res> {
  __$$ImageUploadStateImplCopyWithImpl(_$ImageUploadStateImpl _value,
      $Res Function(_$ImageUploadStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ImageUploadState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedImage = freezed,
    Object? isUploading = null,
    Object? uploadedImageUrl = freezed,
    Object? errorMessage = freezed,
    Object? uploadSuccess = null,
  }) {
    return _then(_$ImageUploadStateImpl(
      selectedImage: freezed == selectedImage
          ? _value.selectedImage
          : selectedImage // ignore: cast_nullable_to_non_nullable
              as File?,
      isUploading: null == isUploading
          ? _value.isUploading
          : isUploading // ignore: cast_nullable_to_non_nullable
              as bool,
      uploadedImageUrl: freezed == uploadedImageUrl
          ? _value.uploadedImageUrl
          : uploadedImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      uploadSuccess: null == uploadSuccess
          ? _value.uploadSuccess
          : uploadSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$ImageUploadStateImpl
    with DiagnosticableTreeMixin
    implements _ImageUploadState {
  const _$ImageUploadStateImpl(
      {this.selectedImage,
      this.isUploading = false,
      this.uploadedImageUrl,
      this.errorMessage,
      this.uploadSuccess = false});

  @override
  final File? selectedImage;
  @override
  @JsonKey()
  final bool isUploading;
  @override
  final String? uploadedImageUrl;
  @override
  final String? errorMessage;
  @override
  @JsonKey()
  final bool uploadSuccess;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ImageUploadState(selectedImage: $selectedImage, isUploading: $isUploading, uploadedImageUrl: $uploadedImageUrl, errorMessage: $errorMessage, uploadSuccess: $uploadSuccess)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ImageUploadState'))
      ..add(DiagnosticsProperty('selectedImage', selectedImage))
      ..add(DiagnosticsProperty('isUploading', isUploading))
      ..add(DiagnosticsProperty('uploadedImageUrl', uploadedImageUrl))
      ..add(DiagnosticsProperty('errorMessage', errorMessage))
      ..add(DiagnosticsProperty('uploadSuccess', uploadSuccess));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImageUploadStateImpl &&
            (identical(other.selectedImage, selectedImage) ||
                other.selectedImage == selectedImage) &&
            (identical(other.isUploading, isUploading) ||
                other.isUploading == isUploading) &&
            (identical(other.uploadedImageUrl, uploadedImageUrl) ||
                other.uploadedImageUrl == uploadedImageUrl) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.uploadSuccess, uploadSuccess) ||
                other.uploadSuccess == uploadSuccess));
  }

  @override
  int get hashCode => Object.hash(runtimeType, selectedImage, isUploading,
      uploadedImageUrl, errorMessage, uploadSuccess);

  /// Create a copy of ImageUploadState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImageUploadStateImplCopyWith<_$ImageUploadStateImpl> get copyWith =>
      __$$ImageUploadStateImplCopyWithImpl<_$ImageUploadStateImpl>(
          this, _$identity);
}

abstract class _ImageUploadState implements ImageUploadState {
  const factory _ImageUploadState(
      {final File? selectedImage,
      final bool isUploading,
      final String? uploadedImageUrl,
      final String? errorMessage,
      final bool uploadSuccess}) = _$ImageUploadStateImpl;

  @override
  File? get selectedImage;
  @override
  bool get isUploading;
  @override
  String? get uploadedImageUrl;
  @override
  String? get errorMessage;
  @override
  bool get uploadSuccess;

  /// Create a copy of ImageUploadState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImageUploadStateImplCopyWith<_$ImageUploadStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
