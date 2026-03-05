// import 'package:flutter/material.dart';
// import 'package:practice1/providers/note_provider.dart';
// import 'package:practice1/providers/theme_provider.dart';
// import 'package:provider/provider.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   final TextEditingController notecontroller = TextEditingController();
//
//
//   @override
//   Widget build(BuildContext context) {
//     final noteProvider = Provider.of<NoteProvider>(context);
//
//     // Now this screen can:  noteProvider.notes,noteProvider.addNote(),noteProvider.removeNote()
// //UI ←→ Provider communication established
//
//     return Scaffold(
//
//       // appbar text
//       appBar: AppBar(
//         title: Text('Provider Notes App'),
//         centerTitle: true,
//         actions: [
//           Consumer<ThemeProvider>(
//             builder: (context, themeProvider, child) {
//               return Switch(
//                 value: themeProvider.isDark,
//                 onChanged: (_) {
//                   themeProvider.toggleTheme();
//                 },
//               );
//             },
//           )
//         ],
//       ),
//
//       // column will be for textfield, button and also for listview to show data, but Row will only hold
//       // textfield and button , and outside Row we will add listview.builder to show data
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Row(
//               children: [
//                 //  textfield to write note
//                 Expanded(child: TextField(
//                   controller: notecontroller,
//                   decoration: InputDecoration(
//                       border: OutlineInputBorder(),
//                       hintText:' Write a note..'
//                   ),
//                 )),
//                 SizedBox(width: 20,),
//
//                 // button to save
//                 FloatingActionButton(onPressed: () {
//                   noteProvider.addNote(notecontroller.text);
//                   notecontroller.clear();
//
//                 },child: Icon(Icons.add),),
//
//                 // notes list
//
//               ],
//             ),
//           ),   //
//           Expanded(child: ListView.builder(
//             itemCount: noteProvider.notes.length,
//             itemBuilder: (context, index) {
//               return ListTile(
//                 title: Text(noteProvider.notes[index]),
//                 trailing: IconButton(
//                     onPressed:() {
//                       noteProvider.removeNote(index);
//
//                     } ,
//                     icon: Icon(Icons.delete)),
//
//
//               );
//
//
//             },))
//
//         ],
//       ),
//
//     );
//   }
// }
//
//
//
//
//
//
//
//
//
//
//
//
//
// // import 'package:flutter/material.dart';
// // import 'package:provider/provider.dart';
// //
// // import '../providers/note_provider.dart';
// //
// // class HomeScreen extends StatelessWidget {
// //   HomeScreen({super.key});
// //
// //   final TextEditingController controller = TextEditingController();
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     final noteProvider = Provider.of<NoteProvider>(context);
// //
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("Provider Notes App"),
// //         centerTitle: true,
// //       ),
// //
// //       body: Column(
// //         children: [
// //
// //           /// Textfield + Add button
// //           Padding(
// //             padding: const EdgeInsets.all(12),
// //             child: Row(
// //               children: [
// //
// //                 Expanded(
// //                   child: TextField(
// //                     controller: controller,
// //                     decoration: const InputDecoration(
// //                       hintText: "Write a note...",
// //                       border: OutlineInputBorder(),
// //                     ),
// //                   ),
// //                 ),
// //
// //                 const SizedBox(width: 10),
// //
// //                 FloatingActionButton(
// //                   onPressed: () {
// //                     if (controller.text.isEmpty) return;
// //
// //                     noteProvider.addNote(controller.text);
// //                     controller.clear();
// //                   },
// //                   child: const Icon(Icons.add),
// //                 ),
// //               ],
// //             ),
// //           ),
// //
// //           /// Notes list
// //           Expanded(
// //             child: ListView.builder(
// //               itemCount: noteProvider.notes.length,
// //               itemBuilder: (context, index) {
// //
// //                 return ListTile(
// //                   title: Text(noteProvider.notes[index]),
// //
// //                   trailing: IconButton(
// //                     icon: const Icon(Icons.delete),
// //                     onPressed: () {
// //                       noteProvider.removeNote(index);
// //                     },
// //                   ),
// //                 );
// //               },
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }