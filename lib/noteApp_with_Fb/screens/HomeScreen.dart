

















// import 'package:flutter/material.dart';
// import 'package:practice1/noteApp_with_Fb/services/firestore_service.dart';
//
// class Homescreen extends StatefulWidget {
//   const Homescreen({super.key});
//
//   @override
//   State<Homescreen> createState() => _HomescreenState();
// }
//
// class _HomescreenState extends State<Homescreen> {
//
//   final TextEditingController noteController = TextEditingController();
//   final FirestoreService db = FirestoreService();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Notes App')),
//
//       body: Column(
//         children: [
//
//           // 🔹 SHOW NOTES
//           Expanded(
//             child: StreamBuilder(
//               stream: db.getNotes(),
//               builder: (context, snapshot) {
//
//                 if (!snapshot.hasData) {
//                   return const Center(child: CircularProgressIndicator());
//                 }
//
//                 final notes = snapshot.data!.docs;
//
//                 if (notes.isEmpty) {
//                   return const Center(child: Text("No notes yet"));
//                 }
//
//                 return ListView.builder(
//                   itemCount: notes.length,
//                   itemBuilder: (context, index) {
//                     final text = notes[index]['text'];
//                     return ListTile(
//                       title: Text(text),
//                     );
//                   },
//                 );
//               },
//             ),
//           ),
//
//           // 🔹 INPUT + BUTTON
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Row(
//               children: [
//
//                 Expanded(
//                   child: TextField(
//                     controller: noteController,
//                     decoration: const InputDecoration(
//                       hintText: "Write a note...",
//                       border: OutlineInputBorder(),
//                     ),
//                   ),
//                 ),
//
//                 const SizedBox(width: 10),
//
//                 FloatingActionButton(
//                   onPressed: () async {
//                     String text = noteController.text.trim();
//                     if (text.isEmpty) return;
//
//                     await db.addNote(text);
//                     noteController.clear();
//                   },
//                   child: const Icon(Icons.add),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }