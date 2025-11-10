// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserProfileModelImpl _$$UserProfileModelImplFromJson(
  Map<String, dynamic> json,
) => _$UserProfileModelImpl(
  id: json['id'] as String,
  email: json['email'] as String,
  name: json['name'] as String,
  height: (json['height'] as num).toInt(),
  weight: (json['weight'] as num).toDouble(),
  objective: json['objective'] as String,
  physicalActivity: (json['physical_activity'] as num).toInt(),
  meals: (json['meals'] as num).toInt(),
);

Map<String, dynamic> _$$UserProfileModelImplToJson(
  _$UserProfileModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'name': instance.name,
  'height': instance.height,
  'weight': instance.weight,
  'objective': instance.objective,
  'physical_activity': instance.physicalActivity,
  'meals': instance.meals,
};
