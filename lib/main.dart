import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'features/todo/data/datasources/todo_local_datasource.dart';
import 'features/todo/data/repositories/todo_repository_impl.dart';
import 'features/todo/presentation/notifiers/todo_notifier.dart';
import 'features/todo/presentation/pages/todo_list_screen.dart';

void main() {
  final localDataSource = TodoLocalDataSource();
  final repository = TodoRepositoryImpl(localDataSource);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => TodoNotifier(
            getTodos: repository.getTodos,
            addTodo: repository.saveTodo,
            toggleTodo: repository.updateTodo,
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'DDD Refactor Challenge',
      home: TodoListScreen(),
    );
  }
}
