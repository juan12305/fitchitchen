// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'FitKitchen';

  @override
  String get hello => 'Hello';

  @override
  String get settings => 'Settings';

  @override
  String get profile => 'Profile';

  @override
  String get logout => 'Logout';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get search => 'Search';

  @override
  String get generate => 'Generate';

  @override
  String get reset => 'Reset';

  @override
  String get history => 'History';

  @override
  String get achievements => 'Achievements';

  @override
  String get calculators => 'Calculators';

  @override
  String get articles => 'Articles';

  @override
  String get personalizedMealPlanner => 'Personalized Meal Planner';

  @override
  String get controlCaloriesAndMacros =>
      'Control your calories and macros in one place';

  @override
  String get generateRecipes => 'Generate Recipes';

  @override
  String get generating => 'Generating...';

  @override
  String get searchRecipesOrIngredients => 'Search recipes or ingredients';

  @override
  String get recipes => 'recipes';

  @override
  String get noRecipesYet => 'No recipes yet';

  @override
  String get generateFirstRecipes => 'Generate your first personalized recipes';

  @override
  String get noRecipesFound => 'No recipes found';

  @override
  String get tryDifferentSearch => 'Try a different search or filter';

  @override
  String get dailyProgress => 'Daily Progress';

  @override
  String get calories => 'Calories';

  @override
  String get protein => 'Protein';

  @override
  String get carbs => 'Carbs';

  @override
  String get fats => 'Fats';

  @override
  String get kcal => 'kcal';

  @override
  String get breakfast => 'Breakfast';

  @override
  String get lunch => 'Lunch';

  @override
  String get dinner => 'Dinner';

  @override
  String get snack => 'Snack';

  @override
  String get recipeDetail => 'Recipe Detail';

  @override
  String get markAsConsumed => 'Mark as consumed';

  @override
  String get recipeMarkedAsConsumed => 'Recipe marked as consumed';

  @override
  String get generationOptions => 'Generation Options';

  @override
  String get recipeFocus => 'Recipe focus:';

  @override
  String get mealType => 'Meal type:';

  @override
  String get numberOfRecipes => 'Number of recipes:';

  @override
  String get balanced => 'Balanced';

  @override
  String get lowCalorie => 'Low Calorie';

  @override
  String get highProtein => 'High Protein';

  @override
  String get lowCarb => 'Low Carb';

  @override
  String get highEnergy => 'High Energy';

  @override
  String get balancedDesc => 'Perfect balance of nutrients';

  @override
  String get lowCalorieDesc => '300-400 kcal per serving';

  @override
  String get highProteinDesc => '+30g protein per serving';

  @override
  String get lowCarbDesc => 'Maximum 20g carbs';

  @override
  String get highEnergyDesc => '600-800 kcal per serving';

  @override
  String get resetProgress => 'Reset Progress';

  @override
  String get resetConfirmTitle => 'Reset Progress';

  @override
  String get resetConfirmMessage =>
      'Are you sure you want to delete all today\'s recipes and reset your daily progress?\n\nThis action cannot be undone.';

  @override
  String get resetSuccessMessage => 'Daily progress reset successfully';

  @override
  String resetErrorMessage(String error) {
    return 'Error resetting: $error';
  }

  @override
  String recipesGenerated(int count, String focus) {
    return '$count $focus recipes generated!';
  }

  @override
  String get errorGeneratingRecipes => 'Error generating recipes';

  @override
  String get profileNotFound => 'Error: Profile not found';

  @override
  String get alreadyConsumed => 'Already consumed';

  @override
  String get objective => 'Objective';

  @override
  String get loseWeight => 'Lose Weight';

  @override
  String get gainMuscle => 'Gain Muscle';

  @override
  String get gainWeight => 'Gain Weight';

  @override
  String get maintain => 'Maintain';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get spanish => 'Spanish';

  @override
  String get changeLanguage => 'Change Language';
}
