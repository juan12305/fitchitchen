import 'package:equatable/equatable.dart';

/// Categorías de artículos
enum ArticleCategory {
  nutrition,
  fitness,
  recipes,
  wellness,
  tips;

  String get displayName {
    switch (this) {
      case ArticleCategory.nutrition:
        return 'Nutrición';
      case ArticleCategory.fitness:
        return 'Fitness';
      case ArticleCategory.recipes:
        return 'Recetas';
      case ArticleCategory.wellness:
        return 'Bienestar';
      case ArticleCategory.tips:
        return 'Consejos';
    }
  }
}

/// Representa un artículo nutricional o educativo
class Article extends Equatable {
  final String id;
  final String title;
  final String content;
  final ArticleCategory category;
  final String author;
  final String? imageUrl;
  final int readTimeMinutes;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Article({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
    required this.author,
    this.imageUrl,
    required this.readTimeMinutes,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        content,
        category,
        author,
        imageUrl,
        readTimeMinutes,
        createdAt,
        updatedAt,
      ];
}
