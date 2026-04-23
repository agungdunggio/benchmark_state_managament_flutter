import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_state_management_test/core/router_path.dart';
import 'package:riverpod_state_management_test/features/auth/presentation/bloc/screen/login_bloc_screen.dart';
import 'package:riverpod_state_management_test/features/auth/presentation/riverpod/screen/login_screen.dart';
import 'package:riverpod_state_management_test/features/home/presentation/screen/home_screen.dart';
import 'package:riverpod_state_management_test/features/joke/presentation/bloc/screen/joke_bloc_page.dart';
import 'package:riverpod_state_management_test/features/joke/presentation/riverpod/screen/joke_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: RouterPath.home,
    routes: [
      GoRoute(
        path: RouterPath.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: RouterPath.jokeBloc,
        builder: (context, state) => const JokeBlocScreen(),
      ),
      GoRoute(
        path: RouterPath.jokeRiverpod,
        builder: (context, state) => const JokeScreen(),
      ),
      GoRoute(
        path: RouterPath.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RouterPath.loginBloc,
        builder: (context, state) => const LoginBlocScreen(),
      ),
    ],
  );
});