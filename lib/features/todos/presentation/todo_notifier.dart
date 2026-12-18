import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_domain/todo_domain.dart';
import '../data/sqflite_todo_repository.dart';

final todoRepositoryProvider = Provider<TodoRepository>(
  (_) => SqfliteTodoRepository());

final todoListProvider = StateNotifierProvider<TodoListNotifier,
    AsyncValue<List<Todo>>>((ref) =>
  TodoListNotifier(ref.watch(todoRepositoryProvider)));

class TodoListNotifier extends StateNotifier<AsyncValue<List<Todo>>> {
  TodoListNotifier(this._repository) : super(const AsyncValue.loading()) {
    loadTodos();
  }
  final TodoRepository _repository;

  Future<void> loadTodos() async {
    state = const AsyncValue.loading();
    try {
      state = AsyncValue.data(await _repository.getTodos());
    } catch (error, stack) {
      state = AsyncValue.error(error, stack);
    }
  }

  Future<void> addTodo(String title, String description) async {
    await _repository.addTodo(Todo(
      id: null, title: title.trim(), description: description.trim(),
      createdAt: DateTime.now()));
    await loadTodos();
  }

  Future<void> updateTodo(Todo todo) async {
    await _repository.updateTodo(todo);
    await loadTodos();
  }

  Future<void> toggleCompleted(Todo todo) =>
    updateTodo(todo.copyWith(isCompleted: !todo.isCompleted));

  /// Deletes a task and returns its previous data so the UI can offer Undo.
  Future<Todo?> deleteTodo(int id) async {
    final todos = state.asData?.value ?? const <Todo>[];
    Todo? deletedTodo;
    for (final todo in todos) {
      if (todo.id == id) {
        deletedTodo = todo;
        break;
      }
    }

    await _repository.deleteTodo(id);
    await loadTodos();
    return deletedTodo;
  }

  /// Restores a previously deleted task. Its original creation date is kept,
  /// so it returns to its previous position in the list.
  Future<void> restoreTodo(Todo todo) async {
    await _repository.addTodo(todo);
    await loadTodos();
  }

  Future<Todo?> findTodo(int id) => _repository.getTodoById(id);
}
