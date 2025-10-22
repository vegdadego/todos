import 'package:flutter/material.dart';
import 'package:todos_api/todos_api.dart';

class TodoListTile extends StatelessWidget {
  const TodoListTile({
    required this.todo,
    required this.onToggleCompleted,
    required this.onDismissed,
    required this.onTap,
    super.key,
  });

  final Todo todo;
  final ValueChanged<bool?> onToggleCompleted;
  final DismissDirectionCallback onDismissed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key('todoListTile_dismissible_${todo.id}'),
      onDismissed: onDismissed,
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        color: Theme.of(context).colorScheme.error,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: const Icon(
          Icons.delete,
          color: Colors.white,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ListTile(
          onTap: onTap,
          title: Text(
            todo.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: todo.isCompleted
                ? const TextStyle(decoration: TextDecoration.lineThrough)
                : null,
          ),
          subtitle: Text(
            todo.description,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          leading: Checkbox(
            value: todo.isCompleted,
            onChanged: onToggleCompleted,
          ),
          trailing: const Icon(Icons.chevron_right),
        ),
      ),
    );
  }
}
