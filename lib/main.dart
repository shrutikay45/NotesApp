import 'package:flutter/material.dart';
import 'package:practice1/notes_app/note_app.dart';
import 'package:practice1/todoApp/login.dart';
import 'package:practice1/todoApp/name_saver.dart';
import 'package:practice1/todoApp/todo_screen.dart';

import 'CalculatorApp.dart';
import 'CounterScreen.dart';


void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
      // home:CounterScreen()
      // home: NameSaver(),
      // home: Login(),
      home: NoteApp(),
    );
  }
}
