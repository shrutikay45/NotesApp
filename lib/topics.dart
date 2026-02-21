import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {

  String display = "0";   // what user sees
  String input = "";      // actual expression

  // when any button pressed
  void onButtonClick(String value) {

    setState(() {

      if (value == "C") {
        input = "";
        display = "0";
      }

      else if (value == "=") {
        calculateResult();
      }

      else {
        input += value;
        display = input;
      }

    });
  }


  void calculateResult() {
    try {
      final result = _evaluate(input);
      display = result.toString();
      input = display;
    } catch (e) {
      display = "Error";
    }
  }


  double _evaluate(String expression) {
    expression = expression.replaceAll('×', '*');
    expression = expression.replaceAll('÷', '/');

    return double.parse(
        (expression).replaceAllMapped(RegExp(r'(\d+)([+\-*/])(\d+)'),
                (m) {
              double a = double.parse(m.group(1)!);
              String op = m.group(2)!;
              double b = double.parse(m.group(3)!);

              switch (op){
                case '+': return (a + b).toString();
                case '-': return (a - b).toString();
                case '*': return (a * b).toString();
                case '/': return (a / b).toString();
                default: return "0";
              }
            })
    );
  }


  Widget buildButton(String text) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          onPressed: () => onButtonClick(text),
          child: Text(
            text,
            style: const TextStyle(fontSize: 22),
          ),
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title: const Text("Calculator")),

      body: Column(
        children: [

          // display area
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child: Text(
                display,
                style: const TextStyle(fontSize: 40),
              ),
            ),
          ),

          // buttons
          Column(
            children: [

              Row(children: [buildButton("7"), buildButton("8"), buildButton("9"), buildButton("÷")]),
              Row(children: [buildButton("4"), buildButton("5"), buildButton("6"), buildButton("×")]),
              Row(children: [buildButton("1"), buildButton("2"), buildButton("3"), buildButton("-")]),
              Row(children: [buildButton("C"), buildButton("0"), buildButton("="), buildButton("+")]),

            ],
          ),
        ],
      ),
    );
  }
}































// Step 3
//
// Navigation
//
// Navigator
//
// Routes
//
// Passing data
//
// Step 4 (MOST IMPORTANT 🔥)
//
// State management
//
// setState
//
// Provider
//
// Riverpod/Bloc
//
// Step 5
//
// Backend
//
// API calling
//
// Firebase
//
// Django (you already know)