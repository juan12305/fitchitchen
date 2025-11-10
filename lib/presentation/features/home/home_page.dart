import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/entities/recipe_generation_options.dart';
import '../../../domain/entities/user_profile.dart';
import '../../../l10n/app_localizations.dart';
import '../../providers/auth_provider.dart';
import '../../providers/profile_provider.dart';
import '../../providers/recipe_provider.dart';
import '../../providers/daily_log_provider.dart';
import '../../routes/app_routes.dart';
import '../../widgets/recipe_search_bar.dart';
import '../../widgets/favorites_filter_chip.dart';
import '../../widgets/recipe_generation_dialog.dart';
import '../../widgets/recipe_card.dart';
import '../../widgets/daily_progress_bar.dart';
import '../recipe_detail/recipe_detail_page.dart';
import '../calculators/calculators_hub_page.dart';
import '../articles/articles_page.dart';
import '../achievements/achievements_page.dart';
import '../history/history_page.dart';

/// Pantalla principal rediseñada con el estilo del planner de comidas
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => _loadInitialData());
  }

  Future<void> _loadInitialData() async {
    final userId = ref.read(authProvider).userId;
    if (userId == null) return;

    final profile = await _ensureProfileLoaded(userId);
    if (profile != null) {
      // Inicializar el daily log
      await ref.read(dailyLogProvider.notifier).ensureTodayLog(profile);
    }
    await ref.read(recipeProvider.notifier).loadRecipes(userId);
  }

  Future<void> _generateRecipes() async {
    final l10n = AppLocalizations.of(context)!;
    final profile = ref.read(profileProvider).profile;
    if (profile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.profileNotFound)),
      );
      return;
    }

    final options = await showDialog<RecipeGenerationOptions>(
      context: context,
      builder: (_) => const RecipeGenerationDialog(),
    );

    if (options == null) return;

    final success = await ref
        .read(recipeProvider.notifier)
        .generateRecipes(profile, options: options);

    if (!mounted) return;

    if (success) {
      await ref.read(recipeProvider.notifier).loadRecipes(profile.id);
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.recipesGenerated(options.numberOfRecipes, options.focusDisplayName.toLowerCase()),
          ),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      final error = ref.read(recipeProvider).error;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error ?? l10n.errorGeneratingRecipes),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _resetDailyProgress() async {
    final l10n = AppLocalizations.of(context)!;
    final profile = ref.read(profileProvider).profile;
    if (profile == null) return;

    // Mostrar diálogo de confirmación
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.resetConfirmTitle),
        content: Text(l10n.resetConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: Text(l10n.reset),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    try {
      // Resetear daily log y recetas
      await ref.read(dailyLogProvider.notifier).resetToday(profile);

      // Recargar recetas
      await ref.read(recipeProvider.notifier).loadRecipes(profile.id);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.resetSuccessMessage),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.resetErrorMessage(e.toString())),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _openPage(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  Future<UserProfile?> _ensureProfileLoaded(String userId) async {
    var profile = ref.read(profileProvider).profile;
    if (profile != null) return profile;

    await ref.read(profileProvider.notifier).loadProfile(userId);
    return ref.read(profileProvider).profile;
  }

  @override
  Widget build(BuildContext context) {
    final recipeState = ref.watch(recipeProvider);
    final profileState = ref.watch(profileProvider);
    final dailyLogState = ref.watch(dailyLogProvider);
    final theme = Theme.of(context);
    final subtitleColor = theme.colorScheme.onSurface.withOpacity(0.6);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadInitialData,
          color: theme.colorScheme.primary,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTopBar(profileState),
                      const SizedBox(height: 24),
                      Text(
                        AppLocalizations.of(context)!.personalizedMealPlanner,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppLocalizations.of(context)!.controlCaloriesAndMacros,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: subtitleColor,
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildActionButtons(recipeState),
                      const SizedBox(height: 12),
                      _buildQuickActions(),
                    ],
                  ),
                ),
              ),
              // Barra de progreso diario
              if (dailyLogState.todayLog != null)
                SliverToBoxAdapter(
                  child: DailyProgressBar(
                    dailyLog: dailyLogState.todayLog!,
                    onTap: () => _openPage(const HistoryPage()),
                  ),
                ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const SizedBox(height: 16),
                      const RecipeSearchBar(),
                      const SizedBox(height: 8),
                      _buildFilterRow(recipeState),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
              SliverFillRemaining(child: _buildRecipesList(recipeState)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(ProfileState profileState) {
    final profile = profileState.profile;
    final initials = profile != null && profile.name.isNotEmpty
        ? profile.name.trim().split(' ').map((e) => e[0]).take(2).join()
        : 'FK';
    final theme = Theme.of(context);
    final secondaryText = theme.colorScheme.onSurface.withOpacity(0.6);

    return Row(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: theme.colorScheme.surface,
          child: Text(
            initials.toUpperCase(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.deepOrange,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${AppLocalizations.of(context)!.hello}, ${profile?.name ?? 'usuario'}',
              style: theme.textTheme.titleMedium,
            ),
            Text(
              profile?.objective.displayName ?? '',
              style: theme.textTheme.bodySmall?.copyWith(color: secondaryText),
            ),
          ],
        ),
        const Spacer(),
        IconButton(
          tooltip: AppLocalizations.of(context)!.achievements,
          icon: const Icon(Icons.emoji_events_outlined),
          onPressed: () => _openPage(const AchievementsPage()),
        ),
        IconButton(
          tooltip: AppLocalizations.of(context)!.settings,
          icon: const Icon(Icons.settings_outlined),
          onPressed: () => Navigator.of(context).pushNamed(AppRoutes.settings),
        ),
      ],
    );
  }

  Widget _buildActionButtons(RecipeState recipeState) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: recipeState.isGenerating ? null : _generateRecipes,
            icon: recipeState.isGenerating
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.auto_awesome),
            label: Text(
              recipeState.isGenerating ? l10n.generating : l10n.generateRecipes,
              style: const TextStyle(fontSize: 15),
            ),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: theme.colorScheme.primary,
              foregroundColor: theme.colorScheme.onPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions() {
    final theme = Theme.of(context);
    final surface = theme.colorScheme.surface;
    final l10n = AppLocalizations.of(context)!;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _QuickActionChip(
          icon: Icons.calculate_outlined,
          label: l10n.calculators,
          onTap: () => _openPage(const CalculatorsHubPage()),
          background: surface,
        ),
        _QuickActionChip(
          icon: Icons.article_outlined,
          label: l10n.articles,
          onTap: () => _openPage(const ArticlesPage()),
          background: surface,
        ),
        _QuickActionChip(
          icon: Icons.history_outlined,
          label: l10n.history,
          onTap: () => _openPage(const HistoryPage()),
          background: surface,
        ),
        _QuickActionChip(
          icon: Icons.restart_alt,
          label: l10n.reset,
          onTap: _resetDailyProgress,
          background: theme.colorScheme.errorContainer,
          foreground: theme.colorScheme.onErrorContainer,
        ),
      ],
    );
  }

  Widget _buildFilterRow(RecipeState recipeState) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          const FavoritesFilterChip(),
          const SizedBox(width: 12),
          Text(
            '${recipeState.filteredRecipes.length} ${l10n.recipes}',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecipesList(RecipeState recipeState) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    if (recipeState.isLoading && recipeState.recipes.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (recipeState.error != null) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.redAccent),
            const SizedBox(height: 12),
            Text(recipeState.error!, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _loadInitialData,
              child: Text(l10n.reset),
            ),
          ],
        ),
      );
    }

    final recipes = recipeState.filteredRecipes;
    if (recipes.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.restaurant_outlined,
              size: 72,
              color: theme.colorScheme.onSurface.withOpacity(0.4),
            ),
            const SizedBox(height: 16),
            Text(l10n.noRecipesYet, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              l10n.generateFirstRecipes,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: recipes.length,
      itemBuilder: (context, index) {
        final recipe = recipes[index];
        return RecipeCard(
          recipe: recipe,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => RecipeDetailPage(recipe: recipe),
              ),
            );
          },
        );
      },
    );
  }
}

class _QuickActionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? background;
  final Color? foreground;

  const _QuickActionChip({
    required this.icon,
    required this.label,
    required this.onTap,
    this.background,
    this.foreground,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconColor = foreground ?? theme.colorScheme.primary;
    final textColor = foreground ?? theme.colorScheme.onSurface;

    return ActionChip(
      avatar: Icon(icon, size: 18, color: iconColor),
      label: Text(
        label,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
      onPressed: onTap,
      backgroundColor: background ?? theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.dividerColor.withOpacity(0.2)),
      ),
    );
  }
}
