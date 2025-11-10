import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/recipe.dart';
import '../providers/recipe_provider.dart';

/// Botón para marcar/desmarcar receta como favorita
class FavoriteButton extends ConsumerWidget {
  final Recipe recipe;
  final double iconSize;

  const FavoriteButton({
    super.key,
    required this.recipe,
    this.iconSize = 24.0,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      icon: Icon(
        recipe.isFavorite ? Icons.favorite : Icons.favorite_border,
        color: recipe.isFavorite ? Colors.red : null,
        size: iconSize,
      ),
      onPressed: () {
        ref
            .read(recipeProvider.notifier)
            .toggleFavorite(recipe.id, !recipe.isFavorite);

        // Mostrar snackbar
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              recipe.isFavorite
                  ? 'Receta removida de favoritos'
                  : 'Receta agregada a favoritos',
            ),
            duration: const Duration(seconds: 2),
          ),
        );
      },
    );
  }
}
