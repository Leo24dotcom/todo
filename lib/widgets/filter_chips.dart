import 'package:flutter/material.dart';
import 'package:todo/viewmodels/todo_view_model.dart';

Set<String> categories = {'All', 'In Progress', 'Completed'};

class FilterChipList extends StatelessWidget{
  final ViewModel viewModel;
  const FilterChipList({super.key, required this.viewModel});
  List<String> get category => categories.toList();
  @override
  Widget build(BuildContext context){
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: category.length,
        itemBuilder: (context, index){
          final categoryy = category[index];
          final isSelected = categoryy == viewModel.selectedFilter;
          return Padding(
            padding: const EdgeInsets.only(right: 14),
            child: ElevatedButton(
              onPressed:(){
                viewModel.selectFilter(category[index]);
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                backgroundColor: isSelected ? Color(0xFFC8FF00): Color(0xFF1C1C1C),
                side: !isSelected ? BorderSide(color: Colors.grey, width: 1) : null,
              ),
              child: Text(category[index],
              style: TextStyle(
                color: isSelected ? Colors.black : Colors.grey,
                fontWeight: isSelected? FontWeight.bold : FontWeight.normal
              ))
            ),
          );             
        },
      ),
    );
  }
}

