import "package:product_project/app/app_widget.dart";
import "package:product_project/app/environment/app_environment.dart";

import "../test/tools/exports.dart";
import "binding/test_app_bindings.dart";
import "robots/1_movies/binding/test_movies_bindings.dart";
import "robots/1_movies/mocks/test_movies_mocks.dart";
import "robots/2_movie_details/binding/test_movie_details_bindings.dart";
import "robots/index.dart";

void main() {
  setupIntegrationTestEnvironment();

  late MoviesRobot moviesRobot;
  late MovieDetailsRobot movieDetailsRobot;

  group('Movies Integration Test - ', () {
    testWidgets("Load movies list, tap on movie, and view details", (tester) async {
      //@ Initialisation de l'environnement et des dépendances
      await AppEnvironment.initialize(Environments.dev);

      //$ Bindings de l'application (dépendances globales)
      await TestAppBindings.all();

      //$ Bindings des fonctionnalités (mocks spécifiques)
      TestMoviesBindings.inject(); //! MOVIES
      TestMovieDetailsBindings.inject(); //! MOVIE DETAILS

      // Initialisation des robots d'automatisation UI
      moviesRobot = MoviesRobot(tester);
      movieDetailsRobot = MovieDetailsRobot(tester);

      // Lancement de l'application
      await tester.pumpWidget(
        const AppWidget(
          showMaterialGrid: false,
          invertOversizedImages: false,
          showPerformanceOverlay: false,
        ),
      );

      // Attente du chargement initial de l'app
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Étape 1: Vérification de l'affichage de l'écran des films
      await moviesRobot.verifyMoviesScreenIsDisplayed();

      // Étape 2: Attente du chargement des films
      await moviesRobot.waitForMoviesToLoad();

      // Étape 3: Vérification de l'affichage de la liste des films
      moviesRobot.verifyMoviesListIsDisplayed();
      moviesRobot.verifyMoviesAreLoaded(moviesCount: MockMoviesCubit.moviesCount);

      // Étape 4: Clic sur le premier film
      await moviesRobot.tapOnFirstMovie();

      // Étape 5: Vérification de l'affichage de l'écran de détails
      await movieDetailsRobot.verifyMovieDetailsScreenIsDisplayed();
    });
  });
}
