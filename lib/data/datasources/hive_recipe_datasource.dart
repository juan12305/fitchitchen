import 'package:hive/hive.dart';
import '../models/recipe_hive_model.dart';

/// DataSource para operaciones de recetas con Hive (BD Local)
/// Usa Map<String, dynamic> para almacenamiento sin TypeAdapter
class HiveRecipeDataSource {
  static const String _boxName = 'recipes';
  late Box<Map> _recipeBox;

  /// Inicializa la box de Hive
  Future<void> init() async {
    _recipeBox = await Hive.openBox<Map>(_boxName);
  }

  /// Guarda una receta en la BD local
  Future<void> saveRecipe(RecipeHiveModel recipe) async {
    await _recipeBox.put(recipe.id, recipe.toMap());
  }

  /// Guarda múltiples recetas
  Future<void> saveRecipes(List<RecipeHiveModel> recipes) async {
    final Map<String, Map<String, dynamic>> entries = {
      for (var recipe in recipes) recipe.id: recipe.toMap()
    };
    await _recipeBox.putAll(entries);
  }

  /// Obtiene todas las recetas del usuario
  List<RecipeHiveModel> getRecipes(String userId) {
    final recipes = _recipeBox.values
        .map((map) => RecipeHiveModel.fromMap(Map<String, dynamic>.from(map)))
        .where((recipe) => recipe.userId == userId)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return recipes;
  }

  /// Obtiene una receta específica por ID
  RecipeHiveModel? getRecipeById(String recipeId) {
    final map = _recipeBox.get(recipeId);
    if (map == null) return null;
    return RecipeHiveModel.fromMap(Map<String, dynamic>.from(map));
  }

  /// Elimina una receta
  Future<void> deleteRecipe(String recipeId) async {
    await _recipeBox.delete(recipeId);
  }

  /// Elimina todas las recetas de un usuario
  Future<void> deleteAllRecipesForUser(String userId) async {
    final keysToDelete = <dynamic>[];

    for (var key in _recipeBox.keys) {
      final value = _recipeBox.get(key);
      if (value != null) {
        final map = Map<String, dynamic>.from(value);
        if (map['userId'] == userId) {
          keysToDelete.add(key);
        }
      }
    }

    await _recipeBox.deleteAll(keysToDelete);
  }

  /// Limpia toda la cache
  Future<void> clearCache() async {
    await _recipeBox.clear();
  }

  /// Verifica si hay recetas en cache para un usuario
  bool hasRecipesInCache(String userId) {
    return _recipeBox.values.any((map) {
      final recipeMap = Map<String, dynamic>.from(map);
      return recipeMap['userId'] == userId;
    });
  }

  /// Obtiene el número de recetas en cache
  int getRecipeCount(String userId) {
    return _recipeBox.values.where((map) {
      final recipeMap = Map<String, dynamic>.from(map);
      return recipeMap['userId'] == userId;
    }).length;
  }

  /// Actualiza una receta en cache
  Future<void> updateRecipe(RecipeHiveModel recipe) async {
    await _recipeBox.put(recipe.id, recipe.toMap());
  }

  /// Obtiene solo las recetas favoritas del usuario
  List<RecipeHiveModel> getFavoriteRecipes(String userId) {
    final recipes = _recipeBox.values
        .map((map) => RecipeHiveModel.fromMap(Map<String, dynamic>.from(map)))
        .where((recipe) => recipe.userId == userId && recipe.isFavorite)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return recipes;
  }
}
