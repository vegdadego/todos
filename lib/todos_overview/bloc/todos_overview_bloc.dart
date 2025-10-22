import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:todos_repository/todos_repository.dart';

part 'todos_overview_event.dart';
part 'todos_overview_state.dart';

class TodosOverviewBloc extends Bloc<TodosOverviewEvent, TodosOverviewState> {
  TodosOverviewBloc({required TodosRepository todosRepository})
    : _todosRepository = todosRepository,
      super(const TodosOverviewState()) {
    on<TodosOverviewSubscriptionRequested>(
      _onTodosOverviewSubscriptionRequested,
    );
    on<TodosOverviewTodoCompletionToggled>(
      _onTodosOverviewTodoCompletionToggled,
    );
    on<TodosOverviewTodoDeleted>(_onTodosOverviewTodoDeleted);
    on<TodosOverviewUndoDeletionRequested>(
      _onTodosOverviewUndoDeletionRequested,
    );
    on<TodosOverviewFilterChanged>(_onTodosOverviewFilterChanged);
    on<TodosOverviewToggleAllRequested>(_onTodosOverviewToggleAllRequested);
    on<TodosOverviewClearCompletedRequested>(
      _onTodosOverviewClearCompletedRequested,
    );
  }

  final TodosRepository _todosRepository;

  Future<void> _onTodosOverviewSubscriptionRequested(
    TodosOverviewSubscriptionRequested event,
    Emitter<TodosOverviewState> emit,
  ) async {
    emit(state.copyWith(status: TodosOverviewStatus.loading));

    await emit.forEach<List<Todo>>(
      _todosRepository.getTodos(),
      onData: (todos) => state.copyWith(
        status: TodosOverviewStatus.success,
        todos: todos,
      ),
      onError: (error, stackTrace) => state.copyWith(
        status: TodosOverviewStatus.failure,
      ),
    );
  }

  Future<void> _onTodosOverviewTodoCompletionToggled(
    TodosOverviewTodoCompletionToggled event,
    Emitter<TodosOverviewState> emit,
  ) async {
    final newTodo = event.todo.copyWith(isCompleted: event.isCompleted);
    await _todosRepository.saveTodo(newTodo);
  }

  Future<void> _onTodosOverviewTodoDeleted(
    TodosOverviewTodoDeleted event,
    Emitter<TodosOverviewState> emit,
  ) async {
    emit(state.copyWith(lastDeletedTodo: event.todo));
    await _todosRepository.deleteTodo(event.todo.id);
  }

  Future<void> _onTodosOverviewUndoDeletionRequested(
    TodosOverviewUndoDeletionRequested event,
    Emitter<TodosOverviewState> emit,
  ) async {
    assert(
      state.lastDeletedTodo != null,
      'Last deleted todo can not be null.',
    );
    final todo = state.lastDeletedTodo!;
    emit(state.copyWith(lastDeletedTodo: null));
    await _todosRepository.saveTodo(todo);
  }

  void _onTodosOverviewFilterChanged(
    TodosOverviewFilterChanged event,
    Emitter<TodosOverviewState> emit,
  ) {
    emit(state.copyWith(filter: event.filter));
  }

  Future<void> _onTodosOverviewToggleAllRequested(
    TodosOverviewToggleAllRequested event,
    Emitter<TodosOverviewState> emit,
  ) async {
    final areAllCompleted = state.todos.every((todo) => todo.isCompleted);
    await _todosRepository.completeAll(isCompleted: !areAllCompleted);
  }

  Future<void> _onTodosOverviewClearCompletedRequested(
    TodosOverviewClearCompletedRequested event,
    Emitter<TodosOverviewState> emit,
  ) async {
    await _todosRepository.clearCompleted();
  }
}
