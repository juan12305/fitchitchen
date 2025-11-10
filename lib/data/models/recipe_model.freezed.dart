// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recipe_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

RecipeModel _$RecipeModelFromJson(Map<String, dynamic> json) {
  return _RecipeModel.fromJson(json);
}

/// @nodoc
mixin _$RecipeModel {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get ingredients => throw _privateConstructorUsedError;
  String get instructions => throw _privateConstructorUsedError;
  int get calories => throw _privateConstructorUsedError;
  String get macronutrient => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_favorite')
  bool get isFavorite => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_public')
  bool get isPublic => throw _privateConstructorUsedError;
  @JsonKey(name: 'share_code')
  String? get shareCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'times_shared')
  int get timesShared => throw _privateConstructorUsedError;
  @JsonKey(name: 'meal_type')
  String get mealType => throw _privateConstructorUsedError;

  /// Serializes this RecipeModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RecipeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecipeModelCopyWith<RecipeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecipeModelCopyWith<$Res> {
  factory $RecipeModelCopyWith(
    RecipeModel value,
    $Res Function(RecipeModel) then,
  ) = _$RecipeModelCopyWithImpl<$Res, RecipeModel>;
  @useResult
  $Res call({
    String id,
    String title,
    String ingredients,
    String instructions,
    int calories,
    String macronutrient,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'created_at') String createdAt,
    @JsonKey(name: 'is_favorite') bool isFavorite,
    @JsonKey(name: 'is_public') bool isPublic,
    @JsonKey(name: 'share_code') String? shareCode,
    @JsonKey(name: 'times_shared') int timesShared,
    @JsonKey(name: 'meal_type') String mealType,
  });
}

/// @nodoc
class _$RecipeModelCopyWithImpl<$Res, $Val extends RecipeModel>
    implements $RecipeModelCopyWith<$Res> {
  _$RecipeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecipeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? ingredients = null,
    Object? instructions = null,
    Object? calories = null,
    Object? macronutrient = null,
    Object? userId = null,
    Object? createdAt = null,
    Object? isFavorite = null,
    Object? isPublic = null,
    Object? shareCode = freezed,
    Object? timesShared = null,
    Object? mealType = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            ingredients: null == ingredients
                ? _value.ingredients
                : ingredients // ignore: cast_nullable_to_non_nullable
                      as String,
            instructions: null == instructions
                ? _value.instructions
                : instructions // ignore: cast_nullable_to_non_nullable
                      as String,
            calories: null == calories
                ? _value.calories
                : calories // ignore: cast_nullable_to_non_nullable
                      as int,
            macronutrient: null == macronutrient
                ? _value.macronutrient
                : macronutrient // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
            isFavorite: null == isFavorite
                ? _value.isFavorite
                : isFavorite // ignore: cast_nullable_to_non_nullable
                      as bool,
            isPublic: null == isPublic
                ? _value.isPublic
                : isPublic // ignore: cast_nullable_to_non_nullable
                      as bool,
            shareCode: freezed == shareCode
                ? _value.shareCode
                : shareCode // ignore: cast_nullable_to_non_nullable
                      as String?,
            timesShared: null == timesShared
                ? _value.timesShared
                : timesShared // ignore: cast_nullable_to_non_nullable
                      as int,
            mealType: null == mealType
                ? _value.mealType
                : mealType // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RecipeModelImplCopyWith<$Res>
    implements $RecipeModelCopyWith<$Res> {
  factory _$$RecipeModelImplCopyWith(
    _$RecipeModelImpl value,
    $Res Function(_$RecipeModelImpl) then,
  ) = __$$RecipeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String ingredients,
    String instructions,
    int calories,
    String macronutrient,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'created_at') String createdAt,
    @JsonKey(name: 'is_favorite') bool isFavorite,
    @JsonKey(name: 'is_public') bool isPublic,
    @JsonKey(name: 'share_code') String? shareCode,
    @JsonKey(name: 'times_shared') int timesShared,
    @JsonKey(name: 'meal_type') String mealType,
  });
}

