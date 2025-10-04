import 'package:hive_flutter/hive_flutter.dart';

class DataBase {
  List todoList = [];

  final _mybox = Hive.box('mybox');

  //run rhis method when user first time open the app

  void createInitialData() {
    List todoList = [
      ['Do Exercise', false],
    ];
  }

  //load the data from the datavase
  void load() {
    todoList = _mybox.get('TODOLIST');
  }

  //update the data
  void update() {
    _mybox.put('TODOLIST', todoList);
  }
}
