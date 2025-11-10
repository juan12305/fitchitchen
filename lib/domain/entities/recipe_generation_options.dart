import 'recipe.dart';

/// Opciones para la generación de recetas con IA
class RecipeGenerationOptions {
  final String focus; // 'balanced', 'low_calorie', 'high_protein', 'low_carb', 'high_energy'
  final int numberOfRecipes;
  final MealType mealType;

  const RecipeGenerationOptions({
    this.focus = 'balanced',
    this.numberOfRecipes = 3,
    this.mealType = MealType.lunch,
  });

  String get focusDisplayName {
    switch (focus) {
      case 'low_calorie':
        return 'Bajas en calorías';
      case 'high_protein':
        return 'Altas en proteínas';
      case 'low_carb':
        return 'Bajas en carbohidratos';
      case 'high_energy':
        return 'Altas en energía';
      case 'balanced':
      default:
        return 'Balanceadas';
    }
  }

  String get promptSuffix {
    String focusText;
    switch (focus) {
      case 'low_calorie':
        focusText = 'Prioriza recetas bajas en calorías (300-400 kcal máximo). Usa ingredientes ligeros y métodos de cocción saludables.';
        break;
      case 'high_protein':
        focusText = 'Prioriza recetas altas en proteínas (mínimo 30g por porción). Incluye carnes magras, pescado, huevos y legumbres.';
        break;
      case 'low_carb':
        focusText = 'Prioriza recetas bajas en carbohidratos (máximo 20g). Enfócate en vegetales, proteínas y grasas saludables.';
        break;
      case 'high_energy':
        focusText = 'Prioriza recetas altas en calorías (600-800 kcal). Ideales para deportistas y quienes buscan aumentar masa muscular.';
        break;
      case 'balanced':
      default:
        focusText = 'Crea recetas balanceadas con buena distribución de macronutrientes.';
    }

    String mealTypeText;
    switch (mealType) {
      case MealType.breakfast:
        mealTypeText = 'Las recetas son para DESAYUNO. Incluye opciones nutritivas y energizantes para empezar el día (ej: huevos, avena, frutas, yogurt, pan integral).';
        break;
      case MealType.lunch:
        mealTypeText = 'Las recetas son para ALMUERZO. Incluye platos completos y balanceados con proteína, carbohidratos y vegetales.';
        break;
      case MealType.dinner:
        mealTypeText = 'Las recetas son para CENA. Incluye opciones más ligeras y fáciles de digerir, ideales para la noche.';
        break;
      case MealType.snack:
        mealTypeText = 'Las recetas son para SNACK/MERIENDA. Incluye opciones pequeñas, prácticas y nutritivas entre comidas principales.';
        break;
    }

    return '$focusText $mealTypeText';
  }
}
