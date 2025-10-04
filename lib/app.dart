import 'package:flutter/material.dart';
import 'package:todo_app_with_hive/pages/Home_page.dart';

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      theme: ThemeData(primarySwatch: Colors.yellow),

    );
  }
}
