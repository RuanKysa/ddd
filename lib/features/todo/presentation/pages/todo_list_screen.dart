import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../notifiers/todo_notifier.dart';

class TodoListScreen extends StatelessWidget {
  const TodoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifier = Provider.of<TodoNotifier>(context);
    final controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Minhas Tarefas (DDD)')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(labelText: 'Nova Tarefa'),
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    await notifier.add(controller.text, context);
                    controller.clear();
                  },
                  child: const Text('Adicionar'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: notifier.todos.length,
              itemBuilder: (context, index) {
                final todo = notifier.todos[index];
                return ListTile(
                  title: Text(
                    todo.title.toString(),
                    style: TextStyle(
                      decoration: todo.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  trailing: Checkbox(
                    value: todo.isCompleted,
                    onChanged: (_) => notifier.toggle(todo),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
