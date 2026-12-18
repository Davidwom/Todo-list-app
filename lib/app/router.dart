import 'package:go_router/go_router.dart';

import '../features/todos/presentation/screens/todo_details_screen.dart';
import '../features/todos/presentation/screens/todo_form_screen.dart';
import '../features/todos/presentation/screens/todo_list_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (_, _) => const TodoListScreen()),
    GoRoute(path: '/todo/new', builder: (_, _) => const TodoFormScreen()),
    GoRoute(
      path: '/todo/:id',
      builder: (_, state) =>
          TodoDetailsScreen(todoId: int.parse(state.pathParameters['id']!)),
    ),
    GoRoute(
      path: '/todo/:id/edit',
      builder: (_, state) =>
          TodoFormScreen(todoId: int.parse(state.pathParameters['id']!)),
    ),
  ],
);
