import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todos/edit_todo/edit_todo.dart';

import 'package:todos_repository/todos_repository.dart';

class EditTodoPage extends StatelessWidget {
  const EditTodoPage({super.key, this.initialTodo});

  static Route<void> route({Todo? initialTodo}) {
    return MaterialPageRoute(
      fullscreenDialog: true,
      builder: (context) => EditTodoPage(initialTodo: initialTodo),
    );
  }

  final Todo? initialTodo;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EditTodoBloc(
        todosRepository: context.read<TodosRepository>(),
        initialTodo: initialTodo,
      ),
      child: BlocListener<EditTodoBloc, EditTodoState>(
        listenWhen: (previous, current) =>
            previous.status != current.status &&
            current.status == EditTodoStatus.success,
        listener: (context, state) => Navigator.of(context).pop(),
        child: const EditTodoView(),
      ),
    );
  }
}
