import 'package:flutter/material.dart';
import 'package:todo/viewmodels/todo_view_model.dart';

class AddTaskPage extends StatefulWidget{
  final ViewModel viewModel;
  const AddTaskPage({super.key, required this.viewModel});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage>{
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose(){
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){
    return IconButton(
            icon: Icon(Icons.add),
            style: IconButton.styleFrom(
              backgroundColor: Color(0xFFC8FF00),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)
              ),
            ),
            onPressed: (){
              debugPrint('add later');
              openModalBottomSheet(context);
            }
          );
        }

  void openModalBottomSheet(BuildContext context) { 
    List<String> priorities = ['High', 'Medium', 'Low'];
    String selected = "Medium";
    showModalBottomSheet(
      context: context, 
      isScrollControlled: true,
      backgroundColor: Color(0xFF1C1C1C),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context){
        return StatefulBuilder(
          builder: (context, setModalState){
            return AspectRatio(
              aspectRatio: 2/3,
              child: Container(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 5,
                        decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text('Add new task',
                      style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      style: const TextStyle(
                        color: Colors.white,
                        ),
                      controller: _controller,
                      decoration: const InputDecoration(
                        labelText: "Task Title",
                        labelStyle: TextStyle(color: Colors.white),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color:  Colors.white)
                          ),
                        filled: true,
                        fillColor: Colors.grey,
                        )
                      ),
                      const SizedBox(height: 20),
                      Text('Priority',style: TextStyle(color: Colors.grey)),
                      SizedBox(height: 10),
                      SizedBox(
                        height: 50,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: priorities.length,
                          itemBuilder: (context, index){
                            final isSelected = selected == priorities[index];
                            return Padding(
                              padding: const EdgeInsets.only(right: 14),
                              child: ElevatedButton(
                                onPressed:(){
                                  setModalState(() {
                                  selected = priorities[index];
                                  },
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                                side: BorderSide(
                                  color: isSelected ? switch(priorities[index]){
                                    "High" => Colors.red,
                                    "Medium" => Colors.orange,
                                    "Low" => Colors.green,
                                    _ => Colors.grey,
                                    } : Colors.grey,
                                  ),
                                backgroundColor: isSelected ? switch(priorities[index]){
                                  "High" => const Color.fromARGB(255, 126, 31, 24),
                                  "Medium" => const Color.fromARGB(255, 132, 82, 7),
                                  "Low" => const Color.fromARGB(255, 7, 72, 9),
                                  _ => Colors.grey,
                                  } : Color(0xFF1C1C1C),
                                ),
                            child: Text(priorities[index],
                            style: TextStyle(
                              color: isSelected ? switch(priorities[index]){
                                "High" => Colors.red,
                                "Medium" => Colors.orange,
                                "Low" => Colors.green,
                                _ => Colors.grey,
                                } : Colors.grey,
                              ),
                            ),
                          ),
                        ); 
                      },
                    ),
                  ),
                      SizedBox(height: 40),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 70),
                          shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          ),
                        backgroundColor: Color(0xFFC8FF00)
                        ),
                        onPressed: () {
                          widget.viewModel.addTodo(_controller.text, selected);
                          Navigator.pop(context);
                          },
                        child: const Text('Add Task',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Center(
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF1C1C1C),
                          ),
                          child: const Text('Cancel',
                          style: TextStyle(
                            color: Colors.grey
                            ),
                          ),
                        ),          
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }
      );
    }
  }

  