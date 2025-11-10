import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/user_profile.dart';

/// Repositorio para operaciones del perfil de usuario
abstract class ProfileRepository {
  /// Obtiene el perfil del usuario actual
  Future<Either<Failure, UserProfile>> getProfile(String userId);

  /// Guarda o actualiza el perfil del usuario
  Future<Either<Failure, void>> saveProfile(UserProfile profile);

  /// Verifica si el usuario tiene un perfil configurado
  Future<Either<Failure, bool>> hasProfile(String userId);
}
