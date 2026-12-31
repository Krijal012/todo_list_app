import 'package:material_ui/material_ui.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F5),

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
                '3 Pending',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),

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

            const Text(
              'Keep track of your daily activities.',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),

            const SizedBox(height: 20),

            // Filter buttons
            Row(
              children: [
                _filterButton('All', true),
                const SizedBox(width: 10),
                _filterButton('Pending', false),
                const SizedBox(width: 10),
                _filterButton('Completed', false),
              ],
            ),

            const SizedBox(height: 20),

            // Todo list
            Expanded(
              child: ListView(
                children: const [
                  TodoCard(
                    title: 'Complete Flutter assignment',
                    description: 'Build Todo List using flutter_bloc.',
                    isCompleted: false,
                  ),

                  TodoCard(
                    title: 'Study Dart programming',
                    description: 'Revise classes and constructors.',
                    isCompleted: true,
                  ),

                  TodoCard(
                    title: 'Prepare project documentation',
                    description: 'Complete the project report.',
                    isCompleted: false,
                  ),

                  TodoCard(
                    title: 'Review lecture notes',
                    description: 'Revise today’s class notes.',
                    isCompleted: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // Add button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: const Color(0xFF163D2B),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Todo'),
      ),
    );
  }

  Widget _filterButton(String title, bool isSelected) {
    return Expanded(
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
    );
  }
}

// Reusable Todo Card
class TodoCard extends StatelessWidget {
  final String title;
  final String description;
  final bool isCompleted;

  const TodoCard({
    super.key,
    required this.title,
    required this.description,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),

      child: Padding(
        padding: const EdgeInsets.all(12),

        child: Row(
          children: [
            Checkbox(
              value: isCompleted,
              activeColor: const Color(0xFF163D2B),
              onChanged: (value) {},
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      decoration: isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      color: isCompleted ? Colors.grey : Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    description,
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
            ),

            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.edit_outlined,
                color: Color(0xFF163D2B),
                size: 20,
              ),
            ),

            IconButton(
              onPressed: () {},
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
  }
}
