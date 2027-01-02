import 'package:equatable/equatable.dart';

import '../model/todo_model.dart';
import 'todo_state.dart';

// Base Todo Event
abstract class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object?> get props => [];
}

// Add Todo
class TodoAdded extends TodoEvent {
  final String title;
  final String description;

  const TodoAdded({required this.title, this.description = ''});

  @override
  List<Object?> get props => [title, description];
}

// Update Todo
class TodoUpdated extends TodoEvent {
  final Todo todo;

  const TodoUpdated(this.todo);

  @override
  List<Object?> get props => [todo];
}

// Toggle Todo
class TodoToggled extends TodoEvent {
  final String id;

  const TodoToggled(this.id);

  @override
  List<Object?> get props => [id];
}

// Delete Todo
class TodoDeleted extends TodoEvent {
  final String id;

  const TodoDeleted(this.id);

  @override
  List<Object?> get props => [id];
}

// Undo Todo Deletion
class TodoDeletionUndone extends TodoEvent {
  const TodoDeletionUndone();
}

// Change Todo Filter
class TodoFilterChanged extends TodoEvent {
  final TodoFilter filter;

  const TodoFilterChanged(this.filter);

  @override
  List<Object?> get props => [filter];
}
