import 'package:freezed_annotation/freezed_annotation.dart';

part 'meal_model.freezed.dart';

@freezed
class MealSuggestion with _$MealSuggestion {
  const factory MealSuggestion({
    required String mealName,
    required List<String> ingredients,
    required String instructions,
    required String nutrition,
    required String healthBenefits,
  }) = _MealSuggestion;
}

@freezed
class ParsedMealResponse with _$ParsedMealResponse {
  const factory ParsedMealResponse({
    required List<MealSuggestion> meals,
    required String rawResponse,
  }) = _ParsedMealResponse;
}
