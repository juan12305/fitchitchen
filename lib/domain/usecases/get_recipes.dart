import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/recipe.dart';
import '../repositories/recipe_repository.dart';

/// Caso de uso para obtener todas las recetas del usuario
class GetRecipes {
  final RecipeRepository repository;

  GetRecipes(this.repository);

  Future<Either<Failure, List<Recipe>>> call(String userId) async {
    return await repository.getRecipes(userId);
  }
}
