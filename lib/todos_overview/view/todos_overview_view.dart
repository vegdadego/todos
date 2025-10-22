import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todos/edit_todo/edit_todo.dart';
import 'package:flutter_todos/l10n/l10n.dart';
import 'package:flutter_todos/todos_overview/todos_overview.dart';

class TodosOverviewView extends StatelessWidget {
  const TodosOverviewView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TodosOverviewBloc, TodosOverviewState>(
      listenWhen: (previous, current) =>
          previous.lastDeletedTodo != current.lastDeletedTodo &&
          current.lastDeletedTodo != null,
      listener: (context, state) {
        final messenger = ScaffoldMessenger.of(context);
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                context.l10n.todosOverviewSnackbarTodoDeleted(
                  state.lastDeletedTodo!.title,
                ),
              ),
              action: SnackBarAction(
                label: context.l10n.todosOverviewSnackbarUndoButtonTitle,
                onPressed: messenger.hideCurrentSnackBar,
              ),
            ),
          );
      },
      builder: (context, state) {
        if (state.todos.isEmpty) {
          if (state.status == TodosOverviewStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status != TodosOverviewStatus.success) {
            return const SizedBox();
          }

          return Center(
            child: Text(
              context.l10n.todosOverviewEmptyText,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          );
        }

        return ListView(
          children: [
            for (final todo in state.filteredTodos)
              TodoListTile(
                todo: todo,
                onToggleCompleted: (isCompleted) {
                  if (isCompleted != null) {
                    context.read<TodosOverviewBloc>().add(
                      TodosOverviewTodoCompletionToggled(
                        todo: todo,
                        isCompleted: isCompleted,
                      ),
                    );
                  }
                },
                onDismissed: (_) {
                  context.read<TodosOverviewBloc>().add(
                    TodosOverviewTodoDeleted(todo),
                  );
                },
                onTap: () {
                  // We don't care about the result of the push operation.
                  // ignore: discarded_futures
                  Navigator.of(context).push(
                    EditTodoPage.route(initialTodo: todo),
                  );
                },
              ),
          ],
        );
      },
    );
  }
}
