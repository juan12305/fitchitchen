import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../repositories/auth_repository.dart';

/// Caso de uso para registrarse
class SignUp {
  final AuthRepository repository;

  SignUp(this.repository);

  Future<Either<Failure, String>> call({
    required String email,
    required String password,
  }) async {
    return await repository.signUp(email: email, password: password);
  }
}
