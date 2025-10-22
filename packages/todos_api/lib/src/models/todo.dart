import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:uuid/uuid.dart';

part 'todo.g.dart';

/// {@template todo}
/// A single todo item.
///
/// Contains a [title], [description], [id], and [isCompleted] status.
///
/// [Todo]s are immutable and can be copied using [copyWith], in addition to
/// being serialized and deserialized using [toJson] and [fromJson]
/// respectively.
/// {@endtemplate}
@JsonSerializable()
class Todo extends Equatable {
  /// {@macro todo}
  Todo({
    required this.title,
    String? id,
    this.description = '',
    this.isCompleted = false,
  }) : assert(
         id == null || id.isNotEmpty,
         'id can either be null or empty',
       ),
       id = id ?? const Uuid().v4();

  /// Deserializes a [Todo] from a [json] map.
  factory Todo.fromJson(Map<String, dynamic> json) => _$TodoFromJson(json);

  /// Converts a [Todo] into a [Map<String, dynamic>].
  Map<String, dynamic> toJson() => _$TodoToJson(this);

  /// The unique identifier of the todo.
  ///
  /// Cannot be null or empty.
  final String id;

  /// The title of the todo.
  ///
  /// Cannot be empty.
  final String title;

  /// The description of the todo.
  ///
  /// Defaults to an empty string.
  final String description;

  /// Whether the todo is completed.
  ///
  /// Defaults to `false`.
  final bool isCompleted;

  /// Returns a copy of this [Todo] with the given changes.
  Todo copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
  }) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  List<Object> get props => [id, title, description, isCompleted];
}
