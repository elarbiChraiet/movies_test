import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../base/base_robot.dart';

/// Robot pour l'interaction avec l'écran de détails des films
/// Automatise les actions et vérifications sur l'écran de détails
class MovieDetailsRobot extends BaseRobot {
  const MovieDetailsRobot(super.tester);

  /// Vérifier que l'écran de détails du film est affiché
  Future<void> verifyMovieDetailsScreenIsDisplayed() async {
    await waitForUI();

    // Vérifier qu'on a une barre d'application (l'écran de détails en a une)
    verifyExists(find.byType(AppBar), reason: 'Movie details screen should have an app bar');
  }
}
