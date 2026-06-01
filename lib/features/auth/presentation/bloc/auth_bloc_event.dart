import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable{}

class LoginEvent extends AuthEvent {
  final String email;
  final String password;

  LoginEvent(this.email, this.password);
  
  @override
  // TODO: implement props
  List<Object?> get props => [email, password ];
}

class RegisterEvent extends AuthEvent {
  final String email;
  final String password;

  RegisterEvent(this.email, this.password);
  
  @override
  // TODO: implement props
  List<Object?> get props => [email, password];
}