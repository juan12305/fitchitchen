import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/recipe.dart';

part 'recipe_model.freezed.dart';
part 'recipe_model.g.dart';

@freezed
class RecipeModel with _$RecipeModel {
  const RecipeModel._();

  const factory RecipeModel({
    required String id,
    required String title,
    required String ingredients,
    required String instructions,
    required int calories,
    required String macronutrient,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'created_at') required String createdAt,
    @JsonKey(name: 'is_favorite') @Default(false) bool isFavorite,
    @JsonKey(name: 'is_public') @Default(false) bool isPublic,
    @JsonKey(name: 'share_code') String? shareCode,
    @JsonKey(name: 'times_shared') @Default(0) int timesShared,
    @JsonKey(name: 'meal_type') @Default('lunch') String mealType,
  }) = _RecipeModel;

  factory RecipeModel.fromJson(Map<String, dynamic> json) =>
      _$RecipeModelFromJson(json);

  /// Convierte el modelo a entidad de dominio
  Recipe toEntity() {
    return Recipe(
      id: id,
      title: title,
      ingredients: _parseList(ingredients),
      instructions: _parseList(instructions),
      calories: calories,
      macronutrient: macronutrient,
      userId: userId,
      createdAt: DateTime.parse(createdAt),
      isFavorite: isFavorite,
      isPublic: isPublic,
      shareCode: shareCode,
      timesShared: timesShared,
      mealType: MealType.fromString(mealType),
    );
  }

  /// Crea un modelo desde una entidad de dominio
  factory RecipeModel.fromEntity(Recipe entity) {
    return RecipeModel(
      id: entity.id,
      title: entity.title,
      ingredients: _stringifyList(entity.ingredients),
      instructions: _stringifyList(entity.instructions),
      calories: entity.calories,
      macronutrient: entity.macronutrient,
      userId: entity.userId,
      createdAt: entity.createdAt.toIso8601String(),
      isFavorite: entity.isFavorite,
      isPublic: entity.isPublic,
      shareCode: entity.shareCode,
      timesShared: entity.timesShared,
      mealType: entity.mealType.value,
    );
  }

  static List<String> _parseList(String data) {
    if (data.isEmpty) return [];
    return data.split('|||');
  }

  static String _stringifyList(List<String> list) {
    return list.join('|||');
  }
}
