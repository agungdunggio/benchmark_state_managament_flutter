import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_state_management_test/features/joke/presentation/riverpod/riverpod/joke_riverpod.dart';

class JokeScreen extends ConsumerWidget {
  const JokeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final randomJoke = ref.watch(randomJokeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Random Joke Generator'),
      ),
      body: SizedBox.expand(
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (randomJoke.isRefreshing)
              const Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: LinearProgressIndicator(),
              ),

            switch (randomJoke) {
              AsyncValue(:final value?) => SelectableText(
                '${value.setup}\n\n${value.punchline}',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24),
              ),
              AsyncValue(error: final error?) => Text(error.toString()),
              AsyncValue() => const CircularProgressIndicator(),
            },

            Positioned(
              bottom: 20,
              child: ElevatedButton(
                onPressed: () => ref.invalidate(randomJokeProvider),
                child: const Text('Get another joke'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
