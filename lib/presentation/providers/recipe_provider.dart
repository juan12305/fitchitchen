import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/di/injection.dart';
import '../../domain/entities/recipe.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/entities/recipe_generation_options.dart';
import '../../domain/usecases/generate_recipes.dart';
import '../../domain/usecases/get_recipes.dart';
import '../../domain/usecases/toggle_favorite.dart';

/// Estado de las recetas
class RecipeState {
  final bool isLoading;
  final List<Recipe> recipes;
  final String? error;
  final bool isGenerating;
  final bool showOnlyFavorites;
  final String searchQuery;

  RecipeState({
    this.isLoading = false,
    this.recipes = const [],
    this.error,
    this.isGenerating = false,
    this.showOnlyFavorites = false,
    this.searchQuery = '',
  });

  RecipeState copyWith({
    bool? isLoading,
    List<Recipe>? recipes,
    String? error,
    bool? isGenerating,
    bool? showOnlyFavorites,
    String? searchQuery,
  }) {
    return RecipeState(
      isLoading: isLoading ?? this.isLoading,
      recipes: recipes ?? this.recipes,
      error: error,
      isGenerating: isGenerating ?? this.isGenerating,
      showOnlyFavorites: showOnlyFavorites ?? this.showOnlyFavorites,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  /// Obtiene las recetas filtradas según el estado actual
  List<Recipe> get filteredRecipes {
    var filtered = recipes;

    if (showOnlyFavorites) {
      filtered = filtered.where((r) => r.isFavorite).toList();
    }

    if (searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      filtered = filtered.where((r) {
        return r.title.toLowerCase().contains(query) ||
            r.ingredients.any((i) => i.toLowerCase().contains(query)) ||
            r.macronutrient.toLowerCase().contains(query);
      }).toList();
    }

    return filtered;
  }
}

/// Notificador de recetas
class RecipeNotifier extends StateNotifier<RecipeState> {
  final GenerateRecipes generateRecipesUseCase;
  final GetRecipes getRecipesUseCase;
  final ToggleFavorite toggleFavoriteUseCase;

  RecipeNotifier({
    required this.generateRecipesUseCase,
    required this.getRecipesUseCase,
    required this.toggleFavoriteUseCase,
  }) : super(RecipeState());

  /// Genera nuevas recetas con IA
  Future<bool> generateRecipes(
    UserProfile profile, {
    RecipeGenerationOptions? options,
  }) async {
    state = state.copyWith(isGenerating: true, error: null);

    final result = await generateRecipesUseCase(profile, options: options);

    return result.fold(
      (failure) {
        state = state.copyWith(isGenerating: false, error: failure.message);
        return false;
      },
      (newRecipes) {
        final updatedRecipes = [...newRecipes, ...state.recipes];
        state = state.copyWith(
          isGenerating: false,
          recipes: updatedRecipes,
          error: null,
        );
        return true;
      },
    );
  }

  /// Obtiene todas las recetas del usuario
  Future<void> loadRecipes(String userId) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final result = await getRecipesUseCase(userId);

      result.fold(
        (failure) {
          state = state.copyWith(isLoading: false, error: failure.message);
        },
        (recipes) {
          state = state.copyWith(
            isLoading: false,
            recipes: recipes,
            error: null,
          );
        },
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Error inesperado: $e');
    }
  }

  void clearRecipes() {
    state = RecipeState();
  }

  Future<void> toggleFavorite(String recipeId, bool isFavorite) async {
    final result = await toggleFavoriteUseCase(recipeId, isFavorite);

    result.fold((failure) => state = state.copyWith(error: failure.message), (
      _,
    ) {
      final updatedRecipes = state.recipes.map((recipe) {
        if (recipe.id == recipeId) {
          return recipe.copyWith(isFavorite: isFavorite);
        }
        return recipe;
      }).toList();

      state = state.copyWith(recipes: updatedRecipes, error: null);
    });
  }

  void toggleFavoritesFilter() {
    state = state.copyWith(showOnlyFavorites: !state.showOnlyFavorites);
  }

  void updateSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void clearSearch() {
    state = state.copyWith(searchQuery: '');
  }
}

final recipeProvider = StateNotifierProvider<RecipeNotifier, RecipeState>((
  ref,
) {
  return RecipeNotifier(
    generateRecipesUseCase: getIt<GenerateRecipes>(),
    getRecipesUseCase: getIt<GetRecipes>(),
    toggleFavoriteUseCase: getIt<ToggleFavorite>(),
  );
});
