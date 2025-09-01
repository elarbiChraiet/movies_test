import 'package:flutter_test/flutter_test.dart';

/// Classe de base pour tous les robots d'automatisation UI
/// Fournit les fonctionnalités communes pour l'interaction avec les widgets
abstract class BaseRobot {
  final WidgetTester tester;

  const BaseRobot(this.tester);

  /// Attendre que l'arbre des widgets se stabilise
  Future<void> waitForUI() async {
    await tester.pumpAndSettle();
  }

  /// Attendre une durée spécifique
  Future<void> waitFor(Duration duration) async {
    await tester.pump(duration);
  }

  /// Taper sur un widget trouvé par le finder
  Future<void> tapOn(Finder finder) async {
    await tester.tap(finder);
    await waitForUI();
  }

  /// Faire défiler jusqu'à ce qu'un widget soit visible
  Future<void> scrollUntilVisible(
    Finder finder,
    Finder scrollable, {
    double delta = 100.0,
    int maxScrolls = 50,
  }) async {
    int scrollCount = 0;
    while (!tester.any(finder) && scrollCount < maxScrolls) {
      await tester.drag(scrollable, Offset(0, -delta));
      await tester.pump();
      scrollCount++;
    }

    if (!tester.any(finder)) {
      throw Exception('Widget not found after $maxScrolls scrolls');
    }
  }

  /// Vérifier qu'un widget existe
  void verifyExists(Finder finder, {String? reason}) {
    expect(finder, findsOneWidget, reason: reason);
  }

  /// Vérifier qu'un nombre spécifique de widgets existe
  void verifyExistsMultiple(Finder finder, int count, {String? reason}) {
    expect(finder, findsNWidgets(count), reason: reason);
  }

  /// Vérifier qu'un widget n'existe pas
  void verifyNotExists(Finder finder, {String? reason}) {
    expect(finder, findsNothing, reason: reason);
  }

  /// Vérifier le contenu textuel
  void verifyText(String text, {String? reason}) {
    expect(find.text(text), findsOneWidget, reason: reason);
  }

  /// Vérifier que le texte contient un contenu spécifique
  void verifyTextContains(String partialText, {String? reason}) {
    expect(find.textContaining(partialText), findsAtLeastNWidgets(1), reason: reason);
  }
}
