import 'package:flutter/material.dart';
import 'package:todo/models/todo_item.dart';
import 'package:todo/viewmodels/todo_view_model.dart';

class todoCard extends StatelessWidget{
  final TodoItem todo;
  final ViewModel viewModel;
  const todoCard({super.key, required this.todo, required this.viewModel});

  @override
  Widget build(BuildContext context){
    return Card(
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: Colors.grey,
          width: 1),
          borderRadius: BorderRadius.circular(12) ),
      color: switch(todo.priority){
        "Low" => Color(0xFF0A1A0A),
        "Medium" => Color(0xFF4A2A00),
        "High" => Color(0xFF4A1515),
        _ => Colors.grey
      },
      child: Padding(
        padding: const EdgeInsets.only(left: 15, top: 10, bottom: 10),
      child: Row(
        children: [
          IconButton(
            onPressed: (){
              debugPrint('until i finish this, it is technically checked and unchecked at the same time :) Schrodingers checkboxbrowhatami typing anymore');
              viewModel.toggleTodo(todo.id);
            },
            icon: Icon(todo.isDone ? Icons.check : null),
            style: IconButton.styleFrom(
                backgroundColor: todo.isDone ? Color(0xFFC8FF00): Color(0xFF1C1C1C),
                side: !todo.isDone ? BorderSide(color: Colors.grey, width: 1) : null,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                )
            )
          ),
          SizedBox(width: 5),
          Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              Padding(
              padding: EdgeInsets.only(top: 8, bottom: 2),
              child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: switch(todo.priority){
                      'High' =>
                        Colors.red,
                      'Medium' =>
                        Colors.orange,
                      'Low' =>
                        Colors.green,
                      _ => Colors.grey
                      }
                    ),
                    child: Text(todo.priority,
                    style: TextStyle(
                      fontSize: 10,
                    )),
                  ),
              ),
                  IconButton(
                    icon: Icon(Icons.more_horiz),
                    onPressed: (){
                      debugPrint('more');
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: 
                          ElevatedButton(
                            onPressed: () {
                              viewModel.deleteTodo(todo.id);
                              }, 
                              child: Text('Delete todo'),
                              ),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                ],
              ),
              Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10),
              child: Text(todo.title,
              style: TextStyle(
                color: todo.isDone ? Colors.grey: Colors.white,
                decoration: todo.isDone ? TextDecoration.lineThrough : null,
                decorationColor: Colors.grey,
                decorationThickness: 2,
                fontWeight: FontWeight.bold,
              )),
              ),
              ),
            ],
          ),
          ),
        ],
      ),
      ),
    );
  }
}