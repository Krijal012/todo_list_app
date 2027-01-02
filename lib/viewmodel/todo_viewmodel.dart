import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/todo_model.dart';
import 'todo_event.dart';
import 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc() : super(const TodoState()) {
    // Add Todo
    on<TodoAdded>((event, emit) {
      final todo = Todo(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: event.title,
        description: event.description,
      );

      emit(
        state.copyWith(todos: [...state.todos, todo], clearDeletedTodo: true),
      );
    });

    // Update Todo
    on<TodoUpdated>((event, emit) {
      final updatedTodos = state.todos.map((todo) {
        return todo.id == event.todo.id ? event.todo : todo;
      }).toList();

      emit(state.copyWith(todos: updatedTodos));
    });

    // Toggle Todo
    on<TodoToggled>((event, emit) {
      final updatedTodos = state.todos.map((todo) {
        if (todo.id == event.id) {
          return todo.copyWith(isCompleted: !todo.isCompleted);
        }
        return todo;
      }).toList();

      emit(state.copyWith(todos: updatedTodos));
    });

    // Delete Todo
    on<TodoDeleted>((event, emit) {
      final index = state.todos.indexWhere((todo) => todo.id == event.id);

      if (index == -1) return;

      final deletedTodo = state.todos[index];

      final updatedTodos = List<Todo>.from(state.todos)..removeAt(index);

      emit(
        state.copyWith(
          todos: updatedTodos,
          lastDeletedTodo: deletedTodo,
          lastDeletedPosition: index,
        ),
      );
    });

    // Undo Todo Deletion
    on<TodoDeletionUndone>((event, emit) {
      final deletedTodo = state.lastDeletedTodo;
      final position = state.lastDeletedPosition;

      if (deletedTodo == null || position == null) return;

      final updatedTodos = List<Todo>.from(state.todos);

      updatedTodos.insert(position.clamp(0, updatedTodos.length), deletedTodo);

      emit(state.copyWith(todos: updatedTodos, clearDeletedTodo: true));
    });

    // Change Todo Filter
    on<TodoFilterChanged>((event, emit) {
      emit(state.copyWith(currentFilter: event.filter));
    });
  }
}
