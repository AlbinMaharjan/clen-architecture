import 'package:clean_architecture_practise/features/auth/domain/entites/user_entity.dart';
import 'package:clean_architecture_practise/features/auth/domain/repository/auth_repository.dart';



class RegisterUseCase {

  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<UserEntity> call({
    required String email,
    required String password,
  }) {
    return repository.register(
      email: email,
      password: password,
    );
  }
}