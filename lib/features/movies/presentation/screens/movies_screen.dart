import '../../../../app/app_cubit.dart';
import '../../../../base/screens/exports.dart';
import '../../binding/movies_bindings.dart';
import '../cubit/movies_cubit.dart';
import '../cubit/movies_state.dart';
import '../widgets/movies_list.dart';

part '../widgets/app_bar.dart';

class MoviesScreen extends DependencyInjectionWidget {
  static String path = '/movies';

  MoviesScreen({super.key}) : super(dependencies: MoviesBindings());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _AppBar(),
      body: BlocBuilder<MoviesCubit, MoviesState>(
        builder: (context, state) => switch (state) {
          LoadingState() => const CircularProgressIndicator(
            color: AppColors.onErrorDark,
          ).center().repaintBoundary(),
          ErrorState() => Text('${context.localizations.error} ${state.message}').center(),
          EmptyState() => Text(context.localizations.loading).center(),
          SuccessState(:final moviesList) => MoviesList(
            movies: moviesList,
            onRefresh: () => context.read<MoviesCubit>().refreshMovies(),
          ),
        },
      ),
    );
  }
}
