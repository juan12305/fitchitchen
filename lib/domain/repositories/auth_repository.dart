import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';

/// Repositorio para operaciones de autenticación
abstract class AuthRepository {
  /// Inicia sesión con email y contraseña
  Future<Either<Failure, String>> signIn({
    required String email,
    required String password,
  });

  /// Registra un nuevo usuario con email y contraseña
  Future<Either<Failure, String>> signUp({
    required String email,
    required String password,
  });

  /// Cierra la sesión del usuario actual
  Future<Either<Failure, void>> signOut();

  /// Obtiene el ID del usuario actualmente autenticado
  Future<Either<Failure, String?>> getCurrentUserId();

  /// Verifica si hay un usuario autenticado
  Future<bool> isAuthenticated();
}
