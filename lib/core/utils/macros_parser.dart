/// Parser para extraer macronutrientes desde el string de una receta
class MacrosParser {
  /// Extrae los valores de proteínas, carbohidratos y grasas desde un string
  /// Formato esperado: "Proteínas: 30g, Carbohidratos: 50g, Grasas: 15g"
  static MacroValues parse(String macronutrient) {
    double protein = 0;
    double carbs = 0;
    double fats = 0;

    try {
      // Normalizar el string
      final normalized = macronutrient.toLowerCase();

      // Buscar proteínas
      final proteinMatch = RegExp(r'prote[ií]nas?:\s*(\d+\.?\d*)g?').firstMatch(normalized);
      if (proteinMatch != null) {
        protein = double.tryParse(proteinMatch.group(1) ?? '0') ?? 0;
      }

      // Buscar carbohidratos
      final carbsMatch = RegExp(r'carbohidratos?:\s*(\d+\.?\d*)g?').firstMatch(normalized);
      if (carbsMatch != null) {
        carbs = double.tryParse(carbsMatch.group(1) ?? '0') ?? 0;
      }

      // Buscar grasas
      final fatsMatch = RegExp(r'grasas?:\s*(\d+\.?\d*)g?').firstMatch(normalized);
      if (fatsMatch != null) {
        fats = double.tryParse(fatsMatch.group(1) ?? '0') ?? 0;
      }
    } catch (e) {
      // Si falla el parsing, devolver valores en 0
    }

    return MacroValues(
      protein: protein,
      carbs: carbs,
      fats: fats,
    );
  }
}

/// Valores de macronutrientes
class MacroValues {
  final double protein;
  final double carbs;
  final double fats;

  const MacroValues({
    required this.protein,
    required this.carbs,
    required this.fats,
  });

  @override
  String toString() {
    return 'Proteínas: ${protein.toStringAsFixed(1)}g, '
        'Carbohidratos: ${carbs.toStringAsFixed(1)}g, '
        'Grasas: ${fats.toStringAsFixed(1)}g';
  }
}
