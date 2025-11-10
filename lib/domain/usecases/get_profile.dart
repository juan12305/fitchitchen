import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/user_profile.dart';
import '../repositories/profile_repository.dart';

/// Caso de uso para obtener el perfil del usuario
class GetProfile {
  final ProfileRepository repository;

  GetProfile(this.repository);

  Future<Either<Failure, UserProfile>> call(String userId) async {
    return await repository.getProfile(userId);
  }
}
