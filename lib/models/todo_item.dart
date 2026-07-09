class TodoItem{
  final String id;
  final String title;
  final String priority; // 'High' | 'Medium' | 'Low'
  bool isDone;

  TodoItem({
    required this.id,
    required this.title,
    required this.priority,
    this.isDone = false,
  });
}