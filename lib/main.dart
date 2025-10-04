import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_app_with_hive/app.dart';

void main() async{

  //initilize hive
  await Hive.initFlutter();

  //open box
  await Hive.openBox('mybox');

  runApp(TodoApp());
}


