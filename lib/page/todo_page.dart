import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../model/todo_model.dart';
import '../viewmodel/todo_event.dart';
import '../viewmodel/todo_state.dart';
import '../viewmodel/todo_viewmodel.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  // Open Add or Edit Dialog
  void _showTodoDialog(BuildContext context, {Todo? todo}) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return TodoFormDialog(todo: todo);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TodoBloc, TodoState>(
      // Listen for deleted todos
      listenWhen: (previous, current) {
        return current.lastDeletedTodo != null &&
            current.lastDeletedTodo != previous.lastDeletedTodo;
      },

      // Show Undo SnackBar
      listener: (context, state) {
        final deletedTodo = state.lastDeletedTodo;

        if (deletedTodo != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text('${deletedTodo.title} deleted'),
                duration: const Duration(seconds: 4),
                action: SnackBarAction(
                  label: 'UNDO',
                  onPressed: () {
                    context.read<TodoBloc>().add(const TodoDeletionUndone());
                  },
                ),
              ),
            );
        }
      },

      // Build UI
      builder: (context, state) {
        // Pending count
        final pendingCount = state.todos
            .where((todo) => !todo.isCompleted)
            .length;

        // Filter todos
        final filteredTodos = state.todos.where((todo) {
          if (state.currentFilter == TodoFilter.pending) {
            return !todo.isCompleted;
          }

          if (state.currentFilter == TodoFilter.completed) {
            return todo.isCompleted;
          }

          return true;
        }).toList();

        return Scaffold(
          backgroundColor: const Color(0xFFF5F7F5),

          // AppBar
          appBar: AppBar(
            backgroundColor: const Color(0xFF163D2B),
            foregroundColor: Colors.white,
            title: const Text(
              'My Todo List',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Center(
                  child: Text(
                    '$pendingCount Pending',
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ],
          ),

          // Body
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'My Tasks',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF163D2B),
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  'Keep track of your daily activities.',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),

                const SizedBox(height: 20),

                // Filter Buttons
                Row(
                  children: [
                    _filterButton(
                      context,
                      'All',
                      TodoFilter.all,
                      state.currentFilter,
                    ),

                    const SizedBox(width: 8),

                    _filterButton(
                      context,
                      'Pending',
                      TodoFilter.pending,
                      state.currentFilter,
                    ),

                    const SizedBox(width: 8),

                    _filterButton(
                      context,
                      'Completed',
                      TodoFilter.completed,
                      state.currentFilter,
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Todo List
                Expanded(
                  child: filteredTodos.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.task_alt,
                                size: 65,
                                color: Colors.grey,
                              ),

                              const SizedBox(height: 12),

                              Text(
                                state.todos.isEmpty
                                    ? 'No todos yet!'
                                    : 'No matching todos!',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey,
                                ),
                              ),

                              const SizedBox(height: 5),

                              const Text(
                                'Add a task to get started.',
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          itemCount: filteredTodos.length,
                          itemBuilder: (context, index) {
                            final todo = filteredTodos[index];

                            return Card(
                              color: Colors.white,
                              elevation: 1,
                              margin: const EdgeInsets.only(bottom: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),

                              child: ListTile(
                                // Checkbox
                                leading: Checkbox(
                                  value: todo.isCompleted,
                                  activeColor: const Color(0xFF163D2B),
                                  onChanged: (value) {
                                    context.read<TodoBloc>().add(
                                      TodoToggled(todo.id),
                                    );
                                  },
                                ),

                                // Todo title
                                title: Text(
                                  todo.title,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    decoration: todo.isCompleted
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                    color: todo.isCompleted
                                        ? Colors.grey
                                        : Colors.black87,
                                  ),
                                ),

                                // Todo description
                                subtitle: todo.description.isNotEmpty
                                    ? Text(todo.description)
                                    : null,

                                // Edit and Delete buttons
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        _showTodoDialog(context, todo: todo);
                                      },
                                      icon: const Icon(
                                        Icons.edit_outlined,
                                        color: Color(0xFF163D2B),
                                        size: 20,
                                      ),
                                    ),

                                    IconButton(
                                      onPressed: () {
                                        context.read<TodoBloc>().add(
                                          TodoDeleted(todo.id),
                                        );
                                      },
                                      icon: const Icon(
                                        Icons.delete_outline,
                                        color: Colors.redAccent,
                                        size: 20,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),

          // Add Todo Button
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {
              _showTodoDialog(context);
            },
            backgroundColor: const Color(0xFF163D2B),
            foregroundColor: Colors.white,
            icon: const Icon(Icons.add),
            label: const Text('Add Todo'),
          ),
        );
      },
    );
  }

  // Filter Button
  Widget _filterButton(
    BuildContext context,
    String title,
    TodoFilter filter,
    TodoFilter currentFilter,
  ) {
    final isSelected = currentFilter == filter;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          context.read<TodoBloc>().add(TodoFilterChanged(filter));
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF163D2B) : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFF163D2B)),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.white : const Color(0xFF163D2B),
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Add and Edit Dialog
class TodoFormDialog extends StatefulWidget {
  final Todo? todo;

  const TodoFormDialog({super.key, this.todo});

  @override
  State<TodoFormDialog> createState() => _TodoFormDialogState();
}

class _TodoFormDialogState extends State<TodoFormDialog> {
  final formKey = GlobalKey<FormState>();

  late TextEditingController titleController;
  late TextEditingController descriptionController;

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(text: widget.todo?.title ?? '');

    descriptionController = TextEditingController(
      text: widget.todo?.description ?? '',
    );
  }

  // Dispose controllers safely
  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.todo == null ? 'Add Todo' : 'Edit Todo'),

      content: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Title
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  hintText: 'Enter todo title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Title is required';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              // Description
              TextFormField(
                controller: descriptionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Description (Optional)',
                  hintText: 'Enter description',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
      ),

      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancel'),
        ),

        ElevatedButton(
          onPressed: () {
            if (formKey.currentState!.validate()) {
              if (widget.todo == null) {
                // Add Todo
                context.read<TodoBloc>().add(
                  TodoAdded(
                    title: titleController.text.trim(),
                    description: descriptionController.text.trim(),
                  ),
                );
              } else {
                // Update Todo
                context.read<TodoBloc>().add(
                  TodoUpdated(
                    widget.todo!.copyWith(
                      title: titleController.text.trim(),
                      description: descriptionController.text.trim(),
                    ),
                  ),
                );
              }

              Navigator.pop(context);
            }
          },
          child: Text(widget.todo == null ? 'Add' : 'Update'),
        ),
      ],
    );
  }
}
