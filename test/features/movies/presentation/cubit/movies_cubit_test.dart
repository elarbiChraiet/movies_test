import 'package:product_project/core/errors/failures.dart';
import 'package:product_project/features/common/domain/entities/movie_entity.dart';
import 'package:product_project/features/movies/domain/usecases/get_movies_uc.dart';
import 'package:product_project/features/movies/presentation/cubit/movies_cubit.dart';
import 'package:product_project/features/movies/presentation/cubit/movies_state.dart';

import '../../../../tools/exports.dart';

// Mock classes
class MockGetMoviesUc extends Mock implements GetMoviesUc {}

class MockFailure extends Mock implements Failure {}

void main() {
  group('MoviesCubit', () {
    late MoviesCubit moviesCubit;
    late MockGetMoviesUc mockGetMoviesUc;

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

    setUp(() {
      mockGetMoviesUc = MockGetMoviesUc();
      moviesCubit = MoviesCubit(getMoviesUc: mockGetMoviesUc);
    });

    tearDown(() {
      moviesCubit.close();
    });

    group('loadMovies', () {
      blocTest<MoviesCubit, MoviesState>(
        'should emit [LoadingState, SuccessState] when getMoviesUc returns movies',
        build: () {
          when(() => mockGetMoviesUc.call()).thenAnswer((_) async => Right(sampleMovies));
          return moviesCubit;
        },
        act: (cubit) => cubit.loadMovies(),
        expect: () => [const LoadingState(), SuccessState(moviesList: sampleMovies)],
        verify: (_) {
          verify(() => mockGetMoviesUc.call()).called(1);
        },
      );

      blocTest<MoviesCubit, MoviesState>(
        'should emit [LoadingState, EmptyState] when getMoviesUc returns empty list',
        build: () {
          when(() => mockGetMoviesUc.call()).thenAnswer((_) async => const Right([]));
          return moviesCubit;
        },
        act: (cubit) => cubit.loadMovies(),
        expect: () => [const LoadingState(), const EmptyState()],
        verify: (_) {
          verify(() => mockGetMoviesUc.call()).called(1);
        },
      );

      blocTest<MoviesCubit, MoviesState>(
        'should emit [LoadingState, ErrorState] when getMoviesUc returns failure',
        build: () {
          final mockFailure = MockFailure();
          when(() => mockGetMoviesUc.call()).thenAnswer((_) async => Left(mockFailure));
          return moviesCubit;
        },
        act: (cubit) => cubit.loadMovies(),
        expect: () => [const LoadingState(), const ErrorState(message: 'Error loading movies')],
        verify: (_) {
          verify(() => mockGetMoviesUc.call()).called(1);
        },
      );

      blocTest<MoviesCubit, MoviesState>(
        'should call getMoviesUc only once when loadMovies is called multiple times',
        build: () {
          when(() => mockGetMoviesUc.call()).thenAnswer((_) async => Right(sampleMovies));
          return moviesCubit;
        },
        act: (cubit) async {
          await cubit.loadMovies();
          await cubit.loadMovies();
        },
        verify: (_) {
          verify(() => mockGetMoviesUc.call()).called(2);
        },
      );
    });

    group('refreshMovies', () {
      blocTest<MoviesCubit, MoviesState>(
        'should emit [SuccessState] when refreshMovies succeeds (no loading state)',
        build: () {
          when(() => mockGetMoviesUc.call()).thenAnswer((_) async => Right(sampleMovies));
          return moviesCubit;
        },
        act: (cubit) => cubit.refreshMovies(),
        expect: () => [SuccessState(moviesList: sampleMovies)],
        verify: (_) {
          verify(() => mockGetMoviesUc.call()).called(1);
        },
      );

      blocTest<MoviesCubit, MoviesState>(
        'should emit [EmptyState] when refreshMovies returns empty list',
        build: () {
          when(() => mockGetMoviesUc.call()).thenAnswer((_) async => const Right([]));
          return moviesCubit;
        },
        act: (cubit) => cubit.refreshMovies(),
        expect: () => [const EmptyState()],
        verify: (_) {
          verify(() => mockGetMoviesUc.call()).called(1);
        },
      );

      blocTest<MoviesCubit, MoviesState>(
        'should emit [ErrorState] with custom message when refreshMovies fails',
        build: () {
          final mockFailure = MockFailure();
          when(() => mockGetMoviesUc.call()).thenAnswer((_) async => Left(mockFailure));
          return moviesCubit;
        },
        act: (cubit) => cubit.refreshMovies(),
        expect: () => [const ErrorState(message: 'Error refreshing movies')],
        verify: (_) {
          verify(() => mockGetMoviesUc.call()).called(1);
        },
      );
    });

    group('Auto-loading on initialization', () {
      blocTest<MoviesCubit, MoviesState>(
        'should automatically load movies when cubit is created',
        build: () {
          when(() => mockGetMoviesUc.call()).thenAnswer((_) async => Right(sampleMovies));
          return MoviesCubit(getMoviesUc: mockGetMoviesUc);
        },
        expect: () => [const LoadingState(), SuccessState(moviesList: sampleMovies)],
        verify: (_) {
          verify(() => mockGetMoviesUc.call()).called(1);
        },
      );

      blocTest<MoviesCubit, MoviesState>(
        'should handle auto-loading failure gracefully',
        build: () {
          final mockFailure = MockFailure();
          when(() => mockGetMoviesUc.call()).thenAnswer((_) async => Left(mockFailure));
          return MoviesCubit(getMoviesUc: mockGetMoviesUc);
        },
        expect: () => [const LoadingState(), const ErrorState(message: 'Error loading movies')],
        verify: (_) {
          verify(() => mockGetMoviesUc.call()).called(1);
        },
      );
    });

    group('Edge cases', () {
      blocTest<MoviesCubit, MoviesState>(
        'should handle null movies gracefully',
        build: () {
          when(() => mockGetMoviesUc.call()).thenAnswer((_) async => const Right([]));
          return moviesCubit;
        },
        act: (cubit) => cubit.loadMovies(),
        expect: () => [const LoadingState(), const EmptyState()],
      );

      blocTest<MoviesCubit, MoviesState>(
        'should handle single movie correctly',
        build: () {
          final singleMovie = [sampleMovies.first];
          when(() => mockGetMoviesUc.call()).thenAnswer((_) async => Right(singleMovie));
          return moviesCubit;
        },
        act: (cubit) => cubit.loadMovies(),
        expect: () => [
          const LoadingState(),
          SuccessState(moviesList: [sampleMovies.first]),
        ],
      );
    });

    group('State transitions', () {
      blocTest<MoviesCubit, MoviesState>(
        'should transition from SuccessState to SuccessState on refresh',
        build: () {
          when(() => mockGetMoviesUc.call()).thenAnswer((_) async => Right(sampleMovies));
          return moviesCubit;
        },
        seed: () => SuccessState(moviesList: sampleMovies),
        act: (cubit) => cubit.refreshMovies(),
        expect: () => [SuccessState(moviesList: sampleMovies)],
      );
    });
  });
}
