import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/daily_log.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/entities/recipe.dart';
import '../../core/utils/calorie_calculator.dart';
import '../../core/utils/macros_parser.dart';
import '../../data/datasources/supabase_daily_log_datasource.dart';

/// Estado del daily log
class DailyLogState {
  final DailyLog? todayLog;
  final List<DailyLog> history;
  final bool isLoading;
  final String? error;
  final List<DailyMealStat> todayMealStats;
  final bool isStatsLoading;

  const DailyLogState({
    this.todayLog,
    this.history = const [],
    this.isLoading = false,
    this.error,
    this.todayMealStats = const [],
    this.isStatsLoading = false,
  });

  DailyLogState copyWith({
    DailyLog? todayLog,
    List<DailyLog>? history,
    bool? isLoading,
    String? error,
    List<DailyMealStat>? todayMealStats,
    bool? isStatsLoading,
  }) {
    return DailyLogState(
      todayLog: todayLog ?? this.todayLog,
      history: history ?? this.history,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      todayMealStats: todayMealStats ?? this.todayMealStats,
      isStatsLoading: isStatsLoading ?? this.isStatsLoading,
    );
  }
}

/// Notifier para daily log
class DailyLogNotifier extends StateNotifier<DailyLogState> {
  final SupabaseDailyLogDataSource _dataSource;

  DailyLogNotifier(this._dataSource) : super(const DailyLogState());

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  /// Inicializa o obtiene el log del dia actual
  Future<void> initializeTodayLog(UserProfile profile) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final macroGoals = CalorieCalculator.calculateMacroGoals(profile);

      final logModel = await _dataSource.getTodayLog(
        profile.id,
        caloriesGoal: macroGoals.calories,
        proteinGoal: macroGoals.protein,
        carbsGoal: macroGoals.carbs,
        fatsGoal: macroGoals.fats,
      );

      state = state.copyWith(todayLog: logModel.toEntity(), isLoading: false);

      await loadTodayMealStats(profile.id);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Error al inicializar log diario: $e',
      );
    }
  }

  Future<void> ensureTodayLog(UserProfile profile) async {
    final currentLog = state.todayLog;
    if (currentLog == null || !_isSameDay(currentLog.date, DateTime.now())) {
      await initializeTodayLog(profile);
    }
  }

  /// Marca una receta como consumida
  Future<void> markRecipeConsumed(Recipe recipe, String userId) async {
    try {
      final macros = MacrosParser.parse(recipe.macronutrient);

      final updatedModel = await _dataSource.markRecipeConsumed(
        userId,
        recipe.id,
        recipe.calories,
        macros.protein,
        macros.carbs,
        macros.fats,
      );

      state = state.copyWith(todayLog: updatedModel.toEntity(), error: null);

      await loadTodayMealStats(userId);
    } catch (e) {
      state = state.copyWith(error: 'Error al marcar receta: $e');
    }
  }

  /// Agrega una receta al log (wrapper con perfil)
  Future<void> addRecipeToLog(UserProfile profile, Recipe recipe) async {
    await markRecipeConsumed(recipe, profile.id);
  }

  Future<void> resetToday(UserProfile profile) async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      await _dataSource.resetTodayData(profile.id);

      final macroGoals = CalorieCalculator.calculateMacroGoals(profile);
      final logModel = await _dataSource.getTodayLog(
        profile.id,
        caloriesGoal: macroGoals.calories,
        proteinGoal: macroGoals.protein,
        carbsGoal: macroGoals.carbs,
        fatsGoal: macroGoals.fats,
      );

      state = state.copyWith(
        todayLog: logModel.toEntity(),
        todayMealStats: const [],
        isLoading: false,
      );

      await loadTodayMealStats(profile.id);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Error al resetear el día: $e',
      );
    }
  }

  /// Desmarca una receta como consumida
  Future<void> unmarkRecipeConsumed(Recipe recipe, String userId) async {
    try {
      final macros = MacrosParser.parse(recipe.macronutrient);

      final updatedModel = await _dataSource.unmarkRecipeConsumed(
        userId,
        recipe.id,
        recipe.calories,
        macros.protein,
        macros.carbs,
        macros.fats,
      );

      state = state.copyWith(todayLog: updatedModel.toEntity(), error: null);

      await loadTodayMealStats(userId);
    } catch (e) {
      state = state.copyWith(error: 'Error al desmarcar receta: $e');
    }
  }

  /// Carga el historial de logs
  Future<void> loadHistory(String userId, {int days = 30}) async {
    try {
      final historyModels = await _dataSource.getLogsHistory(
        userId,
        days: days,
      );
      final historyEntities = historyModels.map((m) => m.toEntity()).toList();

      state = state.copyWith(history: historyEntities, error: null);
    } catch (e) {
      state = state.copyWith(error: 'Error al cargar historial: $e');
    }
  }

  /// Obtiene las estadisticas de comidas del dia actual
  Future<void> loadTodayMealStats(String userId) async {
    state = state.copyWith(isStatsLoading: true);

    try {
      final statsModels = await _dataSource.getTodayMealStats(userId);
      final stats = statsModels.map((m) => m.toEntity()).toList();

      state = state.copyWith(
        todayMealStats: stats,
        isStatsLoading: false,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        isStatsLoading: false,
        error: 'Error al obtener estadisticas: $e',
      );
    }
  }

  /// Verifica si una receta esta consumida hoy
  bool isRecipeConsumedToday(String recipeId) {
    return state.todayLog?.consumedRecipeIds.contains(recipeId) ?? false;
  }
}

/// Provider del daily log
final dailyLogProvider = StateNotifierProvider<DailyLogNotifier, DailyLogState>(
  (ref) {
    final supabase = Supabase.instance.client;
    final dataSource = SupabaseDailyLogDataSource(supabase);
    return DailyLogNotifier(dataSource);
  },
);
