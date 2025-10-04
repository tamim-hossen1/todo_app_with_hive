import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_app_with_hive/data/database.dart';
import 'package:todo_app_with_hive/utils/dialog_box.dart';
import 'package:todo_app_with_hive/utils/todo_List_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _taskTEcontroller = TextEditingController();

  // //list
  // List todoList = [
  //   ['Make tutorial', false],
  //   ['Do Exercise', false],
  //   ['Hello Boss',false],
  // ];

  //instance of the Database
  DataBase db = DataBase();

  //checkbox
  void CheckBoxChanged(bool? value, int index) {
    setState(() {
      db.todoList[index][1] = !db.todoList[index][1];
    });
    db.update();
  }

  //create new task
  void createDialogBox(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _taskTEcontroller,
          onSave: saveNewTask,
          onCancel: Navigator.of(context).pop,
        );
      },
    );
  }

  //save new task
  void saveNewTask() {
    setState(() {
      db.todoList.add([_taskTEcontroller.text, false]);
      _taskTEcontroller.clear();
    });
    Navigator.of(context).pop();
    db.update();
  }

  void DeleteTask(int index) {
    setState(() {
      db.todoList.removeAt(index);
    });
    db.update();
  }

  //reference the hive box
  final _mybox = Hive.box('mybox');

  @override
  void initState() {
    //when first time is run
    if (_mybox.get('TODOLIST') == null) {
      db.createInitialData();
    } else {
      db.load();
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(
        backgroundColor: Colors.yellow,
        title: Text('To do'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: db.todoList.length,
        itemBuilder: (context, index) {
          return TodoListTile(
            taskName: db.todoList[index][0],
            taskCompleted: db.todoList[index][1],
            onChanged: (value) => CheckBoxChanged(value, index),
            DeleteFunction: (context) => DeleteTask(index),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => createDialogBox(context),
        child: Icon(Icons.add),
      ),
    );
  }
}
