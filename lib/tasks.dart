import 'package:flutter/material.dart';
import 'package:to_do_app/util/taskcard.dart';

class Tasks extends StatefulWidget {
  const Tasks({super.key});

  @override
  State<Tasks> createState() => _TasksState();
}

class _TasksState extends State<Tasks> {
  final _controller = TextEditingController();
  List todotasks = ["flutter", "Js", "C++"];

  void deletetask(int index) {
    setState(() {
      todotasks.removeAt(index);
    });
  }

  void addtask(String task) {
    setState(() {
      todotasks.add(task);
    });
  }
  void trans(int index){
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tasks")),
      body: ListView.builder(
        itemCount: todotasks.length,
        itemBuilder: (cntext, index) {
          return Taskcard(
            label: todotasks[index],
            deletetask: () => deletetask(index),
          );
        },
      ),
      floatingActionButton: Row(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 40),
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "add new task",
                ),
              ),
            ),
          ),
          FloatingActionButton(
            onPressed: () {
              addtask(_controller.text);
              _controller.clear();
            },
            backgroundColor: Colors.greenAccent,
            shape: CircleBorder(),
            child: Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
