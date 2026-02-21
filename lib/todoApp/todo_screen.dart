// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class TodoScreen extends StatefulWidget {
//   const TodoScreen({super.key});
//
//   @override
//   State<TodoScreen> createState() => _TodoScreenState();
// }
//
// class _TodoScreenState extends State<TodoScreen> {
//   List<String> tasks =[];
//
//   TextEditingController controller = TextEditingController();
//   @override
//   void initState(){  //  forgot to apply brackets here
//     super.initState();
//   loadTasks();
// }
//
// Future<void> saveTasks() async{
//    final prefs = await SharedPreferences.getInstance();
//    await prefs.setString('tasks', tasks);
// }
//
// Future<void> loadTasks() async{
//     final prefs = await SharedPreferences.getInstance();
//     tasks = prefs.getString('tasks')?? "";
//
// }
//
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Todo App'),
//       ),
//       body: Column(
//         children: [
//           TextField(
//             controller: controller,
//           ),
//           Expanded(
//             child: ListView.builder(
//               itemCount: tasks.length,
//               itemBuilder: (context, index) {
//               return ListTile(
//                 title: Text(tasks[index]),
//               );
//             },),
//           )
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//           onPressed: () {
//             setState(() {
//               tasks.add(controller.text);
//               controller.clear();
//             });
//             saveTasks();
//
//           }, child: Icon(Icons.add),),
//     );
//   }
// }
