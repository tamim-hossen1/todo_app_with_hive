import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  MyButton({super.key, required this.text,required this.onpressed});
  final String text;
  VoidCallback onpressed;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(onPressed: onpressed,
    child: Text(text),
      color: Colors.yellow
    );
  }
}
