import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../todo_providers.dart';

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
            appBar: AppBar(),
            body: const Center(child: Text('Task not found')),
          );
        }
        final todo = matches.first;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Task details'),
            actions: [
              IconButton(
                tooltip: 'Edit task',
                onPressed: () => context.push('/todo/$todoId/edit'),
                icon: const Icon(Icons.edit_outlined),
              ),
              IconButton(
                tooltip: 'Delete task',
                onPressed: () async {
                  await ref.read(todoListProvider.notifier).deleteTodo(todoId);
                  if (context.mounted) context.pop();
                },
                icon: const Icon(Icons.delete_outline),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Chip(
                avatar: Icon(
                  todo.isCompleted ? Icons.check_circle : Icons.pending_actions,
                  size: 18,
                ),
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
              OutlinedButton.icon(
                onPressed: () =>
                    ref.read(todoListProvider.notifier).toggleCompleted(todo),
                icon: Icon(todo.isCompleted ? Icons.undo : Icons.check),
                label: Text(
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
