import 'package:clean_architecture_practise/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:clean_architecture_practise/features/auth/presentation/bloc/auth_bloc_event.dart';
import 'package:clean_architecture_practise/features/auth/presentation/bloc/auth_bloc_state.dart';
import 'package:clean_architecture_practise/features/auth/presentation/pages/home_page.dart';
import 'package:clean_architecture_practise/features/auth/presentation/pages/register_page.dart';
import 'package:clean_architecture_practise/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  @override
  @override
Widget build(BuildContext context) {
  return BlocListener<AuthBloc, AuthState>(
    listener: (context, state) {
      if (state is AuthLoading) {
       const Center(
            child: CircularProgressIndicator(),
          );
       
      }

      if (state is AuthSuccess) {
        Navigator.pop(context); // remove loading
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
        );
      }

      if (state is AuthFailure) {
        Navigator.pop(context); // remove loading
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(state.message)),
        );
      }
    },

    child: Scaffold(
      appBar: AppBar(
        title: const Text(
          'Login Page',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        foregroundColor: Colors.white,
        backgroundColor: Colors.black,
        centerTitle: true,
      ),

      body: Center(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
                controller: _emailController,
                hintText: 'Email',
              ),

              CustomTextField(
                controller: _passwordController,
                hintText: 'Password',
                obscureText: true,
                suffixIcon: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.visibility),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        context.read<AuthBloc>().add(
                              LoginEvent(
                                _emailController.text,
                                _passwordController.text,
                              ),
                            );
                      }
                    },
                    child: const Text('Login'),
                  ),

                  const SizedBox(width: 10),

                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RegisterPage(),
                        ),
                      );
                    },
                    child: const Text("Don't have an account? Register"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}}