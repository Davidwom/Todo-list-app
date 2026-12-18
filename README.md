# To-Do List App

A Flutter To-Do List application built with **GoRouter** for navigation and **Riverpod** for state management.

## Feature-first project structure

```text
lib/
  app/
    router.dart
    theme.dart
    todo_app.dart
  core/
    widgets/
      empty_state.dart
    extensions/
  features/
    todos/
      presentation/
        screens/
          todo_list_screen.dart
          todo_form_screen.dart
          todo_details_screen.dart
        widgets/
          todo_tile.dart
        todo_notifier.dart
      data/
        sqflite_todo_repository.dart
  main.dart
packages/
  todo_domain/
    lib/
      src/
        todo.dart
        todo_repository.dart
      todo_domain.dart
test/
  widget_test.dart
```

## Assignment requirements

- Home screen opens first and displays saved tasks.
- Add task with a required title and optional description.
- New tasks appear first.
- Mark tasks complete; completed titles are crossed out.
- Tap a task to open its separate details screen with the full description.
- GoRouter handles navigation and Riverpod manages todo state.
- Editing and SQLite persistence are additional features.

## Run

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d windows
```

The Windows desktop target uses `sqflite_common_ffi`; Android/iOS use the native `sqflite` plugin.
