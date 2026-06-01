import 'package:clean_architecture_practise/features/auth/domain/usecases/login_usecase.dart';
import 'package:clean_architecture_practise/features/auth/domain/usecases/register_usecase.dart';
import 'package:clean_architecture_practise/features/auth/presentation/bloc/auth_bloc_event.dart';
import 'package:clean_architecture_practise/features/auth/presentation/bloc/auth_bloc_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {

  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;

  AuthBloc({
    required this.loginUseCase,
    required this.registerUseCase,
  }) : super(AuthInitial()) {

   on<LoginEvent>((event, emit) async {

  emit(AuthLoading());

  try {

    final user = await loginUseCase(
      email: event.email,
      password: event.password,
    );

    emit(AuthSuccess(user));

  } catch (e) {
    emit(AuthFailure(e.toString()));
  }
});

    on<RegisterEvent>((event, emit) async {

      emit(AuthLoading());

      try {
        final user=await registerUseCase(email:event.email, password:
        event.password);

        emit(AuthSuccess(user));

      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });
  }
}