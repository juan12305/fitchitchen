import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/recipe.dart';
import '../repositories/recipe_repository.dart';

/// Use case para obtener las recetas favoritas del usuario
class GetFavoriteRecipes {
  final RecipeRepository repository;

  GetFavoriteRecipes(this.repository);

  Future<Either<Failure, List<Recipe>>> call(String userId) {
    return repository.getFavoriteRecipes(userId);
  }
}
