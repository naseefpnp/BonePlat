import 'dart:developer';
import 'package:firebase_ai/firebase_ai.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:what_if/domain/entities/meal_model.dart';

class FirebaseAiService {
  bool _initialized = false;

  Future<void> _init() async {
    if (!_initialized) {
      await Firebase.initializeApp();
      _initialized = true;
      log('Firebase initialized');
    }
  }

  Future<ParsedMealResponse?> suggestHealthyMeal({
    required List<String> ingredients,
    String? dietaryPreference,
    String? goal,
  }) async {
    try {
      await _init();

      final model = FirebaseAI.googleAI().generativeModel(
        model: 'gemini-2.5-flash-lite',
      );

      final ingredientList = ingredients.map((i) => '• $i').join('\n');
      final preferenceText =
          dietaryPreference != null ? 'It should be $dietaryPreference.' : '';
      final goalText = goal != null ? 'Goal: $goal.' : '';

      final prompt = '''
You are a professional nutritionist and chef.
I have these ingredients available:
$ingredientList

$preferenceText $goalText

Suggest ONE complete, healthy, balanced meal (breakfast, lunch, or dinner).
Format your response EXACTLY like this (use these exact section headers):

**MEAL NAME:** [Write the meal name here]

**INGREDIENTS:**
- [ingredient 1]
- [ingredient 2]
- [ingredient 3]
(list all ingredients with quantities)

**COOKING INSTRUCTIONS:**
1. [First step]
2. [Second step]
3. [Third step]
(provide step-by-step instructions)

**NUTRITION INFO:**
Calories: [number]
Protein: [number]g
Carbs: [number]g
Fat: [number]g

**WHY IT'S HEALTHY:**
[Explain the health benefits]

Make it delicious and practical. Use as many of my ingredients as possible.
''';

      log('Sending meal request to Gemini...');

      final response = await model.generateContent([
        Content.text(prompt),
      ]);

      final result = response.text?.trim();

      if (result == null || result.isEmpty) {
        log('Empty response from Gemini');
        return null;
      }

      log('Healthy meal generated successfully!');

      // Parse the response
      final parsedMeal = _parseMealResponse(result);
      return parsedMeal;
    } catch (e, stack) {
      log('Gemini Error: $e');
      log('$stack');
      return null;
    }
  }

  ParsedMealResponse _parseMealResponse(String response) {
    try {
      final meals = <MealSuggestion>[];

      // Extract meal name
      final mealNameMatch =
          RegExp(r'\*\*MEAL NAME:\*\*\s*(.+?)(?=\n|$)').firstMatch(response);
      final mealName = mealNameMatch?.group(1)?.trim() ?? 'Meal';

      // Extract ingredients section
      final ingredientsStart = response.indexOf('**INGREDIENTS:**');
      final ingredientsEnd = response.indexOf('**COOKING INSTRUCTIONS:**');
      String ingredientsText = '';
      if (ingredientsStart != -1 && ingredientsEnd != -1) {
        ingredientsText = response.substring(ingredientsStart, ingredientsEnd);
      }

      final ingredients = _parseIngredients(ingredientsText);

      // Extract cooking instructions
      final instructionsStart = response.indexOf('**COOKING INSTRUCTIONS:**');
      final instructionsEnd = response.indexOf('**NUTRITION INFO:**');
      String instructions = '';
      if (instructionsStart != -1 && instructionsEnd != -1) {
        instructions =
            response.substring(instructionsStart, instructionsEnd).trim();
        instructions =
            instructions.replaceAll('**COOKING INSTRUCTIONS:**', '').trim();
      }

      // Extract nutrition info
      final nutritionStart = response.indexOf('**NUTRITION INFO:**');
      final nutritionEnd = response.indexOf('**WHY IT\'S HEALTHY:**');
      String nutrition = '';
      if (nutritionStart != -1 && nutritionEnd != -1) {
        nutrition = response.substring(nutritionStart, nutritionEnd).trim();
        nutrition = nutrition.replaceAll('**NUTRITION INFO:**', '').trim();
      }

      // Extract health benefits
      final benefitsStart = response.indexOf('**WHY IT\'S HEALTHY:**');
      String healthBenefits = '';
      if (benefitsStart != -1) {
        healthBenefits = response.substring(benefitsStart).trim();
        healthBenefits =
            healthBenefits.replaceAll('**WHY IT\'S HEALTHY:**', '').trim();
      }

      meals.add(
        MealSuggestion(
          mealName: mealName,
          ingredients: ingredients,
          instructions: instructions,
          nutrition: nutrition,
          healthBenefits: healthBenefits,
        ),
      );

      return ParsedMealResponse(meals: meals, rawResponse: response);
    } catch (e) {
      log('Error parsing meal response: $e');
      return ParsedMealResponse(meals: [], rawResponse: response);
    }
  }

  List<String> _parseIngredients(String ingredientsText) {
    final ingredients = <String>[];
    final lines = ingredientsText.split('\n');

    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.startsWith('-') || trimmed.startsWith('•')) {
        final ingredient = trimmed.replaceFirst(RegExp(r'^[-•]\s*'), '').trim();
        if (ingredient.isNotEmpty) {
          ingredients.add(ingredient);
        }
      }
    }

    return ingredients;
  }
}
