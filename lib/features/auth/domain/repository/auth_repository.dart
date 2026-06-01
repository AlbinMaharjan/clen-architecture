import 'package:clean_architecture_practise/features/auth/domain/entites/user_entity.dart';



abstract class AuthRepository {

  Future<UserEntity> login({
    required String email,
    required String password,
  });

  Future<UserEntity> register({
    required String email,
    required String password,
  });

  Future<void> logout();
}