import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/utils/calorie_calculator.dart';
import '../providers/daily_calories_provider.dart';
import '../providers/profile_provider.dart';

/// Barra de progreso de calorías diarias
class DailyCaloriesBar extends ConsumerWidget {
  const DailyCaloriesBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider).profile;
    final caloriesState = ref.watch(dailyCaloriesProvider);

    if (profile == null) {
      return const SizedBox.shrink();
    }

    final targetCalories = CalorieCalculator.calculateTargetCalories(profile);
    final consumed = caloriesState.consumedCalories;
    final remaining = (targetCalories - consumed).clamp(0, targetCalories);
    final percentage = CalorieCalculator.calculateCaloriePercentage(
      consumed,
      targetCalories,
    );
    final progressColor = Color(CalorieCalculator.getProgressColor(percentage));

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Calorías Hoy',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () => _showCaloriesDetail(context, profile, consumed, targetCalories),
                child: const Icon(Icons.info_outline, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildCalorieInfo(
                'Consumidas',
                consumed,
                progressColor,
              ),
              _buildCalorieInfo(
                'Restantes',
                remaining,
                Colors.grey,
              ),
              _buildCalorieInfo(
                'Objetivo',
                targetCalories,
                Colors.blue,
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: (percentage / 100).clamp(0.0, 1.0),
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation(progressColor),
              minHeight: 12,
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              '${percentage.toStringAsFixed(0)}% del objetivo',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalorieInfo(String label, int value, Color color) {
    return Column(
      children: [
        Text(
          '$value',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  void _showCaloriesDetail(
    BuildContext context,
    dynamic profile,
    int consumed,
    int target,
  ) {
    final bmr = CalorieCalculator.calculateBMR(profile);
    final tdee = CalorieCalculator.calculateTDEE(profile);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Desglose de Calorías'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow('TMB (Reposo)', '${bmr.toStringAsFixed(0)} kcal'),
            _buildDetailRow('TDEE (Mantenimiento)', '${tdee.toStringAsFixed(0)} kcal'),
            const Divider(),
            _buildDetailRow('Tu Objetivo', '$target kcal'),
            _buildDetailRow('Consumidas Hoy', '$consumed kcal'),
            _buildDetailRow(
              'Diferencia',
              '${(target - consumed).abs()} kcal',
              color: consumed > target ? Colors.red : Colors.green,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
