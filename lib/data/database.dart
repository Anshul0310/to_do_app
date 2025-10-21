import 'package:hive_flutter/adapters.dart';

class ToDoDataBase {
  List todoList = [];

  //reference the box
  final _myBox = Hive.box('mybox');

  //run this method if this is 1st time ever opening this app
  void createInitialData() {
    todoList = [
      ['Make Tutorial', false],
      ['Do Exercise', false],
    ];
  }

  //load the data from database
  void loadData() {
    todoList = _myBox.get("TODOLIST");
  }

  //update the data from database
  void updateDataBase() {
    _myBox.put("TODOLIST", todoList);
  }
}
