// import 'package:flutter/material.dart';
//
// class CalculatorApp extends StatefulWidget {
//   const CalculatorApp({super.key});
//
//   @override
//   State<CalculatorApp> createState() => _CalculatorAppState();
// }
//
// class _CalculatorAppState extends State<CalculatorApp> {
//   String display = "0";   //currently calculator is not displaying anything
//   String input = ""; // and also we dont have any input
//
//   // when any button clicked
//
//   void onButtonClick(String value) {
//     setState(() {
//       if (value == "C") {
//         input = "";       //if value c hogi to input mai to kuch dena nahi hai
//         display = "0";    // or display bhi 0 ho jayega
//       }
//       else if (value == "=") {   //agar user ne = press kiya to finalResult de do
//         calculateResult();  // final result dene ke liye ye function bnana pdega , jo ki niche bna hua hai
//       }
//       else {
//         input += value;  // notebook  // this else part will run when value is not 'c' not '=', when value will be from 0to9 numbers n operators
//         display = input; // board   //You write in notebook → then show on board.
//       }
//     });
//   }
//   void calculateResult(){ //
//     try{  // we use try n catch so that if user press something like 2++3 then app dont crash
//       final result = _evaluate(input);  // this function solves math expression n return result
//       display = result.toString(); // display is String display but result is int or double (5 => '5')
//       input = display;  //"Start next calculation from current answer"
//     }
//     catch(e){
//       display = "Error";
//     }
//   }
//
//   double _evaluate(String expression) { //   "12+5" -> 17.0
//     expression = expression.replaceAll('×', '*');  // dart does not support these '
//     expression = expression.replaceAll('÷', '/');
//
//     return double.parse(   // converts string to double number
//         (expression).replaceAllMapped(RegExp(r'(\d+)([+\-*/])(\d+)'),  // find no.+ operator+ no. then return ths code
//                 (m) {   // 12+5 ki value store hogi m mai
//               double a = double.parse(m.group(1)!);   // 12
//               String op = m.group(2)!;  // +  //  bcz it is operator so no need to parse
//               double b = double.parse(m.group(3)!);  // 5
//
//               switch (op){     // matlab operator ye hai to ye krna hai
//                 case '+': return (a + b).toString(); //
//                 case '-': return (a - b).toString();
//                 case '*': return (a * b).toString();
//                 case '/': return (a / b).toString();
//                 default: return "0";
//               }
//             })
//     );
//   }
//
//   Widget buildButton(String text) {
//     return Expanded(
//       child: Padding(
//         padding: const EdgeInsets.all(6),
//         child: ElevatedButton(
//           onPressed: () => onButtonClick(text),
//           child: Text(
//             text,
//             style: const TextStyle(fontSize: 22),
//           ),
//         ),
//       ),
//     );
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Calculator'),),
//
//       body: Column(
//         children: [
//           Container(
//             alignment: Alignment.bottomRight,
//             padding: EdgeInsets.all(20),
//             child: Text(
//               display,   // 👈 numbers show here
//               style: TextStyle(fontSize: 40),
//             ),
//           ),
//           // here we will create buttons
//           Row(children: [buildButton('7'), buildButton('8'), buildButton('9'), buildButton('/')],),
//           Row(children: [buildButton('4'), buildButton('5'), buildButton('6'), buildButton('*')],),
//           Row(children: [buildButton('1'), buildButton('2'), buildButton('3'), buildButton('-')],),
//           Row(children: [buildButton('C'), buildButton('0'), buildButton('='), buildButton('+')],)
//         ],
//       ),
//     );
//
//   }
// }
