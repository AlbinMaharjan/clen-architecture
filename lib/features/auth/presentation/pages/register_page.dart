import 'package:clean_architecture_practise/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:clean_architecture_practise/features/auth/presentation/bloc/auth_bloc_event.dart';
import 'package:clean_architecture_practise/features/auth/presentation/bloc/auth_bloc_state.dart';
import 'package:clean_architecture_practise/features/auth/presentation/pages/home_page.dart';
import 'package:clean_architecture_practise/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthLoading) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) => const Center(
              child: CircularProgressIndicator(),
            ),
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
            'Register Page',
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

                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      context.read<AuthBloc>().add(
                            RegisterEvent(
                              _emailController.text,
                              _passwordController.text,
                            ),
                          );
                    }
                  },
                  child: const Text('Register'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}