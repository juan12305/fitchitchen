// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'FitKitchen';

  @override
  String get hello => 'Hola';

  @override
  String get settings => 'Configuración';

  @override
  String get profile => 'Perfil';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get delete => 'Eliminar';

  @override
  String get search => 'Buscar';

  @override
  String get generate => 'Generar';

  @override
  String get reset => 'Resetear';

  @override
  String get history => 'Historial';

  @override
  String get achievements => 'Logros';

  @override
  String get calculators => 'Calculadoras';

  @override
  String get articles => 'Artículos';

  @override
  String get personalizedMealPlanner => 'Planificador de Comidas Personalizado';

  @override
  String get controlCaloriesAndMacros =>
      'Controla tus calorías y macros en un solo lugar';

  @override
  String get generateRecipes => 'Generar Recetas';

  @override
  String get generating => 'Generando...';

  @override
  String get searchRecipesOrIngredients => 'Buscar recetas o ingredientes';

  @override
  String get recipes => 'recetas';

  @override
  String get noRecipesYet => 'No hay recetas aún';

  @override
  String get generateFirstRecipes =>
      'Genera tus primeras recetas personalizadas';

  @override
  String get noRecipesFound => 'No se encontraron recetas';

  @override
  String get tryDifferentSearch => 'Intenta con otra búsqueda o filtro';

  @override
  String get dailyProgress => 'Progreso Diario';

  @override
  String get calories => 'Calorías';

  @override
  String get protein => 'Proteína';

  @override
  String get carbs => 'Carbohidratos';

  @override
  String get fats => 'Grasas';

  @override
  String get kcal => 'kcal';

  @override
  String get breakfast => 'Desayuno';

  @override
  String get lunch => 'Almuerzo';

  @override
  String get dinner => 'Cena';

  @override
  String get snack => 'Snack';

  @override
  String get recipeDetail => 'Detalle de Receta';

  @override
  String get markAsConsumed => 'Marcar como consumida';

  @override
  String get recipeMarkedAsConsumed => 'Receta marcada como consumida';

  @override
  String get generationOptions => 'Opciones de Generación';

  @override
  String get recipeFocus => 'Enfoque de las recetas:';

  @override
  String get mealType => 'Tipo de comida:';

  @override
  String get numberOfRecipes => 'Número de recetas:';

  @override
  String get balanced => 'Balanceadas';

  @override
  String get lowCalorie => 'Bajas en Calorías';

  @override
  String get highProtein => 'Altas en Proteínas';

  @override
  String get lowCarb => 'Bajas en Carbohidratos';

  @override
  String get highEnergy => 'Altas en Energía';

  @override
  String get balancedDesc => 'Equilibrio perfecto de nutrientes';

  @override
  String get lowCalorieDesc => '300-400 kcal por porción';

  @override
  String get highProteinDesc => '+30g de proteína por porción';

  @override
  String get lowCarbDesc => 'Máximo 20g de carbohidratos';

  @override
  String get highEnergyDesc => '600-800 kcal por porción';

  @override
  String get resetProgress => 'Resetear Progreso';

  @override
  String get resetConfirmTitle => 'Resetear Progreso';

  @override
  String get resetConfirmMessage =>
      '¿Estás seguro de que quieres eliminar todas las recetas de hoy y reiniciar tu progreso diario?\n\nEsta acción no se puede deshacer.';

  @override
  String get resetSuccessMessage => 'Progreso diario reseteado correctamente';

  @override
  String resetErrorMessage(String error) {
    return 'Error al resetear: $error';
  }

  @override
  String recipesGenerated(int count, String focus) {
    return '¡$count recetas $focus generadas!';
  }

  @override
  String get errorGeneratingRecipes => 'Error al generar recetas';

  @override
  String get profileNotFound => 'Error: Perfil no encontrado';

  @override
  String get alreadyConsumed => 'Ya consumida';

  @override
  String get objective => 'Objetivo';

  @override
  String get loseWeight => 'Bajar de Peso';

  @override
  String get gainMuscle => 'Ganar Músculo';

  @override
  String get gainWeight => 'Subir de Peso';

  @override
  String get maintain => 'Mantener';

  @override
  String get language => 'Idioma';

  @override
  String get english => 'Inglés';

  @override
  String get spanish => 'Español';

  @override
  String get changeLanguage => 'Cambiar Idioma';
}
