import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:riverpod_state_management_test/features/joke/presentation/bloc/bloc/joke_bloc.dart';
import 'package:riverpod_state_management_test/features/joke/presentation/bloc/bloc/joke_event.dart';
import 'package:riverpod_state_management_test/features/joke/presentation/bloc/bloc/joke_state.dart';

import 'package:riverpod_state_management_test/injection.dart';

class JokeBlocScreen extends StatelessWidget {
  const JokeBlocScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => locator<JokeBloc>()..add(GetRandomJoke()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Random Joke Generator (BLoC)'),
        ),
        
        body: Builder(
          builder: (context) {
            return SizedBox.expand(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  
                  BlocBuilder<JokeBloc, JokeState>(
                    builder: (context, state) {
                      if (state is JokeLoading || state is JokeInitial) {
                        return const CircularProgressIndicator();
                      } else if (state is JokeLoaded) {
                        return SelectableText(
                          '${state.joke.setup}\n\n${state.joke.punchline}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 24),
                        );
                      } else if (state is JokeError) {
                        return Text(state.message);
                      }
                      
                      return const SizedBox.shrink();
                    },
                  ),

                  Positioned(
                    bottom: 20,
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<JokeBloc>().add(GetRandomJoke());
                      },
                      child: const Text('Get another joke'),
                    ),
                  ),
                ],
              ),
            );
          }
        ),
      ),
    );
  }
}