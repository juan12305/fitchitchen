import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../repositories/recipe_repository.dart';

/// Use case para marcar/desmarcar una receta como favorita
class ToggleFavorite {
  final RecipeRepository repository;

  ToggleFavorite(this.repository);

  Future<Either<Failure, void>> call(String recipeId, bool isFavorite) {
    return repository.toggleFavorite(recipeId, isFavorite);
  }
}
