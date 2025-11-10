import 'package:flutter/material.dart';
import 'bmi_calculator_page.dart';
import 'bmr_calculator_page.dart';
import 'macros_calculator_page.dart';

/// Página principal de calculadoras
class CalculatorsHubPage extends StatelessWidget {
  const CalculatorsHubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadoras'),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          _buildCalculatorCard(
            context,
            'IMC',
            'Índice de Masa Corporal',
            Icons.monitor_weight,
            Colors.blue,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const BMICalculatorPage(),
              ),
            ),
          ),
          _buildCalculatorCard(
            context,
            'TMB',
            'Tasa Metabólica Basal',
            Icons.local_fire_department,
            Colors.orange,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const BMRCalculatorPage(),
              ),
            ),
          ),
          _buildCalculatorCard(
            context,
            'Macros',
            'Macronutrientes',
            Icons.pie_chart,
            Colors.green,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const MacrosCalculatorPage(),
              ),
            ),
          ),
          _buildCalculatorCard(
            context,
            'Agua',
            'Hidratación Diaria',
            Icons.water_drop,
            Colors.cyan,
            () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Próximamente')),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCalculatorCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color.withAlpha(51),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 40,
                  color: color,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
