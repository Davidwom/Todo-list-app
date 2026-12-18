import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_domain/todo_domain.dart';

import '../todo_notifier.dart';

class TodoFormScreen extends ConsumerStatefulWidget {
  const TodoFormScreen({super.key, this.todoId});
  final int? todoId;
  @override
  ConsumerState<TodoFormScreen> createState() => _TodoFormScreenState();
}

class _TodoFormScreenState extends ConsumerState<TodoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  Todo? _existing;
  bool _loading = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    if (widget.todoId != null) _loadTodo();
  }

  Future<void> _loadTodo() async {
    setState(() => _loading = true);
    final todo = await ref
        .read(todoListProvider.notifier)
        .findTodo(widget.todoId!);
    if (!mounted) return;
    _existing = todo;
    _title.text = todo?.title ?? '';
    _description.text = todo?.description ?? '';
    setState(() => _loading = false);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final notifier = ref.read(todoListProvider.notifier);
    if (_existing == null) {
      await notifier.addTodo(_title.text, _description.text);
    } else {
      await notifier.updateTodo(
        _existing!.copyWith(
          title: _title.text.trim(),
          description: _description.text.trim(),
        ),
      );
    }
    if (mounted) context.pop();
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.todoId != null;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => context.pop(),
          icon: const Text('←', style: TextStyle(fontSize: 25)),
        ),
        title: Text(editing ? 'Edit task' : 'Create task'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  TextFormField(
                    controller: _title,
                    autofocus: !editing,
                    decoration: const InputDecoration(
                      labelText: 'Title *',
                      hintText: 'What do you need to do?',
                    ),
                    textCapitalization: TextCapitalization.sentences,
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Please enter a title'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _description,
                    decoration: const InputDecoration(
                      labelText: 'Description (optional)',
                      hintText: 'Add more details...',
                    ),
                    minLines: 4,
                    maxLines: 7,
                    textCapitalization: TextCapitalization.sentences,
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: _saving ? null : _save,
                    child: Text(_saving ? 'Saving...' : 'Save task'),
                  ),
                ],
              ),
            ),
    );
  }
}
