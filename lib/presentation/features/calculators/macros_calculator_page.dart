import 'package:flutter/material.dart';

/// Página de calculadora de macronutrientes
class MacrosCalculatorPage extends StatefulWidget {
  const MacrosCalculatorPage({super.key});

  @override
  State<MacrosCalculatorPage> createState() => _MacrosCalculatorPageState();
}

class _MacrosCalculatorPageState extends State<MacrosCalculatorPage> {
  final _caloriesController = TextEditingController();
  String _goal = 'maintain';
  Map<String, double>? _macrosResult;

  final Map<String, Map<String, double>> _macroRatios = {
    'lose_weight': {'protein': 0.35, 'carbs': 0.30, 'fats': 0.35},
    'maintain': {'protein': 0.30, 'carbs': 0.40, 'fats': 0.30},
    'gain_muscle': {'protein': 0.35, 'carbs': 0.45, 'fats': 0.20},
  };

  void _calculateMacros() {
    final calories = double.tryParse(_caloriesController.text);

    if (calories == null || calories <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ingresa calorías válidas')),
      );
      return;
    }

    final ratios = _macroRatios[_goal]!;
    final proteinCals = calories * ratios['protein']!;
    final carbsCals = calories * ratios['carbs']!;
    final fatsCals = calories * ratios['fats']!;

    setState(() {
      _macrosResult = {
        'protein_g': proteinCals / 4, // 4 cal/g
        'carbs_g': carbsCals / 4, // 4 cal/g
        'fats_g': fatsCals / 9, // 9 cal/g
        'protein_cals': proteinCals,
        'carbs_cals': carbsCals,
        'fats_cals': fatsCals,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de Macros'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _caloriesController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Calorías diarias objetivo',
                        prefixIcon: Icon(Icons.local_fire_department),
                        suffixText: 'kcal',
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Objetivo',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: _goal,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.track_changes),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'lose_weight',
                          child: Text('Perder grasa'),
                        ),
                        DropdownMenuItem(
                          value: 'maintain',
                          child: Text('Mantener peso'),
                        ),
                        DropdownMenuItem(
                          value: 'gain_muscle',
                          child: Text('Ganar músculo'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) setState(() => _goal = value);
                      },
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: _calculateMacros,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                      ),
                      child: const Text('Calcular Macros'),
                    ),
                  ],
                ),
              ),
            ),
            if (_macrosResult != null) ...[
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Distribución de Macronutrientes',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 20),
                      _buildMacroBar(
                        'Proteína',
                        _macrosResult!['protein_g']!,
                        _macrosResult!['protein_cals']!,
                        Colors.red,
                      ),
                      const SizedBox(height: 16),
                      _buildMacroBar(
                        'Carbohidratos',
                        _macrosResult!['carbs_g']!,
                        _macrosResult!['carbs_cals']!,
                        Colors.blue,
                      ),
                      const SizedBox(height: 16),
                      _buildMacroBar(
                        'Grasas',
                        _macrosResult!['fats_g']!,
                        _macrosResult!['fats_cals']!,
                        Colors.orange,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                color: Colors.blue.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.info_outline, color: Colors.blue.shade700),
                          const SizedBox(width: 8),
                          Text(
                            'Consejo',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue.shade700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _getGoalAdvice(),
                        style: TextStyle(color: Colors.blue.shade900),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildMacroBar(String name, double grams, double calories, Color color) {
    final totalCals = double.parse(_caloriesController.text);
    final percentage = (calories / totalCals * 100);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              name,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            Text(
              '${grams.toStringAsFixed(0)}g (${percentage.toStringAsFixed(0)}%)',
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: percentage / 100,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation(color),
            minHeight: 12,
          ),
        ),
      ],
    );
  }

  String _getGoalAdvice() {
    switch (_goal) {
      case 'lose_weight':
        return 'Para perder grasa, mantén un déficit calórico moderado (10-20%) y prioriza la proteína para preservar músculo.';
      case 'gain_muscle':
        return 'Para ganar músculo, mantén un superávit calórico pequeño (5-10%) y consume suficiente proteína (1.6-2.2g/kg).';
      default:
        return 'Para mantener tu peso, consume las calorías de mantenimiento y distribuye los macros de forma equilibrada.';
    }
  }

  @override
  void dispose() {
    _caloriesController.dispose();
    super.dispose();
  }
}
