import 'dart:io';

class AIGenerationState {
  final bool isGenerating;
  final File? generatedImage;
  final String? generatedImageUrl;
  final String? errorMessage;
  final double progress; // 0.0 to 1.0

  const AIGenerationState({
    this.isGenerating = false,
    this.generatedImage,
    this.generatedImageUrl,
    this.errorMessage,
    this.progress = 0.0,
  });

  AIGenerationState copyWith({
    bool? isGenerating,
    File? generatedImage,
    String? generatedImageUrl,
    String? errorMessage,
    double? progress,
  }) {
    return AIGenerationState(
      isGenerating: isGenerating ?? this.isGenerating,
      generatedImage: generatedImage ?? this.generatedImage,
      generatedImageUrl: generatedImageUrl ?? this.generatedImageUrl,
      errorMessage: errorMessage ?? this.errorMessage,
      progress: progress ?? this.progress,
    );
  }
}
