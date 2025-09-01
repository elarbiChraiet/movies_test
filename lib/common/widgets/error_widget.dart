import '../../base/screens/exports.dart';
import '../../features/movie_details/presentation/bloc/movie_details_bloc.dart';
import '../../features/movie_details/presentation/bloc/movie_details_events.dart';

class CommonErrorWidget extends StatelessWidget {
  const CommonErrorWidget({super.key, required this.movieId, required this.message});

  final int movieId;
  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.error_outline, size: 64.h, color: colorScheme.error),
        const VerticalSpacing(16),
        Text(
          '${context.localizations.error}: $message',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16.sp, color: colorScheme.onSurface),
        ),
        const VerticalSpacing(16),
        ElevatedButton(
          onPressed: () => context.read<MovieDetailsBloc>().add(GetMovieDetails(movieId: movieId)),
          child: Text(context.localizations.retry),
        ),
      ],
    );
  }
}
