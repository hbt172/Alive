import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remoteDataSource);

  final AuthRemoteDataSource _remoteDataSource;

  @override
  Future<UserEntity?> getCurrentUser() async {
    return _remoteDataSource.getCurrentUser()?.toEntity();
  }

  @override
  Future<UserEntity> signInWithGoogle() async {
    final user = await _remoteDataSource.signInWithGoogle();
    return user.toEntity();
  }

  @override
  Future<void> signOut() => _remoteDataSource.signOut();
}
