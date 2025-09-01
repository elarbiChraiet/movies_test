import 'package:product_project/features/common/domain/entities/movie_entity.dart';
import 'package:product_project/features/movies/presentation/cubit/movies_state.dart';

import '../../../../tools/exports.dart';

void main() {
  group('MoviesState', () {
    group('SuccessState', () {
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

      test('should be equal to another SuccessState with same movies', () {
        // Arrange & Act
        final state1 = SuccessState(moviesList: sampleMovies);
        final state2 = SuccessState(moviesList: sampleMovies);

        // Assert
        expect(state1, equals(state2));
        expect(state1.props, equals(state2.props));
      });

      test('should not be equal to SuccessState with different movies', () {
        // Arrange
        final differentMovies = [sampleMovies.first];
        final state1 = SuccessState(moviesList: sampleMovies);
        final state2 = SuccessState(moviesList: differentMovies);

        // Assert
        expect(state1, isNot(equals(state2)));
        expect(state1.props, isNot(equals(state2.props)));
      });

      test('should handle empty movies list', () {
        // Arrange
        final state = SuccessState(moviesList: []);

        // Assert
        expect(state.props, contains([]));
        expect(state.moviesList, isEmpty);
      });
    });

    group('ErrorState', () {
      test('should be equal to another ErrorState with same message', () {
        // Arrange & Act
        const state1 = ErrorState(message: 'Test error');
        const state2 = ErrorState(message: 'Test error');

        // Assert
        expect(state1, equals(state2));
        expect(state1.props, equals(state2.props));
      });

      test('should not be equal to ErrorState with different message', () {
        // Arrange
        const state1 = ErrorState(message: 'Test error 1');
        const state2 = ErrorState(message: 'Test error 2');

        // Assert
        expect(state1, isNot(equals(state2)));
        expect(state1.props, isNot(equals(state2.props)));
      });

      test('should have message in props', () {
        // Arrange
        const message = 'Test error message';
        const state = ErrorState(message: message);

        // Assert
        expect(state.props, contains(message));
        expect(state.props.length, equals(1));
      });

      test('should handle empty message', () {
        // Arrange
        const state = ErrorState(message: '');

        // Assert
        expect(state.props, contains(''));
        expect(state.message, isEmpty);
      });
    });
  });
}
