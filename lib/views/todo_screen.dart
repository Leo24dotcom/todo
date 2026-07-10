import 'package:flutter/material.dart';
import 'package:todo/viewmodels/todo_view_model.dart';
import 'package:todo/widgets/todo_card.dart';
import 'package:todo/widgets/stats_row.dart';
import 'package:todo/widgets/filter_chips.dart';
import 'package:todo/widgets/add_todo_sheet.dart';
import 'package:todo/widgets/filter_choice_chips.dart';

class TodoScreen extends StatefulWidget{
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen>{
  final ViewModel viewModel = ViewModel(todos: [], selectedFilter: 'All');

  @override
  void initState() {
    super.initState();
    viewModel.loadTodos();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('Todo list',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          AddTaskPage(viewModel: viewModel,),
        ]
      ),
      body: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) => _buildPage(context),
      )
    );
  }
  Widget _buildPage(BuildContext context){
    if(viewModel.isLoading){
      return const Center(child: CircularProgressIndicator());
    }
    return Column(
      children: [
        statsCard(viewModel: viewModel),
        SizedBox(height: 10,),
        FilterChipList(viewModel: viewModel),
        SizedBox(height: 10),
        FilterChoiceChips(viewModel: viewModel),
        SizedBox(height: 10),
        Expanded(
          child: ListView.builder(
            itemCount: viewModel.filteredTodos.length,
            itemBuilder: (context, index){
              return todoCard(todo: viewModel.filteredTodos[index], viewModel: viewModel,);
            }
          ))
      ]
    );
  }
}