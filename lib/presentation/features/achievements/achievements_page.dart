import 'package:flutter/material.dart';

/// Página de logros y badges
class AchievementsPage extends StatelessWidget {
  const AchievementsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Logros'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildStatsCard(context),
          const SizedBox(height: 24),
          Text(
            'Tus Logros',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          _buildAchievementItem(
            'Primera Receta',
            'Generaste tu primera receta',
            Icons.star,
            Colors.yellow,
            true,
          ),
          _buildAchievementItem(
            'Maestro Culinario',
            'Generaste 10 recetas',
            Icons.emoji_events,
            Colors.orange,
            true,
          ),
          _buildAchievementItem(
            'Semana Saludable',
            'Planificaste 7 días de comidas',
            Icons.calendar_month,
            Colors.green,
            false,
          ),
          _buildAchievementItem(
            'Seguimiento Perfecto',
            'Registraste tu nutrición por 7 días seguidos',
            Icons.show_chart,
            Colors.blue,
            false,
          ),
          _buildAchievementItem(
            'Madrugador',
            'Iniciaste sesión antes de las 7 AM',
            Icons.wb_sunny,
            Colors.amber,
            false,
          ),
          _buildAchievementItem(
            'Chef Social',
            'Compartiste 5 recetas',
            Icons.share,
            Colors.purple,
            false,
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCard(BuildContext context) {
    return Card(
      color: Colors.blue.shade50,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Progreso de Logros',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.blue.shade700,
                  ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem('2', '6', 'Desbloqueados'),
                Container(
                  width: 1,
                  height: 40,
                  color: Colors.blue.shade200,
                ),
                _buildStatItem('33', '100', 'Puntos'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String total, String label) {
    return Column(
      children: [
        RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            children: [
              TextSpan(
                text: value,
                style: const TextStyle(color: Colors.blue),
              ),
              TextSpan(
                text: '/$total',
                style: TextStyle(color: Colors.grey[600], fontSize: 16),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[700],
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildAchievementItem(
    String title,
    String description,
    IconData icon,
    Color color,
    bool unlocked,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: unlocked ? color.withAlpha(51) : Colors.grey[200],
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: unlocked ? color : Colors.grey,
            size: 28,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: unlocked ? Colors.black : Colors.grey,
          ),
        ),
        subtitle: Text(
          description,
          style: TextStyle(
            color: unlocked ? Colors.grey[700] : Colors.grey,
          ),
        ),
        trailing: unlocked
            ? Icon(Icons.check_circle, color: color)
            : Icon(Icons.lock, color: Colors.grey[400]),
      ),
    );
  }
}
