import 'package:clean_architecture_practise/features/auth/data/datsources/auth_remote_datasource_impl.dart';
import 'package:clean_architecture_practise/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:clean_architecture_practise/features/auth/domain/usecases/login_usecase.dart';
import 'package:clean_architecture_practise/features/auth/domain/usecases/register_usecase.dart';
import 'package:clean_architecture_practise/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:clean_architecture_practise/features/auth/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
void main() async{
    WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(
        loginUseCase: LoginUseCase(
          AuthRepositoryImpl(AuthRemoteDatasourceImpl()),
        ),
        registerUseCase: RegisterUseCase(
          AuthRepositoryImpl(AuthRemoteDatasourceImpl()),
        ),
      ),
      child: MaterialApp(
        title: 'Clean Architecture',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(),
        home: const LoginPage(),
      ),
    );
  }
}