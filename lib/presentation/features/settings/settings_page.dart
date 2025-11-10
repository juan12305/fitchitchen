import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../l10n/app_localizations.dart';
import '../../providers/auth_provider.dart';
import '../../providers/profile_provider.dart';
import '../../providers/recipe_provider.dart';
import '../../providers/locale_provider.dart';
import '../../routes/app_routes.dart';

/// Pantalla de configuración
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  Future<void> _handleSignOut(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.logout),
        content: Text('${l10n.logout}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.logout),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(authProvider.notifier).signOut();
      ref.read(profileProvider.notifier).clearProfile();
      ref.read(recipeProvider.notifier).clearRecipes();

      if (context.mounted) {
        Navigator.of(context).pushReplacementNamed(AppRoutes.login);
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final profileState = ref.watch(profileProvider);
    final profile = profileState.profile;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settings),
      ),
      body: ListView(
        children: [
          // Información del perfil
          if (profile != null) ...[
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    child: Text(
                      profile.name.isNotEmpty
                          ? profile.name[0].toUpperCase()
                          : '?',
                      style: const TextStyle(
                        fontSize: 36,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    profile.name,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    profile.email,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Datos del perfil
            _buildSection(
              context,
              l10n.profile,
              [
                _buildInfoTile(
                  context,
                  Icons.flag,
                  l10n.objective,
                  profile.objective.displayName,
                ),
                _buildInfoTile(
                  context,
                  Icons.height,
                  'Altura',
                  '${profile.height} cm',
                ),
                _buildInfoTile(
                  context,
                  Icons.monitor_weight,
                  'Peso',
                  '${profile.weight} kg',
                ),
                _buildInfoTile(
                  context,
                  Icons.fitness_center,
                  'Actividad física',
                  '${profile.physicalActivity}/5',
                ),
                _buildInfoTile(
                  context,
                  Icons.restaurant,
                  'Comidas por día',
                  '${profile.meals}',
                ),
              ],
            ),
          ],
          const SizedBox(height: 16),
          // Opciones
          _buildSection(
            context,
            l10n.settings,
            [
              _buildLanguageTile(context, ref),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('Acerca de'),
                subtitle: const Text('Versión 1.0.0'),
                onTap: () {
                  showAboutDialog(
                    context: context,
                    applicationName: l10n.appTitle,
                    applicationVersion: '1.0.0',
                    applicationLegalese:
                        'Nutrición personalizada impulsada por IA',
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: Text(
                  l10n.logout,
                  style: const TextStyle(color: Colors.red),
                ),
                onTap: () => _handleSignOut(context, ref),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context,
    String title,
    List<Widget> children,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
        Card(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildInfoTile(
    BuildContext context,
    IconData icon,
    String title,
    String value,
  ) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: Text(
        value,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  Widget _buildLanguageTile(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final localeState = ref.watch(localeProvider);
    final currentLanguage = localeState.locale.languageCode == 'es' ? l10n.spanish : l10n.english;

    return ListTile(
      leading: const Icon(Icons.language),
      title: Text(l10n.language),
      subtitle: Text(currentLanguage),
      trailing: const Icon(Icons.chevron_right),
      onTap: () async {
        final selected = await showDialog<String>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(l10n.changeLanguage),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Text('🇪🇸', style: TextStyle(fontSize: 32)),
                  title: Text(l10n.spanish),
                  onTap: () => Navigator.pop(context, 'es'),
                  selected: localeState.locale.languageCode == 'es',
                ),
                ListTile(
                  leading: const Text('🇺🇸', style: TextStyle(fontSize: 32)),
                  title: Text(l10n.english),
                  onTap: () => Navigator.pop(context, 'en'),
                  selected: localeState.locale.languageCode == 'en',
                ),
              ],
            ),
          ),
        );

        if (selected != null) {
          await ref.read(localeProvider.notifier).setLocale(Locale(selected));
        }
      },
    );
  }
}
