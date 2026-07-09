import 'package:flutter/material.dart';
import 'package:todo/models/todo_item.dart';
import 'package:todo/models/todo_model.dart';
import 'package:todo/viewmodels/todo_view_model.dart';

Set<String> categories = {'All', 'In Progress', 'Completed'};

class filterChipList extends StatelessWidget{
  final ViewModel viewModel;
  const filterChipList({super.key, required this.viewModel});
  List<String> get category => categories.toList();
  @override
  Widget build(BuildContext context){
    return SizedBox(
      height: 50,
      child: ListView.builder(
        itemCount: category.length,
        itemBuilder: (context, index){
          return Padding(
            padding: const EdgeInsets.only(right: 14),
            child: ElevatedButton(
              onPressed:(){
                debugPrint('hi');
              },
              
              child: Text(category[index])
              ),
            );
        },)
    );
  }
}

