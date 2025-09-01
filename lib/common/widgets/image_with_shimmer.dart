import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';

import '../../base/screens/exports.dart';

class ImageWithShimmer extends StatelessWidget {
  final String imageUrl;
  final double height;
  final double width;
  final bool clipped;

  const ImageWithShimmer({
    super.key,
    required this.imageUrl,
    required this.height,
    required this.width,
    this.clipped = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    return ClipRRect(
      borderRadius: clipped ? BorderRadius.circular(8.r) : BorderRadius.zero,
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        height: height,
        width: width,
        fit: BoxFit.cover,
        // Optimisation du placeholder pour éviter les reconstructions
        placeholder: (_, _) => Shimmer.fromColors(
          baseColor: colorScheme.surface.withValues(alpha: 0.3),
          highlightColor: colorScheme.surface.withValues(alpha: 0.1),
          child: Container(height: height, color: colorScheme.surface),
        ),
        errorWidget: (_, _, _) => Icon(Icons.error, color: colorScheme.error),
      ).repaintBoundary(),
    );
  }
}
