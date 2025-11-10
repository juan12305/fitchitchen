import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/daily_log_model.dart';

/// DataSource para operaciones de daily logs en Supabase usando funciones RPC.
/// Si las funciones no existen en la instancia, cae en un flujo "legacy"
/// equivalente al que teníamos antes.
class SupabaseDailyLogDataSource {
  final SupabaseClient supabase;

  SupabaseDailyLogDataSource(this.supabase);

  Map<String, dynamic> _singleRowFromRpc(dynamic response) {
    if (response == null) {
      throw Exception('La función no retornó datos');
    }

    if (response is List) {
      if (response.isEmpty) {
        throw Exception('La función no retornó filas');
      }
      final first = response.first;
      if (first is Map) {
        return Map<String, dynamic>.from(first);
      }
      throw Exception('Formato inesperado en la respuesta RPC (lista)');
    }

    if (response is Map) {
      return Map<String, dynamic>.from(response);
    }

    throw Exception('Formato inesperado en la respuesta RPC');
  }

  /// Obtiene o crea el log del dia actual mediante get_or_create_today_log
  Future<DailyLogModel> getTodayLog(
    String userId, {
    required int caloriesGoal,
    required double proteinGoal,
    required double carbsGoal,
    required double fatsGoal,
  }) async {
    try {
      final response = await supabase.rpc(
        'get_or_create_today_log',
        params: {
          'p_user_id': userId,
          'p_calories_goal': caloriesGoal,
          'p_protein_goal': proteinGoal,
          'p_carbs_goal': carbsGoal,
          'p_fats_goal': fatsGoal,
        },
      );

      final data = _singleRowFromRpc(response);
      return DailyLogModel.fromJson(data);
    } catch (e) {
      // Fallback al flujo tradicional si la función RPC no está disponible.
      return _legacyGetTodayLog(
        userId,
        caloriesGoal: caloriesGoal,
        proteinGoal: proteinGoal,
        carbsGoal: carbsGoal,
        fatsGoal: fatsGoal,
      );
    }
  }

  /// Marca una receta como consumida usando mark_recipe_consumed
  Future<DailyLogModel> markRecipeConsumed(
    String userId,
    String recipeId,
    int calories,
    double protein,
    double carbs,
    double fats,
  ) async {
    try {
      final response = await supabase.rpc(
        'mark_recipe_consumed',
        params: {
          'p_user_id': userId,
          'p_recipe_id': recipeId,
          'p_calories': calories,
          'p_protein': protein,
          'p_carbs': carbs,
          'p_fats': fats,
        },
      );

      final data = _singleRowFromRpc(response);
      return DailyLogModel.fromJson(data);
    } catch (e) {
      return _legacyMarkRecipeConsumed(
        userId,
        recipeId,
        calories,
        protein,
        carbs,
        fats,
      );
    }
  }

  /// Desmarca una receta usando la funcion unmark_recipe_consumed
  Future<DailyLogModel> unmarkRecipeConsumed(
    String userId,
    String recipeId,
    int calories,
    double protein,
    double carbs,
    double fats,
  ) async {
    try {
      final response = await supabase.rpc(
        'unmark_recipe_consumed',
        params: {
          'p_user_id': userId,
          'p_recipe_id': recipeId,
          'p_calories': calories,
          'p_protein': protein,
          'p_carbs': carbs,
          'p_fats': fats,
        },
      );

      final data = _singleRowFromRpc(response);
      return DailyLogModel.fromJson(data);
    } catch (e) {
      return _legacyUnmarkRecipeConsumed(
        userId,
        recipeId,
        calories,
        protein,
        carbs,
        fats,
      );
    }
  }

