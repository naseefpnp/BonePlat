import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:what_if/core/di/providers.dart';
import 'package:what_if/presentation/healthy_meal/widgets/generate_button.dart';
import 'package:what_if/presentation/healthy_meal/widgets/ingredients_section.dart';
import 'package:what_if/presentation/healthy_meal/widgets/meal_options_section.dart';
import 'package:what_if/presentation/healthy_meal/widgets/result_card.dart';
import 'package:what_if/presentation/healthy_meal/widgets/welcome_card.dart';

class MealSuggestionScreen extends ConsumerStatefulWidget {
  const MealSuggestionScreen({super.key});

  @override
  ConsumerState<MealSuggestionScreen> createState() =>
      _MealSuggestionScreenState();
}

class _MealSuggestionScreenState extends ConsumerState<MealSuggestionScreen> {
  late final TextEditingController _ingredientController;
  String? _selectedDietaryPreference;
  String? _selectedGoal;

  @override
  void initState() {
    super.initState();
    _ingredientController = TextEditingController();
  }

  @override
  void dispose() {
    _ingredientController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(mealGenerationProvider);
    final notifier = ref.read(mealGenerationProvider.notifier);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.green.shade50.withOpacity(0.8),
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverAppBar(
                expandedHeight: 100,
                floating: false,
                pinned: true,
                backgroundColor: Colors.white.withOpacity(0.95),
                elevation: 0,
                automaticallyImplyLeading: false,
                flexibleSpace: FlexibleSpaceBar(
                  title: const Text(
                    'Meal Generator',
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.w700,
                      fontSize: 22,
                      letterSpacing: 0.5,
                    ),
                  ),
                  centerTitle: true,
                  expandedTitleScale: 1.3,
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const MealWelcomeCard(),
                      const SizedBox(height: 36),
                      MealIngredientsSection(
                        ingredientController: _ingredientController,
                        state: state,
                        notifier: notifier,
                      ),
                      const SizedBox(height: 36),
                      MealOptionsSection(
                        notifier: notifier,
                        state: state,
                        selectedDietaryPreference: _selectedDietaryPreference,
                        selectedGoal: _selectedGoal,
                        onDietaryPreferenceChanged: (value) {
                          setState(() => _selectedDietaryPreference = value);
                        },
                        onGoalChanged: (value) {
                          setState(() => _selectedGoal = value);
                        },
                      ),
                      const SizedBox(height: 36),
                      MealGenerateButton(
                        state: state,
                        notifier: notifier,
                        selectedDietaryPreference: _selectedDietaryPreference,
                        selectedGoal: _selectedGoal,
                      ),
                      if (state.generatedMeals.isNotEmpty) ...[
                        const SizedBox(height: 36),
                        ...state.generatedMeals
                            .map((meal) => Column(
                                  children: [
                                    MealResultCard(
                                      meal: meal,
                                      notifier: notifier,
                                    ),
                                    const SizedBox(height: 24),
                                  ],
                                ))
                            .toList(),
                      ],
                      const SizedBox(height: 48),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
