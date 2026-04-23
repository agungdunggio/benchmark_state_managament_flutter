import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_state_management_test/features/auth/presentation/riverpod/riverpod/auth_riverpod.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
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
    final loginState = ref.watch(loginControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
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
            ElevatedButton(
              onPressed: loginState.isLoading
                  ? null
                  : () async {
                      await ref
                          .read(loginControllerProvider.notifier)
                          .login(
                            username: _usernameController.text.trim(),
                            password: _passwordController.text.trim(),
                          );
                    },
              child: loginState.isLoading
              ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2)) 
              : const Text('Login'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Center(
                child: switch (loginState) {
                  AsyncValue(:final value?) => SelectableText(
                    'Welcome ${value.firstName} ${value.lastName}\n${value.email}',
                    textAlign: TextAlign.center,
                  ),
                  AsyncValue(error: final error?) => Text('Error: $error'),
                  AsyncLoading() => const Text('Logging in...'),
                  AsyncValue() => const Text('Please login'),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
