import '../entities/todo.dart';
import '../repositories/i_todo_repository.dart';

class AddTodo {
  final ITodoRepository repository;
  AddTodo(this.repository);

  Future<void> call(Todo todo) async {
    await repository.saveTodo(todo);
  }
}
