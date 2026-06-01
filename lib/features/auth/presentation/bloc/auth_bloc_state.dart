import 'package:clean_architecture_practise/features/auth/domain/entites/user_entity.dart';
import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable{}

class AuthInitial extends AuthState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class AuthLoading extends AuthState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class AuthSuccess extends AuthState {
  final UserEntity user;

 AuthSuccess(this.user);

  @override
  List<Object?> get props => [user];
}

class AuthFailure extends AuthState {
  final String message;

  AuthFailure(this.message);
  
  @override
  
  List<Object?> get props => [message];
}