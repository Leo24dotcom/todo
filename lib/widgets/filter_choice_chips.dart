import 'package:flutter/material.dart';
import 'package:todo/viewmodels/todo_view_model.dart';

Set<String> categories = {'All', 'In Progress', 'Completed'};

class FilterChoiceChips extends StatelessWidget{
  final ViewModel viewModel;
  const FilterChoiceChips({super.key, required this.viewModel});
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
          return Padding(
            padding: const EdgeInsets.only(right: 14),
            child: ChoiceChip(
              label: Text(category[index]),
              selected: categoryy == viewModel.selectedFilter,
              onSelected: (bool selected) {
                viewModel.selectFilter(category[index]);
              },
              backgroundColor: Color(0xFF1C1C1C),
              selectedColor: Color(0xFFC8FF00),
            ),
          );
        },  
      ),
    );
  }
}