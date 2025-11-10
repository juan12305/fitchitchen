import 'package:flutter/material.dart';
import '../../domain/entities/recipe_generation_options.dart';
import '../../domain/entities/recipe.dart';
import '../../l10n/app_localizations.dart';

/// Diálogo para seleccionar opciones de generación de recetas
class RecipeGenerationDialog extends StatefulWidget {
  const RecipeGenerationDialog({super.key});

  @override
  State<RecipeGenerationDialog> createState() => _RecipeGenerationDialogState();
}

class _RecipeGenerationDialogState extends State<RecipeGenerationDialog> {
  String _selectedFocus = 'balanced';
  int _numberOfRecipes = 3;
  MealType _selectedMealType = MealType.lunch;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      title: Text(l10n.generationOptions),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.recipeFocus,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildFocusOption(
              'balanced',
              l10n.balanced,
              l10n.balancedDesc,
              Icons.balance,
              Colors.blue,
            ),
            _buildFocusOption(
              'low_calorie',
              l10n.lowCalorie,
              l10n.lowCalorieDesc,
              Icons.trending_down,
              Colors.green,
            ),
            _buildFocusOption(
              'high_protein',
              l10n.highProtein,
              l10n.highProteinDesc,
              Icons.fitness_center,
              Colors.red,
            ),
            _buildFocusOption(
              'low_carb',
              l10n.lowCarb,
              l10n.lowCarbDesc,
              Icons.grain,
              Colors.orange,
            ),
            _buildFocusOption(
              'high_energy',
              l10n.highEnergy,
              l10n.highEnergyDesc,
              Icons.bolt,
              Colors.purple,
            ),
            const SizedBox(height: 20),
            Text(
              l10n.mealType,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                for (final mealType in MealType.values)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: _buildMealTypeChip(mealType),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              l10n.numberOfRecipes,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Slider(
                    value: _numberOfRecipes.toDouble(),
                    min: 1,
                    max: 5,
                    divisions: 4,
                    label: '$_numberOfRecipes ${l10n.recipes}',
                    onChanged: (value) {
                      setState(() => _numberOfRecipes = value.toInt());
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '$_numberOfRecipes',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(
              context,
              RecipeGenerationOptions(
                focus: _selectedFocus,
                numberOfRecipes: _numberOfRecipes,
                mealType: _selectedMealType,
              ),
            );
          },
          child: Text(l10n.generate),
        ),
      ],
    );
  }

  Widget _buildMealTypeChip(MealType mealType) {
    final isSelected = _selectedMealType == mealType;

    return InkWell(
      onTap: () => setState(() => _selectedMealType = mealType),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.primary
              : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              mealType.emoji,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 4),
            Text(
              mealType.displayName,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? Colors.white : Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFocusOption(
    String value,
    String title,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    final isSelected = _selectedFocus == value;

    return Card(
      elevation: isSelected ? 4 : 1,
      color: isSelected ? color.withAlpha(26) : null,
      margin: const EdgeInsets.only(bottom: 8),
      child: RadioListTile<String>(
        value: value,
        groupValue: _selectedFocus,
        onChanged: (val) {
          if (val != null) setState(() => _selectedFocus = val);
        },
        title: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 12),
        ),
        dense: true,
      ),
    );
  }
}
