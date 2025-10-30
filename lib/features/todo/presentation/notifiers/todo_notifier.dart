import 'package:flutter/material.dart';
import '../../domain/entities/todo.dart';
import '../../domain/entities/todo_title.dart';
import '../../domain/usecases/add_todo.dart';
import '../../domain/usecases/get_todos.dart';
import '../../domain/usecases/toggle_todo_status.dart';
import '../../data/repositories/todo_repository_impl.dart';

// Este Notifier depende diretamente de casos de uso no Domain.
class TodoNotifier extends ChangeNotifier {
  final Future<List<Todo>> Function() getTodos;
  final Future<void> Function(Todo) addTodo;
  final Future<void> Function(Todo) toggleTodo;

  List<Todo> _todos = [];
  List<Todo> get todos => List.unmodifiable(_todos);

  TodoNotifier({
    required this.getTodos,
    required this.addTodo,
    required this.toggleTodo,
  }) {
    load();
  }

  Future<void> load() async {
    _todos = await getTodos();
    notifyListeners();
  }

  Future<void> add(String titleText, BuildContext context) async {
    try {
      final title = TodoTitle(titleText);
      final todo = Todo(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
      );
      await addTodo(todo);
      _todos = await getTodos();
      notifyListeners();
    } catch (e) {
      // repassa erro para a UI
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

    Future<void> toggle(Todo todo) async {
    // cria uma cópia com o estado invertido
    final toggled = todo.copyWith(isCompleted: !todo.isCompleted);
    // chama a função injetada (que normalmente é repository.updateTodo)
    await toggleTodo(toggled);
    // recarrega a lista e notifica a UI
    _todos = await getTodos();
    notifyListeners();
  }
}
