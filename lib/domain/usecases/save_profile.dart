import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/user_profile.dart';
import '../repositories/profile_repository.dart';

/// Caso de uso para guardar el perfil del usuario
class SaveProfile {
  final ProfileRepository repository;

  SaveProfile(this.repository);

  Future<Either<Failure, void>> call(UserProfile profile) async {
    return await repository.saveProfile(profile);
  }
}
