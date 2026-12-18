import 'package:flutter/material.dart';
import 'package:todo_domain/todo_domain.dart';

class TodoTile extends StatelessWidget {
  const TodoTile({
    super.key,
    required this.todo,
    required this.onTap,
    required this.onToggle,
  });
  final Todo todo;
  final VoidCallback onTap;
  final ValueChanged<bool?> onToggle;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 10),
    child: ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      leading: Checkbox(value: todo.isCompleted, onChanged: onToggle),
      title: Text(
        todo.title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
          color: todo.isCompleted ? Colors.grey : null,
        ),
      ),
      subtitle: Text(
        todo.description.isEmpty ? 'No description' : todo.description,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: const Icon(Icons.chevron_right),
    ),
  );
}
