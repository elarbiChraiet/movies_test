import '../../../../base/screens/exports.dart';
import '../../../common/domain/entities/movie_entity.dart';
import '../../../movie_details/presentation/screens/movie_details_screen.dart';

@visibleForTesting
enum MovieItemKeys { movieItem, imageWithShimmer }

class MovieItem extends StatelessWidget {
  final Movie movieEntity;
  const MovieItem({super.key, required this.movieEntity});

  @override
  Widget build(BuildContext context) {
    return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ImageWithShimmer(
              key: MovieItemKeys.imageWithShimmer.key,
              imageUrl: movieEntity.image,
              width: 110.w,
              height: 100.h,
              clipped: true,
            ).overallPadding(8),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movieEntity.title,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Theme.of(context).colorScheme.primary),
                ).customPadding(bottom: 6),
                Text(
                  movieEntity.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.title,
                ).customPadding(top: 14),
              ],
            ).expanded(),
          ],
        )
        .onPressed(
          key: MovieItemKeys.movieItem.key,
          () => context.push(MovieDetailsScreen.path.replaceAll(':id', '${movieEntity.id}')),
        )
        .withCard()
        .repaintBoundary();
  }
}
