

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/presentation/screens/home_screen.dart';

void main(){
  runApp(NotesApp());
}

class NotesApp extends StatelessWidget{
  NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notes App',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey
      ),
      home: HomeScreen(),
    );
  }


}