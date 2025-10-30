import '../../domain/entities/todo.dart';
import '../../domain/entities/todo_title.dart';

// Simula uma fonte local simples
class TodoLocalDataSource {
  final List<Todo> _store = [];

  TodoLocalDataSource() {
    // dados iniciais simulados
    _store.add(
      Todo(id: '1', title: TodoTitle('Comprar leite'), isCompleted: false),
    );
    _store.add(
      Todo(id: '2', title: TodoTitle('Estudar DDD'), isCompleted: true),
    );
  }

  Future<List<Todo>> getAll() async {
    // simula latência
    await Future.delayed(const Duration(milliseconds: 200));
    return List.unmodifiable(_store);
  }

  Future<void> save(Todo todo) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _store.add(todo);
  }

  Future<void> update(Todo todo) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final idx = _store.indexWhere((t) => t.id == todo.id);
    if (idx >= 0) {
      _store[idx] = todo;
    }
  }
}
