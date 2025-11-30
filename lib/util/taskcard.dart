import 'package:flutter/material.dart';

class Taskcard extends StatefulWidget {
  final String label;
  final VoidCallback deletetask;
  const Taskcard({super.key, required this.label, required this.deletetask});

  @override
  State<Taskcard> createState() => _CardState();
}

class _CardState extends State<Taskcard> {
  bool taskdone = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(),
        borderRadius: BorderRadius.circular(15),
      ),
      padding: EdgeInsets.symmetric(horizontal: 10),
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      height: 70,
      child: Row(
        children: [
          Transform.scale(
            scale: 1.4,
            child: Checkbox(
              activeColor: Colors.grey,
              shape: CircleBorder(),
              side: BorderSide(),
              value: taskdone,
              onChanged: (value) {
                setState(() {
                  taskdone = !taskdone;
                  //transfare();
                });
              },
            ),
          ),
          Text(
            widget.label,
            style: TextStyle(
              decoration: taskdone ? TextDecoration.lineThrough : null,
            ),
          ),
          Spacer(),
          IconButton(
            onPressed: widget.deletetask,
            icon: Icon(Icons.delete),
            color: Colors.red,
          ),
        ],
      ),
    );
  }
}
