import 'package:hive/hive.dart';

class toDoDatabase {
  //refrence the box
  final _myBox = Hive.box("myBox");

  List toDoList = [];

  void loadData() {
    toDoList = _myBox.get("TODOLIST");
  }

  void updateData() {
    _myBox.put("TODOLIST", toDoList);
  }
}
