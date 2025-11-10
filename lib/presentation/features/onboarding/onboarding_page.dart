import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/entities/user_profile.dart';
import '../../providers/auth_provider.dart';
import '../../providers/profile_provider.dart';
import '../../routes/app_routes.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/loading_overlay.dart';

/// Pantalla de Onboarding para configurar el perfil
class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();

  UserObjective _selectedObjective = UserObjective.maintain;
  int _physicalActivity = 3;
  int _meals = 3;

  @override
  void dispose() {
    _nameController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  Future<void> _handleSaveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final userId = ref.read(authProvider).userId;
    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error: Usuario no encontrado')),
      );
      return;
    }

    final authState = ref.read(authProvider);
    final email = authState.userId ?? '';

    final profile = UserProfile(
      id: userId,
      email: email,
      name: _nameController.text.trim(),
      height: int.parse(_heightController.text),
      weight: double.parse(_weightController.text),
      objective: _selectedObjective,
      physicalActivity: _physicalActivity,
      meals: _meals,
    );

    final success = await ref.read(profileProvider.notifier).saveProfile(profile);

    if (!mounted) return;

    if (success) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.home);
    } else {
      final error = ref.read(profileProvider).error;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error ?? 'Error al guardar perfil')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(profileProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurar Perfil'),
      ),
      body: LoadingOverlay(
        isLoading: profileState.isLoading,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Cuéntanos sobre ti',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Necesitamos algunos datos para personalizar tus recetas',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 32),
                CustomTextField(
                  controller: _nameController,
                  label: 'Nombre',
                  hint: 'Tu nombre',
                  prefixIcon: const Icon(Icons.person),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresa tu nombre';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _heightController,
                  label: 'Altura (cm)',
                  hint: '170',
                  keyboardType: TextInputType.number,
                  prefixIcon: const Icon(Icons.height),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresa tu altura';
                    }
                    final height = int.tryParse(value);
                    if (height == null || height < 100 || height > 250) {
                      return 'Ingresa una altura válida (100-250 cm)';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _weightController,
                  label: 'Peso (kg)',
                  hint: '70',
                  keyboardType: TextInputType.number,
                  prefixIcon: const Icon(Icons.monitor_weight),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresa tu peso';
                    }
                    final weight = double.tryParse(value);
                    if (weight == null || weight < 30 || weight > 300) {
                      return 'Ingresa un peso válido (30-300 kg)';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  'Objetivo',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                ...UserObjective.values.map((objective) {
                  return RadioListTile<UserObjective>(
                    title: Text(objective.displayName),
                    value: objective,
                    groupValue: _selectedObjective,
                    onChanged: (value) {
                      setState(() {
                        _selectedObjective = value!;
                      });
                    },
                  );
                }),
                const SizedBox(height: 24),
                Text(
                  'Nivel de actividad física: $_physicalActivity/5',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Slider(
                  value: _physicalActivity.toDouble(),
                  min: 1,
                  max: 5,
                  divisions: 4,
                  label: _physicalActivity.toString(),
                  onChanged: (value) {
                    setState(() {
                      _physicalActivity = value.toInt();
                    });
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  'Comidas por día: $_meals',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Slider(
                  value: _meals.toDouble(),
                  min: 2,
                  max: 6,
                  divisions: 4,
                  label: _meals.toString(),
                  onChanged: (value) {
                    setState(() {
                      _meals = value.toInt();
                    });
                  },
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _handleSaveProfile,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Text(
                      'Guardar y Continuar',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
