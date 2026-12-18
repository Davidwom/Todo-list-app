import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_domain/todo_domain.dart';
import 'package:todo_list_app/app/todo_app.dart';
import 'package:todo_list_app/features/todos/presentation/todo_providers.dart';

class FakeTodoRepository implements TodoRepository {
  @override
  Future<List<Todo>> getTodos() async => [];

  @override
  Future<Todo?> getTodoById(int id) async => null;

  @override
  Future<Todo> addTodo(Todo todo) async => todo.copyWith(id: 1);

  @override
  Future<void> updateTodo(Todo todo) async {}

  @override
  Future<void> deleteTodo(int id) async {}
}

void main() {
  testWidgets('Todo app displays the home screen', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          todoRepositoryProvider.overrideWithValue(FakeTodoRepository()),
        ],
        child: const TodoApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('My Todo List'), findsOneWidget);
    expect(find.text('Add task'), findsOneWidget);
    expect(find.text('Nothing here yet'), findsOneWidget);
  });
}
