import 'package:product_project/common/widgets/image_with_shimmer.dart' show ImageWithShimmer;
import 'package:product_project/features/common/domain/entities/movie_entity.dart';
import 'package:product_project/features/movies/presentation/widgets/movie_item.dart';

import '../../../../tools/exports.dart';

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  group('MovieItem Widget', () {
    const testMovie = Movie(
      id: 1,
      title: 'Test Movie Title',
      image: 'https://example.com/test_image.jpg',
      description: 'This is a test movie description for testing purposes',
      backdropPath: 'https://example.com/test_backdrop.jpg',
    );

    testWidgets('should display movie information correctly', (WidgetTester tester) async {
      // Arrange
      await pumpApp(
        createMockAppWidget(
          home: Scaffold(body: MovieItem(movieEntity: testMovie)),
        ),
        tester,
      );

      // Act & Assert
      expect(find.text('Test Movie Title'), findsOneWidget);
      expect(find.text('This is a test movie description for testing purposes'), findsOneWidget);

      //+ Secure search by key
      expect(find.byKey(MovieItemKeys.imageWithShimmer.key), findsOneWidget);
      //$ Unsecure search by type
      expect(find.byType(ImageWithShimmer), findsOneWidget);
    });

    testWidgets('should handle empty movie data', (WidgetTester tester) async {
      // Arrange
      const emptyMovie = Movie(id: 2, title: '', image: '', description: '', backdropPath: '');

      await pumpApp(
        createMockAppWidget(
          home: Scaffold(body: MovieItem(movieEntity: emptyMovie)),
        ),
        tester,
      );

      // Act & Assert
      expect(find.text(''), findsNWidgets(2));
    });
  });
}
