import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../repositories/auth_repository.dart';

/// Caso de uso para obtener el ID del usuario actual
class GetCurrentUser {
  final AuthRepository repository;

  GetCurrentUser(this.repository);

  Future<Either<Failure, String?>> call() async {
    return await repository.getCurrentUserId();
  }
}
