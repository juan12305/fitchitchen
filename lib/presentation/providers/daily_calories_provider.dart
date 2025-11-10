import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Estado de las calorías diarias
class DailyCaloriesState {
  final int consumedCalories;
  final DateTime date;

  DailyCaloriesState({
    this.consumedCalories = 0,
    DateTime? date,
  }) : date = date ?? DateTime.now();

  DailyCaloriesState copyWith({
    int? consumedCalories,
    DateTime? date,
  }) {
    return DailyCaloriesState(
      consumedCalories: consumedCalories ?? this.consumedCalories,
      date: date ?? this.date,
    );
  }

  /// Verifica si la fecha es hoy
  bool get isToday {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }
}

/// Notificador de calorías diarias
class DailyCaloriesNotifier extends StateNotifier<DailyCaloriesState> {
  DailyCaloriesNotifier() : super(DailyCaloriesState()) {
    _checkAndResetIfNewDay();
  }

  /// Verifica si es un nuevo día y resetea el contador
  void _checkAndResetIfNewDay() {
    if (!state.isToday) {
      state = DailyCaloriesState();
    }
  }

  /// Agrega calorías al total del día
  void addCalories(int calories) {
    _checkAndResetIfNewDay();
    state = state.copyWith(
      consumedCalories: state.consumedCalories + calories,
    );
  }

  /// Resta calorías del total del día
  void subtractCalories(int calories) {
    _checkAndResetIfNewDay();
    final newTotal = (state.consumedCalories - calories).clamp(0, 999999);
    state = state.copyWith(consumedCalories: newTotal);
  }

  /// Resetea el contador de calorías
  void reset() {
    state = DailyCaloriesState();
  }

  /// Obtiene el porcentaje de calorías consumidas
  double getPercentage(int targetCalories) {
    if (targetCalories == 0) return 0;
    return (state.consumedCalories / targetCalories) * 100;
  }
}

/// Provider de calorías diarias
final dailyCaloriesProvider =
    StateNotifierProvider<DailyCaloriesNotifier, DailyCaloriesState>((ref) {
  return DailyCaloriesNotifier();
});
