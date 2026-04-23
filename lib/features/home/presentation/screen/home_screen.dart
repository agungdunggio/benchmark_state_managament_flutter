import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_state_management_test/core/router_path.dart';

class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => context.push(RouterPath.jokeRiverpod), 
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              child: const Text('Joke Riverpod', style: TextStyle(fontSize: 20, color: Colors.white)),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => context.push(RouterPath.jokeBloc), 
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Joke BLoC', style: TextStyle(fontSize: 20, color: Colors.white)),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => context.push(RouterPath.login), 
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Login', style: TextStyle(fontSize: 20, color: Colors.white)),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => context.push(RouterPath.loginBloc), 
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
              ),
              child: const Text('Login BLoC', style: TextStyle(fontSize: 20, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}