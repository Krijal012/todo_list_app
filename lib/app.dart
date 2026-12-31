import 'package:material_ui/material_ui.dart';
import 'package:tot_list_app/page/todo_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TodoPage(),
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: .fromSeed(seedColor: const Color(0xFF163D2B)),
      ),
    );
  }
}
