import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MealGenerateButton extends ConsumerWidget {
  final dynamic state;
  final dynamic notifier;
  final String? selectedDietaryPreference;
  final String? selectedGoal;

  const MealGenerateButton({
    required this.state,
    required this.notifier,
    required this.selectedDietaryPreference,
    required this.selectedGoal,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasIngredients = state.ingredients.isNotEmpty;
    final hasDietaryPreference = selectedDietaryPreference != null;
    final hasGoal = selectedGoal != null;
    final canGenerate = hasIngredients &&
        hasDietaryPreference &&
        hasGoal &&
        !state.isGenerating;

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: canGenerate
                ? () => notifier.generateMeal(
                      dietaryPreference: selectedDietaryPreference,
                      goal: selectedGoal,
                    )
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  canGenerate ? Colors.green.shade600 : Colors.grey[200],
              disabledBackgroundColor: Colors.grey[200],
              elevation: canGenerate ? 8 : 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.restaurant_menu_rounded,
                  color: canGenerate ? Colors.white : Colors.grey[500],
                  size: 20,
                ),
                const SizedBox(width: 10),
                Text(
                  state.isGenerating ? 'Generating...' : 'Generate Meal',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: canGenerate ? Colors.white : Colors.grey[500],
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (!hasIngredients || !hasDietaryPreference || !hasGoal) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.orange.shade200,
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withOpacity(0.08),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(Icons.info_rounded, color: Colors.orange[700], size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    !hasIngredients
                        ? 'Add at least one ingredient'
                        : !hasDietaryPreference
                            ? 'Select a dietary preference'
                            : 'Select a meal goal',
                    style: TextStyle(
                      color: Colors.orange[800],
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        if (state.errorMessage.isNotEmpty) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.red.shade200,
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.red.withOpacity(0.08),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.error_rounded, color: Colors.red, size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    state.errorMessage,
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
