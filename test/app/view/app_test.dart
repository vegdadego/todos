// Ignore for testing purposes

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todos/app/app.dart';
import 'package:flutter_todos/home/home.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todos_repository/todos_repository.dart';

class MockTodosRepository extends Mock implements TodosRepository {}

void main() {
  group('App', () {
    late TodosRepository todosRepository;

    setUp(() {
      todosRepository = MockTodosRepository();
    });

    testWidgets('renders HomePage', (tester) async {
      await tester.pumpWidget(
        App(todosRepository: todosRepository),
      );
      expect(find.byType(HomePage), findsOneWidget);
    });
  });
}