/// @nodoc
class __$$RecipeModelImplCopyWithImpl<$Res>
    extends _$RecipeModelCopyWithImpl<$Res, _$RecipeModelImpl>
    implements _$$RecipeModelImplCopyWith<$Res> {
  __$$RecipeModelImplCopyWithImpl(
    _$RecipeModelImpl _value,
    $Res Function(_$RecipeModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RecipeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? ingredients = null,
    Object? instructions = null,
    Object? calories = null,
    Object? macronutrient = null,
    Object? userId = null,
    Object? createdAt = null,
    Object? isFavorite = null,
    Object? isPublic = null,
    Object? shareCode = freezed,
    Object? timesShared = null,
    Object? mealType = null,
  }) {
    return _then(
      _$RecipeModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        ingredients: null == ingredients
            ? _value.ingredients
            : ingredients // ignore: cast_nullable_to_non_nullable
                  as String,
        instructions: null == instructions
            ? _value.instructions
            : instructions // ignore: cast_nullable_to_non_nullable
                  as String,
        calories: null == calories
            ? _value.calories
            : calories // ignore: cast_nullable_to_non_nullable
                  as int,
        macronutrient: null == macronutrient
            ? _value.macronutrient
            : macronutrient // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
        isFavorite: null == isFavorite
            ? _value.isFavorite
            : isFavorite // ignore: cast_nullable_to_non_nullable
                  as bool,
        isPublic: null == isPublic
            ? _value.isPublic
            : isPublic // ignore: cast_nullable_to_non_nullable
                  as bool,
        shareCode: freezed == shareCode
            ? _value.shareCode
            : shareCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        timesShared: null == timesShared
            ? _value.timesShared
            : timesShared // ignore: cast_nullable_to_non_nullable
                  as int,
        mealType: null == mealType
            ? _value.mealType
            : mealType // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RecipeModelImpl extends _RecipeModel {
  const _$RecipeModelImpl({
    required this.id,
    required this.title,
    required this.ingredients,
    required this.instructions,
    required this.calories,
    required this.macronutrient,
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'created_at') required this.createdAt,
    @JsonKey(name: 'is_favorite') this.isFavorite = false,
    @JsonKey(name: 'is_public') this.isPublic = false,
    @JsonKey(name: 'share_code') this.shareCode,
    @JsonKey(name: 'times_shared') this.timesShared = 0,
    @JsonKey(name: 'meal_type') this.mealType = 'lunch',
  }) : super._();

  factory _$RecipeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecipeModelImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String ingredients;
  @override
  final String instructions;
  @override
  final int calories;
  @override
  final String macronutrient;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;
  @override
  @JsonKey(name: 'is_favorite')
  final bool isFavorite;
  @override
  @JsonKey(name: 'is_public')
  final bool isPublic;
  @override
  @JsonKey(name: 'share_code')
  final String? shareCode;
  @override
  @JsonKey(name: 'times_shared')
  final int timesShared;
  @override
  @JsonKey(name: 'meal_type')
  final String mealType;

  @override
  String toString() {
    return 'RecipeModel(id: $id, title: $title, ingredients: $ingredients, instructions: $instructions, calories: $calories, macronutrient: $macronutrient, userId: $userId, createdAt: $createdAt, isFavorite: $isFavorite, isPublic: $isPublic, shareCode: $shareCode, timesShared: $timesShared, mealType: $mealType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecipeModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.ingredients, ingredients) ||
                other.ingredients == ingredients) &&
            (identical(other.instructions, instructions) ||
                other.instructions == instructions) &&
            (identical(other.calories, calories) ||
                other.calories == calories) &&
            (identical(other.macronutrient, macronutrient) ||
                other.macronutrient == macronutrient) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.isFavorite, isFavorite) ||
                other.isFavorite == isFavorite) &&
            (identical(other.isPublic, isPublic) ||
                other.isPublic == isPublic) &&
            (identical(other.shareCode, shareCode) ||
                other.shareCode == shareCode) &&
            (identical(other.timesShared, timesShared) ||
                other.timesShared == timesShared) &&
            (identical(other.mealType, mealType) ||
                other.mealType == mealType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    ingredients,
    instructions,
    calories,
    macronutrient,
    userId,
    createdAt,
    isFavorite,
    isPublic,
    shareCode,
    timesShared,
    mealType,
  );

  /// Create a copy of RecipeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecipeModelImplCopyWith<_$RecipeModelImpl> get copyWith =>
      __$$RecipeModelImplCopyWithImpl<_$RecipeModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RecipeModelImplToJson(this);
  }
}

abstract class _RecipeModel extends RecipeModel {
  const factory _RecipeModel({
    required final String id,
    required final String title,
    required final String ingredients,
    required final String instructions,
    required final int calories,
    required final String macronutrient,
    @JsonKey(name: 'user_id') required final String userId,
    @JsonKey(name: 'created_at') required final String createdAt,
    @JsonKey(name: 'is_favorite') final bool isFavorite,
    @JsonKey(name: 'is_public') final bool isPublic,
    @JsonKey(name: 'share_code') final String? shareCode,
    @JsonKey(name: 'times_shared') final int timesShared,
    @JsonKey(name: 'meal_type') final String mealType,
  }) = _$RecipeModelImpl;
  const _RecipeModel._() : super._();

  factory _RecipeModel.fromJson(Map<String, dynamic> json) =
      _$RecipeModelImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get ingredients;
  @override
  String get instructions;
  @override
  int get calories;
  @override
  String get macronutrient;
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;
  @override
  @JsonKey(name: 'is_favorite')
  bool get isFavorite;
  @override
  @JsonKey(name: 'is_public')
  bool get isPublic;
  @override
  @JsonKey(name: 'share_code')
  String? get shareCode;
  @override
  @JsonKey(name: 'times_shared')
  int get timesShared;
  @override
  @JsonKey(name: 'meal_type')
  String get mealType;

  /// Create a copy of RecipeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecipeModelImplCopyWith<_$RecipeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
