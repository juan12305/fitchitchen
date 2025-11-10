import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/supabase_profile_datasource.dart';
import '../models/user_profile_model.dart';

/// Implementación del repositorio de perfil
class ProfileRepositoryImpl implements ProfileRepository {
  final SupabaseProfileDataSource dataSource;

  ProfileRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, UserProfile>> getProfile(String userId) async {
    try {
      final model = await dataSource.getProfile(userId);
      return Right(model.toEntity());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveProfile(UserProfile profile) async {
    try {
      final model = UserProfileModel.fromEntity(profile);
      await dataSource.saveProfile(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> hasProfile(String userId) async {
    try {
      final hasProfile = await dataSource.hasProfile(userId);
      return Right(hasProfile);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
