import 'todo_item.dart';

List <TodoItem> todoList = [
  TodoItem(id: '1', title: 'Design the login screen UI for mobile', priority: 'High',),
  TodoItem(id: '2', title: 'Implement MVVM architecture for news feed', priority: 'High', isDone: true),
  TodoItem(id: '3', title: 'Write unit tests for ViewModel layer', priority: 'Medium',),
  TodoItem(id: '4', title: 'Update README with setup instructions', priority: 'Low', isDone: true),
  TodoItem(id: '5', title: 'Fix image caching issue on scroll', priority: 'Medium', isDone: true),
  TodoItem(id: '6', title: 'Add dark mode support to the settings screen', priority: 'Low',),
  TodoItem(id: '7', title: 'Refactor API service to use repository pattern', priority: 'High',),
  TodoItem(id: '8', title: 'Review and merge pull requests from team members', priority: 'Medium',),
];

Future <List<TodoItem>> fetchTodos() async{
  await Future.delayed(const Duration(seconds: 1));

  return todoList;
}