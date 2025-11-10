// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RecipeModelImpl _$$RecipeModelImplFromJson(Map<String, dynamic> json) =>
    _$RecipeModelImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      ingredients: json['ingredients'] as String,
      instructions: json['instructions'] as String,
      calories: (json['calories'] as num).toInt(),
      macronutrient: json['macronutrient'] as String,
      userId: json['user_id'] as String,
      createdAt: json['created_at'] as String,
      isFavorite: json['is_favorite'] as bool? ?? false,
      isPublic: json['is_public'] as bool? ?? false,
      shareCode: json['share_code'] as String?,
      timesShared: (json['times_shared'] as num?)?.toInt() ?? 0,
      mealType: json['meal_type'] as String? ?? 'lunch',
    );

Map<String, dynamic> _$$RecipeModelImplToJson(_$RecipeModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'ingredients': instance.ingredients,
      'instructions': instance.instructions,
      'calories': instance.calories,
      'macronutrient': instance.macronutrient,
      'user_id': instance.userId,
      'created_at': instance.createdAt,
      'is_favorite': instance.isFavorite,
      'is_public': instance.isPublic,
      'share_code': instance.shareCode,
      'times_shared': instance.timesShared,
      'meal_type': instance.mealType,
    };
