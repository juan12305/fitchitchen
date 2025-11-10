import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/recipe_provider.dart';

/// Chip para filtrar solo recetas favoritas
class FavoritesFilterChip extends ConsumerWidget {
  const FavoritesFilterChip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showOnlyFavorites = ref.watch(
      recipeProvider.select((s) => s.showOnlyFavorites),
    );

    final theme = Theme.of(context);
    final accent = showOnlyFavorites
        ? Colors.redAccent
        : theme.colorScheme.onSurface;

    return FilterChip(
      label: Text(
        'Solo favoritos',
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: accent.withOpacity(showOnlyFavorites ? 1 : 0.7),
        ),
      ),
      selected: showOnlyFavorites,
      onSelected: (_) {
        ref.read(recipeProvider.notifier).toggleFavoritesFilter();
      },
      avatar: Icon(
        showOnlyFavorites ? Icons.favorite : Icons.favorite_border,
        size: 18,
        color: accent,
      ),
      showCheckmark: false,
      backgroundColor: theme.colorScheme.surface,
      selectedColor: accent.withOpacity(0.15),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: StadiumBorder(
        side: BorderSide(
          color: accent.withOpacity(showOnlyFavorites ? 0.4 : 0.1),
        ),
      ),
    );
  }
}
