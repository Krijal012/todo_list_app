import 'package:equatable/equatable.dart';

import '../model/todo_model.dart';

// Todo filter options
enum TodoFilter { all, pending, completed }

// Todo State
class TodoState extends Equatable {
  final List<Todo> todos;
  final TodoFilter currentFilter;
  final Todo? lastDeletedTodo;
  final int? lastDeletedPosition;

  const TodoState({
    this.todos = const [],
    this.currentFilter = TodoFilter.all,
    this.lastDeletedTodo,
    this.lastDeletedPosition,
  });

  // Create a new state with updated values
  TodoState copyWith({
    List<Todo>? todos,
    TodoFilter? currentFilter,
    Todo? lastDeletedTodo,
    int? lastDeletedPosition,
    bool clearDeletedTodo = false,
  }) {
    return TodoState(
      todos: todos ?? this.todos,
      currentFilter: currentFilter ?? this.currentFilter,
      lastDeletedTodo: clearDeletedTodo
          ? null
          : lastDeletedTodo ?? this.lastDeletedTodo,
      lastDeletedPosition: clearDeletedTodo
          ? null
          : lastDeletedPosition ?? this.lastDeletedPosition,
    );
  }

  @override
  List<Object?> get props => [
    todos,
    currentFilter,
    lastDeletedTodo,
    lastDeletedPosition,
  ];
}
