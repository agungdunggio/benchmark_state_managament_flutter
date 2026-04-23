import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:riverpod_state_management_test/features/auth/presentation/bloc/bloc/login_bloc.dart';
import 'package:riverpod_state_management_test/features/auth/presentation/bloc/bloc/login_event.dart';
import 'package:riverpod_state_management_test/features/auth/presentation/bloc/bloc/login_state.dart';
import 'package:riverpod_state_management_test/injection.dart';

class LoginBlocScreen extends StatelessWidget {
  const LoginBlocScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => locator<LoginBloc>(),
      child: const _LoginBlocView(),
    );
  }
}

class _LoginBlocView extends StatefulWidget {
  const _LoginBlocView();

  @override
  State<_LoginBlocView> createState() => _LoginBlocViewState();
}

class _LoginBlocViewState extends State<_LoginBlocView> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login (BLoC)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            const SizedBox(height: 16),

            BlocBuilder<LoginBloc, LoginState>(
              builder: (context, state) {
                final isLoading = state is LoginLoading;

                return ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : () {
                          context.read<LoginBloc>().add(
                            LoginRequested(
                              username: _usernameController.text.trim(),
                              password: _passwordController.text.trim(),
                            ),
                          );
                        },
                  child: isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Login'),
                );
              },
            ),
            const SizedBox(height: 16),

            Expanded(
              child: Center(
                child: BlocBuilder<LoginBloc, LoginState>(
                  builder: (context, state) {
                    if (state is LoginSuccess) {
                      final value = state.user;
                      return SelectableText(
                        'Welcome ${value.firstName} ${value.lastName}\n${value.email}',
                        textAlign: TextAlign.center,
                      );
                    } else if (state is LoginFailure) {
                      return Text('Error: ${state.error}');
                    } else if (state is LoginLoading) {
                      return const Text('Logging in...');
                    }
                    return const Text('Please login');
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}