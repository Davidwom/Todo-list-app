import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../todo_notifier.dart';

class TodoDetailsScreen extends ConsumerWidget {
  const TodoDetailsScreen({super.key, required this.todoId});
  final int todoId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todosAsync = ref.watch(todoListProvider);
    return todosAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, _) => Scaffold(body: Center(child: Text('Error: $error'))),
      data: (todos) {
        final matches = todos.where((todo) => todo.id == todoId);
        if (matches.isEmpty) {
          return Scaffold(
            appBar: AppBar(
              leading: IconButton(
                tooltip: 'Back',
                onPressed: () => context.pop(),
                icon: const Text('←', style: TextStyle(fontSize: 25)),
              ),
            ),
            body: const Center(child: Text('Task not found')),
          );
        }
        final todo = matches.first;
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              tooltip: 'Back',
              onPressed: () => context.pop(),
              icon: const Text('←', style: TextStyle(fontSize: 25)),
            ),
            title: const Text('Task details'),
            actions: [
              TextButton(
                onPressed: () => context.push('/todo/$todoId/edit'),
                child: const Text('Edit', style: TextStyle(color: Colors.white)),
              ),
              TextButton(
                onPressed: () async {
                  final shouldDelete = await showDialog<bool>(
                    context: context,
                    builder: (dialogContext) => AlertDialog(
                      title: const Text('Delete task?'),
                      content: const Text('This task will be permanently deleted.'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(dialogContext, false),
                          child: const Text('Cancel'),
                        ),
                        FilledButton(
                          onPressed: () => Navigator.pop(dialogContext, true),
                          child: const Text('Delete'),
                        ),
                      ],
                    ),
                  );
                  if (shouldDelete == true) {
                    await ref.read(todoListProvider.notifier).deleteTodo(todoId);
                    if (context.mounted) context.pop();
                  }
                },
                child: const Text('Delete', style: TextStyle(color: Colors.white)),
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Chip(
                avatar: Text(todo.isCompleted ? '✓' : '•'),
                label: Text(todo.isCompleted ? 'Completed' : 'In progress'),
              ),
              const SizedBox(height: 12),
              Text(
                todo.title,
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Text(
                'DESCRIPTION',
                style: Theme.of(context).textTheme.labelLarge
                    ?.copyWith(color: Theme.of(context).colorScheme.primary),
              ),
              const SizedBox(height: 8),
              Text(
                todo.description.isEmpty
                    ? 'No description was added.'
                    : todo.description,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 28),
              OutlinedButton(
                onPressed: () =>
                    ref.read(todoListProvider.notifier).toggleCompleted(todo),
                child: Text(
                  todo.isCompleted ? 'Mark as active' : 'Mark as completed',
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
