import 'todo.dart';

abstract interface class TodoRepository {
  Future<List<Todo>> getTodos();
  Future<Todo?> getTodoById(int id);
  Future<Todo> addTodo(Todo todo);
  Future<void> updateTodo(Todo todo);
  Future<void> deleteTodo(int id);
}
