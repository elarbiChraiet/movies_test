// This file imports all test files to ensure they are all run together
// Run with: flutter test test/features/movies/all_tests.dart

import 'presentation/cubit/movies_cubit_test.dart' as movies_cubit_test;
import 'presentation/cubit/movies_state_test.dart' as movies_state_test;
import 'presentation/widgets/movie_item_test.dart' as movie_item_test;
import 'presentation/widgets/movies_list_test.dart' as movies_list_test;

void main() {
  // Run all test groups
  movies_cubit_test.main();
  movies_state_test.main();
  movies_list_test.main();
  movie_item_test.main();
}
