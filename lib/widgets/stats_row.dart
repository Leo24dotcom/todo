import 'package:flutter/material.dart';
import 'package:todo/viewmodels/todo_view_model.dart';

class statsCard extends StatelessWidget{
  final ViewModel viewModel;

  const statsCard({super.key, required this.viewModel});





  @override
  Widget build(BuildContext context){
    return Row(children: [
      Expanded(child: StatBox(title: 'Total',value: viewModel.filteredTodos.length),),
      SizedBox(width: 12),
      Expanded(child: StatBox(title: 'In Progress',value: viewModel.inProgressLength),),
      SizedBox(width: 12),
      Expanded(child: StatBox(title: 'Completed',value: viewModel.inCompletedLength),)
    ],);
  }
}
class StatBox extends StatelessWidget{
    final String title;
    final int value;
    const StatBox({super.key, required this.title, required this.value});

    @override
    Widget build(BuildContext context){
      return 
      Container(
      padding: EdgeInsets.only(left: 10, top: 10, bottom:  10),
      decoration: BoxDecoration(
        color: Color(0xFF1C1C1C),
        borderRadius: BorderRadius.circular(20),
      ),
      child: 
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Text(value.toString(),
        style: TextStyle(
          color: switch(this.title){
            "Total" => Colors.white,
            "In Progress" => Color(0xFFC8FF00),
            'Completed' => Color(0xFF4CAF50),
            _ => Colors.white,
          },
          fontSize: 24,
          fontWeight: FontWeight.bold,
        )),
        Text(title,
        style: TextStyle(
          color: Colors.grey
        ))
      ],),
      );
    }
    
  }