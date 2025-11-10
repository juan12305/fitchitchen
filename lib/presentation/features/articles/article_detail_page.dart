import 'package:flutter/material.dart';

/// Página de detalle de un artículo
class ArticleDetailPage extends StatelessWidget {
  final String title;
  final String content;
  final String category;
  final String author;
  final int readTime;

  const ArticleDetailPage({
    super.key,
    required this.title,
    required this.content,
    required this.category,
    required this.author,
    required this.readTime,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Artículo'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Categoría y tiempo de lectura
            Row(
              children: [
                _buildCategoryChip(category),
                const Spacer(),
                Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  '$readTime min',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Título
            Text(
              title,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            // Autor
            Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  child: Text(
                    author[0].toUpperCase(),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Por $author',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 24),
            // Contenido
            Text(
              content,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    height: 1.6,
                  ),
            ),
            const SizedBox(height: 32),
            // Sección de consejos relacionados
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.tips_and_updates, color: Colors.blue.shade700),
                      const SizedBox(width: 8),
                      Text(
                        'Consejo Clave',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade700,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Recuerda que cada cuerpo es diferente. Consulta con un profesional de la salud antes de hacer cambios significativos en tu dieta o rutina de ejercicios.',
                    style: TextStyle(color: Colors.blue.shade900),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String category) {
    final colors = {
      'nutrition': Colors.green,
      'wellness': Colors.blue,
      'tips': Colors.orange,
      'fitness': Colors.red,
      'recipes': Colors.purple,
    };

    final labels = {
      'nutrition': 'Nutrición',
      'wellness': 'Bienestar',
      'tips': 'Consejos',
      'fitness': 'Fitness',
      'recipes': 'Recetas',
    };

    return Chip(
      label: Text(
        labels[category] ?? category,
        style: const TextStyle(fontSize: 12),
      ),
      backgroundColor: colors[category]?.withAlpha(51),
      labelStyle: TextStyle(color: colors[category]),
      padding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
    );
  }
}
