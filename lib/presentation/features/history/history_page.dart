import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../providers/daily_log_provider.dart';
import '../../providers/auth_provider.dart';
import '../../../domain/entities/daily_log.dart';

/// Página de historial de días
class HistoryPage extends ConsumerStatefulWidget {
  const HistoryPage({super.key});

  @override
  ConsumerState<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends ConsumerState<HistoryPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => _loadHistory());
  }

  Future<void> _loadHistory() async {
    final userId = ref.read(authProvider).userId;
    if (userId != null) {
      await ref.read(dailyLogProvider.notifier).loadHistory(userId, days: 30);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dailyLogState = ref.watch(dailyLogProvider);
    final history = dailyLogState.history;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadHistory,
          ),
        ],
      ),
      body: dailyLogState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : history.isEmpty
              ? _buildEmptyState(context)
              : RefreshIndicator(
                  onRefresh: _loadHistory,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      final log = history[index];
                      return _buildHistoryCard(context, log, theme);
                    },
                  ),
                ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.calendar_today,
            size: 80,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),
          Text(
            'No hay historial aún',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Empieza a marcar recetas como consumidas',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryCard(BuildContext context, DailyLog log, ThemeData theme) {
    final dateFormat = DateFormat('EEEE, d MMMM yyyy', 'es_ES');
    final percentage = (log.caloriesProgress * 100).clamp(0.0, 150.0);
    final isToday = _isToday(log.date);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isToday
            ? BorderSide(color: theme.colorScheme.primary, width: 2)
            : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header con fecha
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isToday ? 'Hoy' : _capitalize(dateFormat.format(log.date)),
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (!isToday)
                        Text(
                          DateFormat('dd/MM/yyyy').format(log.date),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                    ],
                  ),
                ),
                _buildGoalBadge(log, percentage, theme),
              ],
            ),
            const SizedBox(height: 16),

            // Calorías
            _buildCaloriesRow(log, theme),
            const SizedBox(height: 8),

            // Barra de progreso
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: log.caloriesProgress.clamp(0.0, 1.0),
                minHeight: 10,
                backgroundColor: Colors.grey[200],
                valueColor: AlwaysStoppedAnimation(_getCaloriesColor(percentage)),
              ),
            ),
            const SizedBox(height: 16),

            // Macros
            Row(
              children: [
                Expanded(
                  child: _buildMacroChip(
                    'Proteínas',
                    log.proteinConsumed,
                    log.proteinGoal,
                    Colors.red,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildMacroChip(
                    'Carbos',
                    log.carbsConsumed,
                    log.carbsGoal,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildMacroChip(
                    'Grasas',
                    log.fatsConsumed,
                    log.fatsGoal,
                    Colors.amber,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Recetas consumidas
            Row(
              children: [
                Icon(Icons.restaurant_menu, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 8),
                Text(
                  '${log.consumedRecipeIds.length} recetas consumidas',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalBadge(DailyLog log, double percentage, ThemeData theme) {
    final color = _getCaloriesColor(percentage);
    final icon = log.isGoalReached ? Icons.check_circle : Icons.timelapse;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withAlpha(26),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 4),
          Text(
            '${percentage.toStringAsFixed(0)}%',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCaloriesRow(DailyLog log, ThemeData theme) {
    return Row(
      children: [
        const Icon(Icons.local_fire_department, size: 20, color: Colors.orange),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            '${log.caloriesConsumed} / ${log.caloriesGoal} kcal',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        if (log.caloriesRemaining > 0)
          Text(
            '${log.caloriesRemaining} kcal restantes',
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.green[700],
              fontSize: 11,
            ),
          )
        else
          Text(
            '${-log.caloriesRemaining} kcal sobre',
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.red[700],
              fontSize: 11,
            ),
          ),
      ],
    );
  }

  Widget _buildMacroChip(String label, double consumed, double goal, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: color.withAlpha(26),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '${consumed.toStringAsFixed(0)}g',
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Color _getCaloriesColor(double percentage) {
    if (percentage < 70) {
      return Colors.green;
    } else if (percentage < 90) {
      return Colors.orange;
    } else if (percentage <= 110) {
      return Colors.lightGreen;
    } else if (percentage <= 130) {
      return Colors.deepOrange;
    } else {
      return Colors.red;
    }
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }
}
