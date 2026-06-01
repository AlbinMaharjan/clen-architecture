import 'package:clean_architecture_practise/features/auth/domain/repository/auth_repository.dart';



class LogoutUseCase {

  final AuthRepository repository;

  LogoutUseCase(this.repository);

  Future<void> call() {
    return repository.logout();
  }
}