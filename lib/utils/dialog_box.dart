import 'package:flutter/material.dart';
import 'package:todo_app_with_hive/utils/my_button.dart';

class DialogBox extends StatelessWidget {
  DialogBox({
    super.key,
    required this.controller,
    required this.onSave,
    required this.onCancel,
  });

  final TextEditingController controller;
  VoidCallback onSave;
  VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellow[200],
      title: Text('Make your To Do'),
      content: Container(
        child: TextField(
          controller: controller,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.black, width: 1.0),
            ),
            hintText: 'Write your Target...',
          ),
        ),
        // decoration: BoxDecoration(
        //   color: Colors.yellow,
        // ),
      ),
      actions: [
        MyButton(text: 'Save', onpressed: onSave),
        MyButton(text: 'Cancel', onpressed: onCancel),
      ],
    );
  }
}
