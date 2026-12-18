import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_domain/todo_domain.dart';
import '../../../../core/widgets/empty_state.dart';
import '../todo_notifier.dart';
import '../widgets/todo_tile.dart';

enum TodoFilter { all, active, completed }

class TodoListScreen extends ConsumerStatefulWidget {
  const TodoListScreen({super.key});
  @override
  ConsumerState<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends ConsumerState<TodoListScreen> {
  TodoFilter _filter = TodoFilter.all;

  @override
  Widget build(BuildContext context) {
    final todosAsync = ref.watch(todoListProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('My Todo List')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/todo/new'),
        icon: const Text('+', style: TextStyle(fontSize: 26, height: 1)),
        label: const Text('Add task'),
      ),
      body: todosAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Could not load tasks: $error')),
        data: (todos) {
          final visible = todos.where((todo) {
            if (_filter == TodoFilter.active) return !todo.isCompleted;
            if (_filter == TodoFilter.completed) return todo.isCompleted;
            return true;
          }).toList();
          final done = todos.where((todo) => todo.isCompleted).length;
          return Column(children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6541C1), Color(0xFF9274DF)]),
                borderRadius: BorderRadius.circular(18)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Make today count!',
                    style: TextStyle(color: Colors.white, fontSize: 20,
                      fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('${todos.length - done} tasks remaining • $done completed',
                    style: const TextStyle(color: Colors.white)),
                ]),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: SegmentedButton<TodoFilter>(
                segments: const [
                  ButtonSegment(value: TodoFilter.all, label: Text('All')),
                  ButtonSegment(value: TodoFilter.active, label: Text('Active')),
                  ButtonSegment(value: TodoFilter.completed, label: Text('Done')),
                ],
                selected: {_filter},
                onSelectionChanged: (value) {
                  setState(() => _filter = value.first);
                },
              ),
            ),
            Expanded(
              child: visible.isEmpty ? const EmptyState() :
                RefreshIndicator(
                  onRefresh: () => ref.read(todoListProvider.notifier).loadTodos(),
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
                    itemCount: visible.length,
                    itemBuilder: (context, index) {
                      final todo = visible[index];
                      return TodoTile(
                        todo: todo,
                        onTap: () => context.push('/todo/${todo.id}'),
                        onToggle: (_) => ref.read(todoListProvider.notifier)
                            .toggleCompleted(todo),
                        onDelete: () => _deleteTodo(context, ref, todo),
                      );
                    },
                  ),
                ),
            ),
          ]);
        },
      ),
    );
  }

  Future<void> _deleteTodo(
    BuildContext context,
    WidgetRef ref,
    Todo todo,
  ) async {
    final notifier = ref.read(todoListProvider.notifier);
    final deletedTodo = await notifier.deleteTodo(todo.id!);
    if (!context.mounted || deletedTodo == null) return;

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text('"${deletedTodo.title}" deleted'),
        duration: const Duration(seconds: 5),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () async {
            await notifier.restoreTodo(deletedTodo);
          },
        ),
      ),
    );
  }
}
