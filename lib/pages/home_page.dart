import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:to_do_project/data/database.dart';
import 'package:to_do_project/util/todo_tile.dart';
import 'package:to_do_project/util/create_new_task_box_dialog.dart';
import 'package:hive/hive.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  toDoDatabase db = toDoDatabase();

  @override
  void initState() {
    if (_myBox.get("TODOLIST") == null) {
      //iniilize the first data
    } else {
      db.loadData();
    }
    super.initState();
  }

  final _myBox = Hive.box("myBox");

  void checkBoxChanged(bool? value, int index) {
    setState(() {
      db.toDoList[index][1] = !db.toDoList[index][1];
    });
    db.updateData();
  }

  TextEditingController controller = TextEditingController();
  void onSave() {
    setState(() {
      db.toDoList.add([controller.text, false]);
      controller.clear();
    });

    db.updateData();
    Navigator.of(context).pop();
  }

  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return CreateNewTaskBox(
          ctrTaskName: controller,
          onSave: onSave,
          onCancle: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  void onDelete(int index) {
    setState(() {
      db.toDoList.removeAt(index); // This removes the item from the list
    });

    db.updateData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(
        title: Center(child: Text("TO DO")),
        backgroundColor: Colors.yellow,
        elevation: 0,
      ),
      body: db.toDoList.isNotEmpty
          ? ListView.builder(
              itemCount: db.toDoList.length,
              itemBuilder: (context, index) {
                return TodoTile(
                  taskName: db.toDoList[index][0],
                  taskCompleted: db.toDoList[index][1],
                  onChanged: (value) => checkBoxChanged(value, index),
                  onPressed: (context) => onDelete(index),
                );
              },
            )
          : Center(
              child: Text(
                "There is not data to show, click the button (+) to add a task ",
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        backgroundColor: Colors.yellow,
        child: Icon(Icons.add),
      ),
    );
  }
}