  /// Obtiene el historial de logs de los ultimos [days] dias
  Future<List<DailyLogModel>> getLogsHistory(
    String userId, {
    int days = 30,
  }) async {
    try {
      final response = await supabase
          .from('daily_logs')
          .select()
          .eq('user_id', userId)
          .order('date', ascending: false)
          .limit(days);

      return (response as List)
          .map((json) => DailyLogModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Error al obtener historial: $e');
    }
  }

  /// Obtiene un log especifico por fecha
  Future<DailyLogModel?> getLogByDate(String userId, DateTime date) async {
    try {
      final dateStr = date.toIso8601String().split('T')[0];

      final response = await supabase
          .from('daily_logs')
          .select()
          .eq('user_id', userId)
          .eq('date', dateStr)
          .maybeSingle();

      if (response == null) return null;

      return DailyLogModel.fromJson(response);
    } catch (e) {
      throw Exception('Error al obtener log por fecha: $e');
    }
  }

  /// Obtiene estadisticas de comida del dia usando get_today_meal_stats
  Future<List<DailyMealStatModel>> getTodayMealStats(String userId) async {
    try {
      final response = await supabase.rpc(
        'get_today_meal_stats',
        params: {'p_user_id': userId},
      );

      if (response == null) {
        return [];
      }

      return (response as List)
          .map(
            (json) => DailyMealStatModel.fromJson(
              Map<String, dynamic>.from(json as Map),
            ),
          )
          .toList();
    } catch (e) {
      return _legacyMealStats(userId);
    }
  }

  Future<DailyLogModel> _legacyGetTodayLog(
    String userId, {
    required int caloriesGoal,
    required double proteinGoal,
    required double carbsGoal,
    required double fatsGoal,
  }) async {
    final today = DateTime.now().toIso8601String().split('T')[0];

    final existing = await supabase
        .from('daily_logs')
        .select()
        .eq('user_id', userId)
        .eq('date', today)
        .maybeSingle();

    if (existing != null) {
      return DailyLogModel.fromJson(existing);
    }

    final newLog = await supabase
        .from('daily_logs')
        .insert({
          'user_id': userId,
          'date': today,
          'calories_goal': caloriesGoal,
          'protein_goal': proteinGoal,
          'carbs_goal': carbsGoal,
          'fats_goal': fatsGoal,
          'calories_consumed': 0,
          'protein_consumed': 0,
          'carbs_consumed': 0,
          'fats_consumed': 0,
          'consumed_recipe_ids': [],
        })
        .select()
        .single();

    return DailyLogModel.fromJson(newLog);
  }

  Future<DailyLogModel> _legacyMarkRecipeConsumed(
    String userId,
    String recipeId,
    int calories,
    double protein,
    double carbs,
    double fats,
  ) async {
    final today = DateTime.now().toIso8601String().split('T')[0];

    final current = await supabase
        .from('daily_logs')
        .select()
        .eq('user_id', userId)
        .eq('date', today)
        .single();

    final currentLog = DailyLogModel.fromJson(current);
    if (currentLog.consumedRecipeIds.contains(recipeId)) {
      return currentLog;
    }

    final updated = await supabase
        .from('daily_logs')
        .update({
          'calories_consumed': currentLog.caloriesConsumed + calories,
          'protein_consumed': currentLog.proteinConsumed + protein,
          'carbs_consumed': currentLog.carbsConsumed + carbs,
          'fats_consumed': currentLog.fatsConsumed + fats,
          'consumed_recipe_ids': [...currentLog.consumedRecipeIds, recipeId],
        })
        .eq('user_id', userId)
        .eq('date', today)
        .select()
        .single();

    return DailyLogModel.fromJson(updated);
  }

  Future<DailyLogModel> _legacyUnmarkRecipeConsumed(
    String userId,
    String recipeId,
    int calories,
    double protein,
    double carbs,
    double fats,
  ) async {
    final today = DateTime.now().toIso8601String().split('T')[0];

    final current = await supabase
        .from('daily_logs')
        .select()
        .eq('user_id', userId)
        .eq('date', today)
        .single();

    final currentLog = DailyLogModel.fromJson(current);
    if (!currentLog.consumedRecipeIds.contains(recipeId)) {
      return currentLog;
    }

    final newIds = List<String>.from(currentLog.consumedRecipeIds)
      ..remove(recipeId);

    final updated = await supabase
        .from('daily_logs')
        .update({
          'calories_consumed': (currentLog.caloriesConsumed - calories).clamp(
            0,
            999999,
          ),
          'protein_consumed': (currentLog.proteinConsumed - protein).clamp(
            0.0,
            9999.0,
          ),
          'carbs_consumed': (currentLog.carbsConsumed - carbs).clamp(
            0.0,
            9999.0,
          ),
          'fats_consumed': (currentLog.fatsConsumed - fats).clamp(0.0, 9999.0),
          'consumed_recipe_ids': newIds,
        })
        .eq('user_id', userId)
        .eq('date', today)
        .select()
        .single();

    return DailyLogModel.fromJson(updated);
  }

  Future<List<DailyMealStatModel>> _legacyMealStats(String userId) async {
    final today = DateTime.now();
    final todayDate = today.toIso8601String().split('T')[0];

    final logResponse = await supabase
        .from('daily_logs')
        .select('consumed_recipe_ids')
        .eq('user_id', userId)
        .eq('date', todayDate)
        .maybeSingle();

    final consumedIds = <String>{
      if (logResponse != null)
        ...((logResponse['consumed_recipe_ids'] as List?) ?? []).map(
          (e) => e.toString(),
        ),
    };

    final startOfDay = DateTime(today.year, today.month, today.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final recipesResponse = await supabase
        .from('foodrecipes')
        .select()
        .eq('user_id', userId)
        .gte('created_at', startOfDay.toIso8601String())
        .lt('created_at', endOfDay.toIso8601String());

    final Map<String, _MealTypeStats> grouped = {};

    for (final row in recipesResponse as List) {
      final mealType = (row['meal_type'] as String?) ?? 'lunch';
      final calories = (row['calories'] as num?)?.toInt() ?? 0;
      final recipeId = row['id'].toString();

      grouped.putIfAbsent(mealType, () => _MealTypeStats());
      final stats = grouped[mealType]!;
      stats.recipeCount += 1;
      stats.totalCalories += calories;
      if (consumedIds.contains(recipeId)) {
        stats.consumedCount += 1;
        stats.consumedCalories += calories;
      }
    }

    return grouped.entries.map((entry) {
      final json = {
        'meal_type': entry.key,
        'recipe_count': entry.value.recipeCount,
        'total_calories': entry.value.totalCalories,
        'consumed_count': entry.value.consumedCount,
        'consumed_calories': entry.value.consumedCalories,
      };
      return DailyMealStatModel.fromJson(json);
    }).toList();
  }

  Future<void> resetTodayData(String userId) async {
    final todayDate = DateTime.now().toIso8601String().split('T')[0];
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    try {
      await supabase
          .from('daily_logs')
          .delete()
          .eq('user_id', userId)
          .eq('date', todayDate);
    } catch (_) {
      await supabase
          .from('daily_logs')
          .update({
            'calories_consumed': 0,
            'protein_consumed': 0,
            'carbs_consumed': 0,
            'fats_consumed': 0,
            'consumed_recipe_ids': [],
          })
          .eq('user_id', userId)
          .eq('date', todayDate);
    }

    await supabase
        .from('foodrecipes')
        .delete()
        .eq('user_id', userId)
        .gte('created_at', startOfDay.toIso8601String())
        .lt('created_at', endOfDay.toIso8601String());
  }
}

class _MealTypeStats {
  int recipeCount = 0;
  int totalCalories = 0;
  int consumedCount = 0;
  int consumedCalories = 0;
}
