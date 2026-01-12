import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:what_if/domain/entities/meal_model.dart';

part 'meal_generation_state.freezed.dart';

@freezed
class MealGenerationState with _$MealGenerationState {
  const factory MealGenerationState({
    @Default(false) bool isGenerating,
    @Default([]) List<MealSuggestion> generatedMeals,
    @Default('') String rawMealResponse,
    @Default('') String errorMessage,
    @Default(0.0) double progress,
    @Default([]) List<String> ingredients,
  }) = _MealGenerationState;
}
