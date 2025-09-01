import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/movie_details/presentation/bloc/movie_details_bloc.dart';
import '../../features/movie_details/presentation/bloc/movie_details_events.dart';
import '../../features/movie_details/presentation/screens/movie_details_screen.dart';
import '../../features/movies/presentation/cubit/movies_cubit.dart';
import '../../features/movies/presentation/screens/movies_screen.dart';
import '../binding/app_bindings.dart';

abstract class AppRouter {
  static final router = GoRouter(
    navigatorKey: GlobalKey<NavigatorState>(debugLabel: 'root'),
    initialLocation: MoviesScreen.path,
    routes: [
      GoRoute(path: MoviesScreen.path, name: MoviesScreen.path, builder: _moviesBuilder),
      GoRoute(
        path: MovieDetailsScreen.path,
        name: MovieDetailsScreen.path,
        builder: _movieDetailsBuilder,
      ),
    ],
  );

  static Widget _moviesBuilder(BuildContext context, GoRouterState state) {
    return BlocProvider(create: (_) => sl<MoviesCubit>()..loadMovies(), child: MoviesScreen());
  }

  static Widget _movieDetailsBuilder(BuildContext context, GoRouterState state) {
    final movieId = int.parse(state.pathParameters['id']!);
    return BlocProvider<MovieDetailsBloc>(
      create: (_) => sl<MovieDetailsBloc>()..add(GetMovieDetails(movieId: movieId)),
      child: MovieDetailsScreen(movieId: movieId),
    );
  }

  // Fournit le Context global pour l’application
  BuildContext globalContext = router.routerDelegate.navigatorKey.currentContext!;
}
