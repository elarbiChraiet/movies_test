import '../../../../base/screens/exports.dart';
import '../../../common/domain/entities/movie_entity.dart';

class MovieDetailsContent extends StatelessWidget {
  final Movie movieDetails;

  const MovieDetailsContent({super.key, required this.movieDetails});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (movieDetails.backdropPath.isNotEmpty)
            ImageWithShimmer(
              imageUrl: movieDetails.backdropPath,
              height: 250.h,
              width: MediaQuery.sizeOf(context).width,
            ),

          Row(
            spacing: 16.w,
            children: [
              if (movieDetails.image.isNotEmpty)
                ImageWithShimmer(
                  imageUrl: movieDetails.image,
                  height: 180.h,
                  width: 100.w,
                ).clipRRect(borderRadius: BorderRadius.circular(8.r)),

              Column(
                spacing: 8.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movieDetails.title,
                    style: TextStyle(
                      fontSize: 24.sp, 
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),

                  if (movieDetails.description.isNotEmpty)
                    Text(
                      movieDetails.description,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ).decorate(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                ],
              ).expanded(),
            ],
          ).customPadding(top: 16.h, left: 12.w, right: 12.w),
        ],
      ),
    );
  }
}
