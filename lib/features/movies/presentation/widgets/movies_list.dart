import '../../../../base/screens/exports.dart';
import '../../../common/domain/entities/movie_entity.dart';
import 'movie_item.dart';

@visibleForTesting
enum MoviesListKeys { listView }

class MoviesList extends StatelessWidget {
  final List<Movie> movies;
  final Future<void> Function()? onRefresh;

  const MoviesList({super.key, required this.movies, this.onRefresh});

  @override
  Widget build(BuildContext context) => ListView.builder(
    key: MoviesListKeys.listView.key,

    padding: EdgeInsets.all(12.w),

    // pour pull-to-refresh même si peu d'items
    physics: BouncingScrollPhysics(parent: const AlwaysScrollableScrollPhysics()),

    //= PERFORMANCE OPTIMIZATIONS
    addRepaintBoundaries: true,
    cacheExtent: 500.0, // Précharge 500px d'items
    addAutomaticKeepAlives: false, // Évite de garder les items en mémoire
    // - DATASOURCE
    itemCount: movies.length,
    itemBuilder: (context, index) =>
        MovieItem(key: ValueKey(movies[index]), movieEntity: movies[index]),
  ).onRefresh(onRefresh);
}
