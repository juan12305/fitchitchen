import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/user_profile.dart';

part 'user_profile_model.freezed.dart';
part 'user_profile_model.g.dart';

@freezed
class UserProfileModel with _$UserProfileModel {
  const UserProfileModel._();

  const factory UserProfileModel({
    required String id,
    required String email,
    required String name,
    required int height,
    required double weight,
    required String objective,
    @JsonKey(name: 'physical_activity') required int physicalActivity,
    required int meals,
  }) = _UserProfileModel;

  factory UserProfileModel.fromJson(Map<String, dynamic> json) =>
      _$UserProfileModelFromJson(json);

  /// Convierte el modelo a entidad de dominio
  UserProfile toEntity() {
    return UserProfile(
      id: id,
      email: email,
      name: name,
      height: height,
      weight: weight,
      objective: UserObjective.fromString(objective),
      physicalActivity: physicalActivity,
      meals: meals,
    );
  }

  /// Crea un modelo desde una entidad de dominio
  factory UserProfileModel.fromEntity(UserProfile entity) {
    return UserProfileModel(
      id: entity.id,
      email: entity.email,
      name: entity.name,
      height: entity.height,
      weight: entity.weight,
      objective: entity.objective.value,
      physicalActivity: entity.physicalActivity,
      meals: entity.meals,
    );
  }
}
