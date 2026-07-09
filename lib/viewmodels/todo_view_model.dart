import 'package:flutter/material.dart';
import 'package:todo/models/todo_item.dart';
import 'package:todo/models/todo_model.dart';

class ViewModel extends ChangeNotifier{
  bool isLoading;
  List<TodoItem> _todos;
  String selectedFilter;

  ViewModel({
    this.isLoading = false,
    required this._todos,
    this.selectedFilter = "",
  });

  Future <void> loadTodos() async {
    isLoading = true;
    notifyListeners();

    _todos = await fetchTodos();

    isLoading = false;
    notifyListeners();
  }

  List<TodoItem> get filteredTodos{
    if(selectedFilter == 'All') return _todos;
    bool isDoneFilter = selectedFilter == 'Completed' ? true : selectedFilter == 'In Progress' ? false : false;
    return _todos.where((a) => a.isDone == isDoneFilter).toList();
  }

  void addTodo(String title, String priority){
    _todos.add(TodoItem(id: '${todoList.length + 1}', title: title, priority: priority));
  }

  void toggleTodo(String id){
    final index = _todos.indexWhere((todo) => todo.id == id);
    _todos[index].isDone = !_todos[index].isDone;
    notifyListeners();
  }

  void deleteTodo(String id){
    final index = _todos.indexWhere((todo) => todo.id == id);
    _todos.remove(_todos[index]);
    notifyListeners();
  }

  void selectFilter(String filter){
    selectedFilter = filter;
    notifyListeners();
  }

   int get inCompletedLength {
    int count = 0;
    selectFilter('Completed');
    count = filteredTodos.length;
    selectFilter('All');
    return count;
  }

    int get inProgressLength {
    int count = 0;
    selectFilter('In Progress');
    count = filteredTodos.length;
    selectFilter('All');
    return count;
  }
}