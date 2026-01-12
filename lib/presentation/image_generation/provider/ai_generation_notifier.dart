import 'dart:developer';
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:what_if/core/services/replicate_ai_service.dart';
import 'package:what_if/presentation/image_generation/state/ai_generation_state.dart';

class AIGenerationNotifier extends StateNotifier<AIGenerationState> {
  final ReplicateAIService _aiService = ReplicateAIService();

  AIGenerationNotifier() : super(const AIGenerationState());

  /// Generate AI image from uploaded image + prompt
  Future<void> generateImage({
    required String imagePath,
    required String prompt,
  }) async {
    // Validation
    if (prompt.trim().isEmpty) {
      state = state.copyWith(
        errorMessage: 'Please enter a prompt',
      );
      return;
    }

    try {
      // Start generation
      state = state.copyWith(
        isGenerating: true,
        errorMessage: null,
        progress: 0.1,
      );

      log('🎨 Starting AI generation...');
      log('📷 Image: $imagePath');
      log('✍️ Prompt: $prompt');

      // Update progress - uploading
      state = state.copyWith(progress: 0.3);

      // Generate image
      final generatedUrl = await _aiService.generateImageFromPrompt(
        imagePath: imagePath,
        prompt: prompt,
        strength: 0.8, // 80% transformation
      );

      if (generatedUrl == null) {
        state = state.copyWith(
          isGenerating: false,
          errorMessage: 'Failed to generate image. Please try again.',
          progress: 0.0,
        );
        return;
      }

      // Update progress - downloading
      state = state.copyWith(progress: 0.7);

      // Download generated image
      final localPath = await _aiService.downloadGeneratedImage(generatedUrl);

      if (localPath == null) {
        state = state.copyWith(
          isGenerating: false,
          errorMessage: 'Failed to download generated image.',
          progress: 0.0,
        );
        return;
      }

      // Success!
      state = state.copyWith(
        isGenerating: false,
        generatedImage: File(localPath),
        generatedImageUrl: generatedUrl,
        progress: 1.0,
        errorMessage: null,
      );

      log('✅ Generation complete!');
    } catch (e) {
      log('❌ Generation error: $e');
      state = state.copyWith(
        isGenerating: false,
        errorMessage: 'An error occurred: $e',
        progress: 0.0,
      );
    }
  }

  /// Clear generated result
  void clearResult() {
    state = const AIGenerationState();
  }

  /// Retry generation
  Future<void> retry({
    required String imagePath,
    required String prompt,
  }) async {
    clearResult();
    await generateImage(imagePath: imagePath, prompt: prompt);
  }
}
