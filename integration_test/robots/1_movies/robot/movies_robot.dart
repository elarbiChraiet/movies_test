import 'package:product_project/features/movies/presentation/widgets/movie_item.dart';
import 'package:product_project/features/movies/presentation/widgets/movies_list.dart';

import '../../../../test/tools/exports.dart';
import '../../../base/base_robot.dart';

/// Robot pour l'interaction avec l'écran de liste des films
/// Automatise les actions et vérifications sur la liste des films
class MoviesRobot extends BaseRobot {
  const MoviesRobot(super.tester);

  /// Vérifier que l'écran des films est affiché
  Future<void> verifyMoviesScreenIsDisplayed() async {
    await waitForUI();

    // Vérifier qu'on a une AppBar avec un titre (peu importe la langue)
    verifyExists(find.byType(AppBar), reason: 'Movies screen should have an app bar');

    // Vérifier qu'on n'est pas en état de chargement
    verifyNotExists(
      find.byType(CircularProgressIndicator),
      reason: 'Should not be in loading state',
    );
  }

  /// Attendre que les films se chargent et vérifier que la liste s'affiche
  Future<void> waitForMoviesToLoad() async {
    // Attendre la fin du chargement (max 10 secondes)
    int attempts = 0;
    const maxAttempts = 100; // 10 secondes avec des intervalles de 100ms

    while (attempts < maxAttempts) {
      await tester.pump(const Duration(milliseconds: 100));

      // Vérifier si le chargement est terminé
      if (tester.any(find.byKey(MoviesListKeys.listView.key))) {
        break;
      }

      // Vérifier s'il y a une erreur (peu importe la langue)
      if (tester.any(find.byIcon(Icons.error)) ||
          tester.any(find.textContaining('Error')) ||
          tester.any(find.textContaining('Erreur'))) {
        // Récupérer le message d'erreur pour le débogage
        final errorFinder = find.textContaining('Error');
        if (tester.any(errorFinder)) {
          final errorWidget = tester.widget(errorFinder) as Text;
          throw Exception('Movies failed to load with error: ${errorWidget.data}');
        }
        throw Exception('Movies failed to load with error (language agnostic)');
      }

      attempts++;
    }

    if (attempts >= maxAttempts) {
      throw Exception('Movies took too long to load');
    }

    await waitForUI();
  }

  /// Vérifier que la liste des films est affichée
  void verifyMoviesListIsDisplayed() {
    verifyExists(
      find.byKey(MoviesListKeys.listView.key),
      reason: 'Movies list should be displayed',
    );
  }

  /// Vérifier que les films sont chargés (nombre exact d'éléments)
  void verifyMoviesAreLoaded({required int moviesCount}) {
    expect(
      find.byType(MovieItem),
      findsNWidgets(moviesCount),
      reason: 'At least one movie should be displayed in the list',
    );
  }

  /// Taper sur le premier film de la liste
  Future<void> tapOnFirstMovie() async {
    final movieItems = find.byKey(MovieItemKeys.movieItem.key);

    if (!tester.any(movieItems)) {
      throw Exception('No movies found to tap on');
    }

    await tapOn(movieItems.first);
  }

  /// Vérifier que les films contiennent le contenu attendu

}
