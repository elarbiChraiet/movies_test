import 'package:product_project/features/common/domain/entities/movie_entity.dart';
import 'package:product_project/features/movies/presentation/widgets/movies_list.dart';

import '../../../../tools/exports.dart';

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  group('MoviesList', () {
    // Sample test data
    final List<Movie> sampleMovies = [
      const Movie(
        id: 1,
        title: 'Test Movie 1',
        image: '/test1.jpg',
        description: 'Test overview 1',
        backdropPath: '/backdrop1.jpg',
      ),
      const Movie(
        id: 2,
        title: 'Test Movie 2',
        image: '/test2.jpg',
        description: 'Test overview 2',
        backdropPath: '/backdrop2.jpg',
      ),
    ];

    testWidgets('should display movies list correctly', (WidgetTester tester) async {
      // Arrange
      final moviesList = MoviesList(movies: sampleMovies);

      // Act
      await pumpApp(createMockAppWidget(home: Scaffold(body: moviesList)), tester);

      // Assert
      expect(find.byKey(MoviesListKeys.listView.key), findsOneWidget);
    });
  });
}
