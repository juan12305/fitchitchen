import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/recipe.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/entities/recipe_generation_options.dart';
import '../../domain/repositories/recipe_repository.dart';
import '../datasources/gemini_datasource.dart';
import '../datasources/supabase_recipe_datasource.dart';
import '../datasources/hive_recipe_datasource.dart';
import '../models/recipe_model.dart';
import '../models/recipe_hive_model.dart';

/// Helper para convertir lista a string delimitado
String _stringifyList(List<String> list) => list.join('|||');

/// Implementación del repositorio de recetas con cache local
class RecipeRepositoryImpl implements RecipeRepository {
  final GeminiDataSource geminiDataSource;
  final SupabaseRecipeDataSource supabaseDataSource;
  final HiveRecipeDataSource hiveDataSource;

  RecipeRepositoryImpl(
    this.geminiDataSource,
    this.supabaseDataSource,
    this.hiveDataSource,
  );

  @override
  Future<Either<Failure, List<Recipe>>> generateRecipes(
    UserProfile profile, {
    RecipeGenerationOptions? options,
  }) async {
    try {
      // 1. Generar recetas con Gemini
      final recipesData = await geminiDataSource.generateRecipes(
        profile,
        options: options,
      );

      // 2. Convertir a modelos y agregar metadata
      final now = DateTime.now().toIso8601String();
      final mealType = options?.mealType.value ?? 'lunch';
      final models = recipesData.map((data) {
        return RecipeModel(
          id: '', // Supabase generará el ID
          title: data['title'] as String,
          ingredients: _stringifyList(
            (data['ingredients'] as List).cast<String>(),
          ),
          instructions: _stringifyList(
            (data['instructions'] as List).cast<String>(),
          ),
          calories: data['calories'] as int,
          macronutrient: data['macronutrient'] as String,
          userId: profile.id,
          createdAt: now,
          mealType: mealType,
        );
      }).toList();

      // 3. Guardar en Supabase
      await supabaseDataSource.saveRecipes(models);

      // 4. Obtener las recetas guardadas (con IDs generados)
      final savedRecipes = await supabaseDataSource.getRecipes(profile.id);

      // 5. Convertir a entidades
      final recipes = savedRecipes.map((m) => m.toEntity()).toList();

      // 6. Guardar en cache local (Hive)
      final hiveModels = recipes
          .map((r) => RecipeHiveModel.fromEntity(r))
          .toList();
      await hiveDataSource.saveRecipes(hiveModels);

      return Right(recipes);
    } catch (e) {
      return Left(AIFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Recipe>>> getRecipes(String userId) async {
    try {
      // Estrategia: Intentar obtener de Supabase y actualizar cache
      // Si falla, devolver desde cache local
      try {
        final models = await supabaseDataSource.getRecipes(userId);
        final recipes = models.map((m) => m.toEntity()).toList();

        // Actualizar cache local con datos frescos
        final hiveModels = recipes
            .map((r) => RecipeHiveModel.fromEntity(r))
            .toList();
        await hiveDataSource.saveRecipes(hiveModels);

        return Right(recipes);
      } catch (e) {
        // Si falla la conexión, intentar obtener desde cache
        final cachedModels = hiveDataSource.getRecipes(userId);
        if (cachedModels.isNotEmpty) {
          final recipes = cachedModels.map((m) => m.toEntity()).toList();
          return Right(recipes);
        }
        // Si no hay cache, devolver el error original
        rethrow;
      }
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Recipe>> getRecipeById(String recipeId) async {
    try {
      final model = await supabaseDataSource.getRecipeById(recipeId);
      return Right(model.toEntity());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteRecipe(String recipeId) async {
    try {
      await supabaseDataSource.deleteRecipe(recipeId);
      // También eliminar de cache local
      await hiveDataSource.deleteRecipe(recipeId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> toggleFavorite(
    String recipeId,
    bool isFavorite,
  ) async {
    try {
      // Actualizar en Supabase
      await supabaseDataSource.toggleFavorite(recipeId, isFavorite);

      // Actualizar en cache local
      final cachedRecipe = hiveDataSource.getRecipeById(recipeId);
      if (cachedRecipe != null) {
        final updatedRecipe = RecipeHiveModel(
          id: cachedRecipe.id,
          title: cachedRecipe.title,
          ingredients: cachedRecipe.ingredients,
          instructions: cachedRecipe.instructions,
          calories: cachedRecipe.calories,
          macronutrient: cachedRecipe.macronutrient,
          userId: cachedRecipe.userId,
          createdAt: cachedRecipe.createdAt,
          isFavorite: isFavorite,
          isPublic: cachedRecipe.isPublic,
          shareCode: cachedRecipe.shareCode,
          timesShared: cachedRecipe.timesShared,
        );
        await hiveDataSource.updateRecipe(updatedRecipe);
      }

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Recipe>>> getFavoriteRecipes(
    String userId,
  ) async {
    try {
      // Intentar obtener de Supabase
      try {
        final models = await supabaseDataSource.getFavoriteRecipes(userId);
        final recipes = models.map((m) => m.toEntity()).toList();
        return Right(recipes);
      } catch (e) {
        // Si falla, obtener desde cache
        final cachedModels = hiveDataSource.getFavoriteRecipes(userId);
        if (cachedModels.isNotEmpty) {
          final recipes = cachedModels.map((m) => m.toEntity()).toList();
          return Right(recipes);
        }
        rethrow;
      }
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Recipe>>> getRecipesByMealType(
    String userId,
    MealType mealType, {
    int limit = 10,
  }) async {
    try {
      final models = await supabaseDataSource.getRecipesByMealType(
        userId: userId,
        mealType: mealType.value,
        limit: limit,
      );

      final recipes = models.map((m) => m.toEntity()).toList();
      return Right(recipes);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
