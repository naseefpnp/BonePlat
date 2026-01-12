// lib/core/di/providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:what_if/presentation/healthy_meal/provider/meal_generation_notifier.dart';
import 'package:what_if/presentation/healthy_meal/state/meal_generation_state.dart';
import 'package:what_if/presentation/image_generation/provider/ai_generation_notifier.dart';

import 'package:what_if/presentation/image_generation/provider/image_upload_notifier.dart';
import 'package:what_if/presentation/image_generation/state/ai_generation_state.dart';

final mealGenerationProvider =
    StateNotifierProvider<MealGenerationNotifier, MealGenerationState>((ref) {
  return MealGenerationNotifier();
});
final imageUploadNotifierProvider =
    StateNotifierProvider<ImageUploadNotifier, ImageUploadState>((ref) {
  return ImageUploadNotifier();
});
final aiGenerationNotifierProvider =
    StateNotifierProvider<AIGenerationNotifier, AIGenerationState>((ref) {
  return AIGenerationNotifier();
});
