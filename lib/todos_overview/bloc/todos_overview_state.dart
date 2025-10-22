part of 'todos_overview_bloc.dart';

enum TodosOverviewStatus {
  initial,
  loading,
  success,
  failure,
}

enum TodosOverviewFilter {
  all,
  activeOnly,
  completedOnly,
}

extension TodosOverviewFilterX on TodosOverviewFilter {
  bool apply(Todo todo) {
    switch (this) {
      case TodosOverviewFilter.all:
        return true;
      case TodosOverviewFilter.activeOnly:
        return !todo.isCompleted;
      case TodosOverviewFilter.completedOnly:
        return todo.isCompleted;
    }
  }

  Iterable<Todo> applyAll(Iterable<Todo> todos) {
    return todos.where(apply);
  }
}

/// {@template todos_overview_state}
/// TodosOverviewState class
/// {@endtemplate}
class TodosOverviewState extends Equatable {
  /// {@macro todos_overview_state}
  const TodosOverviewState({
    this.status = TodosOverviewStatus.initial,
    this.todos = const [],
    this.filter = TodosOverviewFilter.all,
    this.lastDeletedTodo,
  });

  final TodosOverviewStatus status;
  final List<Todo> todos;
  final TodosOverviewFilter filter;
  final Todo? lastDeletedTodo;

  Iterable<Todo> get filteredTodos => filter.applyAll(todos);

  TodosOverviewState copyWith({
    TodosOverviewStatus? status,
    List<Todo>? todos,
    TodosOverviewFilter? filter,
    Todo? lastDeletedTodo,
  }) {
    return TodosOverviewState(
      status: status ?? this.status,
      todos: todos ?? this.todos,
      filter: filter ?? this.filter,
      lastDeletedTodo: lastDeletedTodo,
    );
  }

  @override
  List<Object?> get props => [status, todos, filter, lastDeletedTodo];
}
