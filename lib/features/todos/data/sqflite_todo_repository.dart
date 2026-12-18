import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import 'package:todo_domain/todo_domain.dart';

class SqfliteTodoRepository implements TodoRepository {
  Database? _database;

  Future<Database> get _db async {
    if (_database != null) return _database!;
    final dbPath = await getDatabasesPath();
    _database = await openDatabase(
      p.join(dbPath, 'todos.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE todos (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            description TEXT NOT NULL DEFAULT '',
            is_completed INTEGER NOT NULL DEFAULT 0,
            created_at TEXT NOT NULL
          )
        ''');
      },
    );
    return _database!;
  }

  @override
  Future<List<Todo>> getTodos() async {
    final rows = await (await _db).query('todos', orderBy: 'created_at DESC, id DESC');
    return rows.map(Todo.fromMap).toList();
  }

  @override
  Future<Todo?> getTodoById(int id) async {
    final rows = await (await _db).query(
      'todos', where: 'id = ?', whereArgs: [id], limit: 1);
    return rows.isEmpty ? null : Todo.fromMap(rows.first);
  }

  @override
  Future<Todo> addTodo(Todo todo) async {
    final values = todo.toMap()..remove('id');
    final id = await (await _db).insert('todos', values);
    return todo.copyWith(id: id);
  }

  @override
  Future<void> updateTodo(Todo todo) async {
    final values = todo.toMap()..remove('id');
    await (await _db).update('todos', values,
      where: 'id = ?', whereArgs: [todo.id]);
  }

  @override
  Future<void> deleteTodo(int id) async {
    await (await _db).delete('todos', where: 'id = ?', whereArgs: [id]);
  }
}
