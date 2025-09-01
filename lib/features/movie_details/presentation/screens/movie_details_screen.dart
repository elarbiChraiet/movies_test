import '../../../../base/screens/exports.dart';
import '../../binding/movie_details_bindings.dart';
import '../bloc/movie_details_bloc.dart';
import '../bloc/movie_details_states.dart';
import '../widgets/movie_details_content.dart';

class MovieDetailsScreen extends DependencyInjectionWidget {
  static String path = '/movie-details/:id';

  final int movieId;

  MovieDetailsScreen({super.key, required this.movieId})
    : super(dependencies: MovieDetailsBindings());

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MovieDetailsBloc, MovieDetailsState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: state is MovieDetailsLoaded
                ? Text(state.movieDetails.title)
                : Text(context.localizations.loading),
            backgroundColor: Colors.transparent,
            elevation: 0,
          ),
          body: switch (state) {
            MovieDetailsInitial() => const SizedBox.shrink(),
            MovieDetailsLoading() => const LoadingIndicator(),
            MovieDetailsError() => CommonErrorWidget(movieId: movieId, message: state.message),
            MovieDetailsLoaded() => MovieDetailsContent(movieDetails: state.movieDetails),
          },
        );
      },
    );
  }
}
