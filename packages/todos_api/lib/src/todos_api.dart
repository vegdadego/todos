import 'package:todos_api/todos_api.dart';

/// {@template todos_api}
/// The interface for an API that provides access to a list of todos.
/// {@endtemplate}
abstract class TodosApi {
  /// {@macro todos_api}
  const TodosApi();

  /// Provides a [Stream] of all todos.
  Stream<List<Todo>> getTodos();

  /// Saves a [todo].
  ///
  /// If a [todo] with the same id already exists, it will be replaced.
  Future<void> saveTodo(Todo todo);

  /// Deletes the todo with the given id.
  ///
  /// If no todo with the given id exists, a [TodoNotFoundException] occurs.
  Future<void> deleteTodo(String id);

  /// Deletes all completed todos.
  ///
  /// Returns the number of completed todos that were removed.
  Future<int> clearCompleted();

  /// Sets the `isCompleted` status of all todos to the given value.
  ///
  /// Returns the number of todos that were updated.
  Future<int> completeAll({required bool isCompleted});

  /// Closes the `TodosApi`.
  ///
  /// This method should be called when the `TodosApi` is no longer needed
  /// (e.g. when the application is closed) to free up any resources.
  void close() {}
}

/// Error thrown when a [Todo] with a given id is not found.
class TodoNotFoundException implements Exception {}
