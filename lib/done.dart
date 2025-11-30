import 'package:flutter/material.dart';

class donePage extends StatefulWidget {
  const donePage({super.key});

  @override
  State<donePage> createState() => _donePageState();
}

class _donePageState extends State<donePage> {
  List donetasks = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Text('data'));
  }
}
