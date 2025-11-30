import 'package:flutter/material.dart';
import 'package:to_do_app/done.dart';
import 'package:to_do_app/tasks.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int currntstat = 0;
  List<Widget> pages = [Tasks(), donePage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currntstat],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currntstat,
        onTap: (value) {
          setState(() {
            currntstat = value;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "tasks"),
          BottomNavigationBarItem(
            icon: Icon(Icons.checklist_rounded),
            label: "Done",
          ),
        ],
      ),
    );
  }
}
