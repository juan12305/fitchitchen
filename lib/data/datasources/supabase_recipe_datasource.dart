import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/recipe_model.dart';

/// DataSource para operaciones de recetas con Supabase
class SupabaseRecipeDataSource {
  final SupabaseClient client;

  SupabaseRecipeDataSource(this.client);

  /// Guarda una receta en la base de datos
  Future<void> saveRecipe(RecipeModel recipe) async {
    try {
      final json = recipe.toJson();
      // Remover el ID si está vacío para que Supabase lo genere automáticamente
      if (json['id'] == null || json['id'] == '') {
        json.remove('id');
      }
      await client.from('foodrecipes').insert(json);
    } catch (e) {
      throw Exception('Error al guardar la receta: $e');
    }
  }

  /// Guarda múltiples recetas
  Future<void> saveRecipes(List<RecipeModel> recipes) async {
    try {
      final data = recipes.map((r) {
        final json = r.toJson();
        // Remover el ID si está vacío para que Supabase lo genere automáticamente
        if (json['id'] == null || json['id'] == '') {
          json.remove('id');
        }
        return json;
      }).toList();

      // Debug: verificar el user_id que se está enviando
      if (data.isNotEmpty) {
        print(
          'DEBUG: Intentando guardar ${data.length} recetas con user_id: ${data.first['user_id']}',
        );
      }

      await client.from('foodrecipes').insert(data);
    } catch (e) {
      throw Exception(
        'Error al guardar las recetas (verifica que el user_id existe en auth.users): $e',
      );
    }
  }

  /// Obtiene todas las recetas del usuario
  Future<List<RecipeModel>> getRecipes(String userId) async {
    try {
      print('DEBUG: Intentando obtener recetas para user_id: $userId');

      final response = await client
          .from('foodrecipes')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      print(
        'DEBUG: Recibidas ${(response as List).length} recetas de Supabase',
      );

      return (response as List)
          .map((json) => RecipeModel.fromJson(json))
          .toList();
    } catch (e) {
      print('DEBUG ERROR al obtener recetas: $e');
      throw Exception('Error al obtener las recetas: $e');
    }
  }

  /// Obtiene una receta específica por ID
  Future<RecipeModel> getRecipeById(String recipeId) async {
    try {
      final response = await client
          .from('foodrecipes')
          .select()
          .eq('id', recipeId)
          .single();

      return RecipeModel.fromJson(response);
    } catch (e) {
      throw Exception('Error al obtener la receta: $e');
    }
  }

  /// Elimina una receta
  Future<void> deleteRecipe(String recipeId) async {
    try {
      await client.from('foodrecipes').delete().eq('id', recipeId);
    } catch (e) {
      throw Exception('Error al eliminar la receta: $e');
    }
  }

  /// Marca/desmarca una receta como favorita
  Future<void> toggleFavorite(String recipeId, bool isFavorite) async {
    try {
      await client
          .from('foodrecipes')
          .update({'is_favorite': isFavorite})
          .eq('id', recipeId);
    } catch (e) {
      throw Exception('Error al actualizar favorito: $e');
    }
  }

  /// Obtiene solo las recetas favoritas del usuario
  Future<List<RecipeModel>> getFavoriteRecipes(String userId) async {
    try {
      final response = await client
          .from('foodrecipes')
          .select()
          .eq('user_id', userId)
          .eq('is_favorite', true)
          .order('created_at', ascending: false);

      return (response as List)
          .map((json) => RecipeModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Error al obtener recetas favoritas: $e');
    }
  }

  /// Obtiene recetas filtradas por tipo de comida usando la funcion RPC
  Future<List<RecipeModel>> getRecipesByMealType({
    required String userId,
    required String mealType,
    int limit = 10,
  }) async {
    try {
      final response = await client.rpc(
        'get_recipes_by_meal_type',
        params: {
          'p_user_id': userId,
          'p_meal_type': mealType,
          'p_limit': limit,
        },
      );

      if (response == null) {
        return [];
      }

      return (response as List)
          .map(
            (json) =>
                RecipeModel.fromJson(Map<String, dynamic>.from(json as Map)),
          )
          .toList();
    } catch (e) {
      final response = await client
          .from('foodrecipes')
          .select()
          .eq('user_id', userId)
          .eq('meal_type', mealType)
          .order('created_at', ascending: false)
          .limit(limit);

      return (response as List)
          .map((json) => RecipeModel.fromJson(json))
          .toList();
    }
  }
}
