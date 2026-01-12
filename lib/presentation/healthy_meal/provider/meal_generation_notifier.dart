import 'dart:developer';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:what_if/core/services/firebase_ai_service.dart';
import 'package:what_if/presentation/healthy_meal/state/meal_generation_state.dart';

class MealGenerationNotifier extends StateNotifier<MealGenerationState> {
  final FirebaseAiService _aiService = FirebaseAiService();

  MealGenerationNotifier() : super(const MealGenerationState());

  void addIngredient(String ingredient) {
    if (ingredient.trim().isEmpty) return;
    if (state.ingredients.contains(ingredient.trim())) return;
    state = state.copyWith(
      ingredients: [...state.ingredients, ingredient.trim()],
    );
  }

  void removeIngredient(String ingredient) {
    state = state.copyWith(
      ingredients: state.ingredients.where((i) => i != ingredient).toList(),
    );
  }

  void clearIngredients() {
    state = state.copyWith(ingredients: []);
  }

  Future<void> generateMeal({
    String dietaryPreference = '',
    String goal = '',
  }) async {
    if (state.ingredients.isEmpty) {
      state = state.copyWith(
        errorMessage: 'Please add at least one ingredient',
      );
      return;
    }

    state = state.copyWith(
      isGenerating: true,
      errorMessage: '',
      generatedMeals: [],
      progress: 0.2,
    );

    try {
      log('Generating healthy meal with ingredients: ${state.ingredients}');
      state = state.copyWith(progress: 0.5);

      final response = await _aiService.suggestHealthyMeal(
        ingredients: state.ingredients,
        dietaryPreference: dietaryPreference.isEmpty ? null : dietaryPreference,
        goal: goal.isEmpty ? null : goal,
      );

      if (response == null || response.meals.isEmpty) {
        state = state.copyWith(
          isGenerating: false,
          errorMessage: 'No meal suggestion returned. Try again!',
          progress: 0.0,
        );
        return;
      }

      state = state.copyWith(
        isGenerating: false,
        generatedMeals: response.meals,
        rawMealResponse: response.rawResponse,
        progress: 1.0,
        errorMessage: '',
      );
      log('Meal generated successfully!');
    } catch (e, stack) {
      log('Meal generation error: $e\n$stack');
      state = state.copyWith(
        isGenerating: false,
        errorMessage: 'Something went wrong. Please try again.',
        progress: 0.0,
      );
    }
  }

  void clearResult() {
    state = const MealGenerationState();
  }
}
