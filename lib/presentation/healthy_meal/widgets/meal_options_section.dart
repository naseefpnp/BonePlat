import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MealOptionsSection extends ConsumerWidget {
  final dynamic notifier;
  final dynamic state;
  final String? selectedDietaryPreference;
  final String? selectedGoal;
  final Function(String) onDietaryPreferenceChanged;
  final Function(String) onGoalChanged;

  const MealOptionsSection({
    required this.notifier,
    required this.state,
    required this.selectedDietaryPreference,
    required this.selectedGoal,
    required this.onDietaryPreferenceChanged,
    required this.onGoalChanged,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const dietaryOptions = ['Vegetarian', 'Non-Veg', 'Vegan', 'Pescatarian'];
    const goalOptions = [
      'Quick & Easy',
      'Healthy',
      'High Protein',
      'Low Calorie'
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Dietary Preference',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: dietaryOptions
              .map((option) => _SelectablePreferenceChip(
                    label: option,
                    isSelected: selectedDietaryPreference == option,
                    onTap: () => onDietaryPreferenceChanged(option),
                  ))
              .toList(),
        ),
        const SizedBox(height: 24),
        const Text(
          'Meal Goal',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: goalOptions
              .map((option) => _SelectablePreferenceChip(
                    label: option,
                    isSelected: selectedGoal == option,
                    onTap: () => onGoalChanged(option),
                  ))
              .toList(),
        ),
      ],
    );
  }
}

class _SelectablePreferenceChip extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SelectablePreferenceChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_SelectablePreferenceChip> createState() =>
      _SelectablePreferenceChipState();
}

class _SelectablePreferenceChipState extends State<_SelectablePreferenceChip>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: Tween<double>(begin: 1, end: 0.95).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeOut),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            gradient: widget.isSelected
                ? LinearGradient(
                    colors: [
                      Colors.green.shade400,
                      Colors.green.shade600,
                    ],
                  )
                : LinearGradient(
                    colors: [
                      Colors.green.shade100.withOpacity(0.6),
                      Colors.green.shade50.withOpacity(0.6),
                    ],
                  ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: widget.isSelected
                  ? Colors.green.shade700
                  : Colors.green.shade300,
              width: 1.5,
            ),
            boxShadow: [
              if (widget.isSelected)
                BoxShadow(
                  color: Colors.green.withOpacity(0.3),
                  blurRadius: 12,
                ),
            ],
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              color: widget.isSelected ? Colors.white : Colors.green.shade700,
              fontWeight: FontWeight.w500,
              fontSize: 13,
              letterSpacing: 0.1,
            ),
          ),
        ),
      ),
    );
  }
}

class _PreferenceChip extends StatefulWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _PreferenceChip({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_PreferenceChip> createState() => _PreferenceChipState();
}

class _PreferenceChipState extends State<_PreferenceChip>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: Tween<double>(begin: 1, end: 0.95).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeOut),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.green.shade100.withOpacity(0.6),
                Colors.green.shade50.withOpacity(0.6),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.green.shade300,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.green.withOpacity(0.1),
                blurRadius: 8,
              ),
            ],
          ),
          child: Column(
            children: [
              Icon(widget.icon, size: 24, color: Colors.green.shade700),
              const SizedBox(height: 4),
              Text(
                widget.label,
                style: TextStyle(
                  color: Colors.green.shade700,
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
