import 'package:clean_architecture_practise/features/auth/data/datsources/auth_remote_datasources.dart';
import 'package:clean_architecture_practise/features/auth/domain/entites/user_entity.dart';
import 'package:clean_architecture_practise/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource datasource;

  AuthRepositoryImpl(this.datasource);

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
  }) async {
    final result = await datasource.login(
      email: email,
      password: password,
    );

    final user = result.user;

    if (user == null) {
      throw Exception("Login failed: user is null");
    }

    return UserEntity(
      id: user.uid,
      email: user.email ?? '',
    );
  }

  @override
  Future<UserEntity> register({
    required String email,
    required String password,
  }) async {
    final result = await datasource.register(
      email: email,
      password: password,
    );

    final user = result.user;

    if (user == null) {
      throw Exception("Register failed: user is null");
    }

    return UserEntity(
      id: user.uid,
      email: user.email ?? '',
    );
  }

  @override
  Future<void> logout() {
    return datasource.logout();
  }
}