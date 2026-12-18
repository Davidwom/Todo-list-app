# To-Do List App
Project Description

This is a To-Do List application developed using Flutter. It helps users organize and manage daily tasks through a simple and user-friendly interface.

Main Features

Add new tasks with a title and optional description.

View all tasks on the home screen.

View task details on a separate screen.

Mark tasks as completed.

Edit existing tasks.

Delete tasks with an Undo option to restore accidentally deleted tasks.

Technologies Used

Flutter: For building the application.

Dart: Main programming language.

Riverpod: For state management.

GoRouter: For navigation between screens.

SQLite: For local task data storage.

AI Usage and Justification

AI (ChatGPT) was used as a development assistant throughout this project. It helped me understand Flutter concepts, organize the project structure, explain code and individual files, troubleshoot programming errors, and improve application functionality, including the Undo feature.

I used AI because it helped me understand unfamiliar concepts, solve development problems, and learn better programming practices. I reviewed and worked with the suggested solutions to improve my understanding of the application.

The project was developed as a learning exercise to improve my Flutter and Dart programming skills.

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
