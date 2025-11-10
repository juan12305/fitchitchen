import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/recipe_provider.dart';

/// Barra de búsqueda para recetas
class RecipeSearchBar extends ConsumerWidget {
  const RecipeSearchBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchQuery = ref.watch(recipeProvider.select((s) => s.searchQuery));
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final fillColor = isDark
        ? theme.colorScheme.surface
        : theme.colorScheme.background;
    final iconColor = theme.colorScheme.onSurface.withOpacity(0.7);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: TextField(
        style: TextStyle(color: theme.colorScheme.onSurface, fontSize: 16),
        onChanged: (value) {
          ref.read(recipeProvider.notifier).updateSearchQuery(value);
        },
        decoration: InputDecoration(
          hintText: 'Buscar recetas o ingredientes',
          hintStyle: TextStyle(
            color: theme.colorScheme.onSurface.withOpacity(0.5),
            fontSize: 16,
          ),
          prefixIcon: Icon(Icons.search_rounded, color: iconColor),
          suffixIcon: searchQuery.isNotEmpty
              ? IconButton(
                  icon: Icon(Icons.close_rounded, color: iconColor),
                  onPressed: () {
                    ref.read(recipeProvider.notifier).clearSearch();
                  },
                )
              : IconButton(
                  icon: Icon(Icons.tune_rounded, color: iconColor),
                  onPressed: () {
                    ref.read(recipeProvider.notifier).toggleFavoritesFilter();
                  },
                ),
          filled: true,
          fillColor: fillColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(32),
            borderSide: BorderSide(color: theme.dividerColor.withOpacity(0.2)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(32),
            borderSide: BorderSide(color: theme.dividerColor.withOpacity(0.2)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(32),
            borderSide: BorderSide(
              color: theme.colorScheme.primary,
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}
