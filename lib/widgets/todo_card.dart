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
      color: Colors.white,
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.square),
            onPressed: (){
              debugPrint('until i finish this, it is technically checked and unchecked at the same time :) Schrodingers checkboxbrowhatami typing anymore');
            },
          ),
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
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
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
                  ),
              ),
                  IconButton(
                    icon: Icon(Icons.more_horiz),
                    onPressed: (){
                      debugPrint('more');
                    },
                  ),
                ],
              ),
              Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10),
              child: Text(todo.title),
              ),
              ),
            ],
          ),
          ),
        ],
      ),
    );
  }
}