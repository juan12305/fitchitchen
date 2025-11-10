import 'package:flutter/material.dart';
import '../../domain/entities/daily_log.dart';
import '../../l10n/app_localizations.dart';

/// Widget para mostrar la barra de progreso diario de calorías y macros
class DailyProgressBar extends StatelessWidget {
  final DailyLog dailyLog;
  final VoidCallback? onTap;

  const DailyProgressBar({
    super.key,
    required this.dailyLog,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final caloriesProgress = dailyLog.caloriesProgress;
    final proteinProgress = dailyLog.proteinProgress;
    final carbsProgress = dailyLog.carbsProgress;
    final fatsProgress = dailyLog.fatsProgress;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              theme.colorScheme.primaryContainer,
              theme.colorScheme.secondaryContainer,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: theme.colorScheme.primary.withOpacity(0.1),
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
                Row(
                  children: [
                    Icon(
                      Icons.local_fire_department,
                      color: theme.colorScheme.primary,
                      size: 24,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      l10n.dailyProgress,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ],
                ),
                if (onTap != null)
                  Icon(
                    Icons.chevron_right,
                    color: theme.colorScheme.onPrimaryContainer.withOpacity(0.6),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            // Calorías
            _buildProgressItem(
              context,
              l10n.calories,
              dailyLog.caloriesConsumed,
              dailyLog.caloriesGoal,
              caloriesProgress,
              _getCaloriesColor(caloriesProgress),
              l10n.kcal,
            ),
            const SizedBox(height: 12),
            // Macros en una fila
            Row(
              children: [
                Expanded(
                  child: _buildMacroProgress(
                    context,
                    l10n.protein,
                    dailyLog.proteinConsumed,
                    dailyLog.proteinGoal,
                    proteinProgress,
                    Colors.red,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildMacroProgress(
                    context,
                    l10n.carbs,
                    dailyLog.carbsConsumed,
                    dailyLog.carbsGoal,
                    carbsProgress,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildMacroProgress(
                    context,
                    l10n.fats,
                    dailyLog.fatsConsumed,
                    dailyLog.fatsGoal,
                    fatsProgress,
                    Colors.orange,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressItem(
    BuildContext context,
    String label,
    num consumed,
    num goal,
    double progress,
    Color color,
    String unit,
  ) {
    final theme = Theme.of(context);
    final clampedProgress = progress.clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onPrimaryContainer,
              ),
            ),
            Text(
              '$consumed / $goal $unit',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onPrimaryContainer.withOpacity(0.7),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: clampedProgress,
            backgroundColor: theme.colorScheme.surface.withOpacity(0.3),
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 10,
          ),
        ),
      ],
    );
  }

  Widget _buildMacroProgress(
    BuildContext context,
    String label,
    double consumed,
    double goal,
    double progress,
    Color color,
  ) {
    final theme = Theme.of(context);
    final clampedProgress = progress.clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onPrimaryContainer,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: clampedProgress,
            backgroundColor: theme.colorScheme.surface.withOpacity(0.3),
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 6,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          '${consumed.toStringAsFixed(0)}g',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onPrimaryContainer.withOpacity(0.6),
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  Color _getCaloriesColor(double progress) {
    if (progress < 0.5) return Colors.green;
    if (progress < 0.8) return Colors.orange;
    if (progress < 1.0) return Colors.amber;
    return Colors.red;
  }
}
