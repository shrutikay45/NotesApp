//stays your offline/local notes app.



// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'dart:convert';
// import 'package:intl/intl.dart';   // for date time to look nice //20 Feb 2026, 11:32 AM ✅
// class NoteApp extends StatefulWidget {
//   const NoteApp({super.key});
//
//   @override
//   State<NoteApp> createState() => _NoteAppState();
// }
//
// class _NoteAppState extends State<NoteApp> {
//   TextEditingController titlecontroller = TextEditingController();
//   TextEditingController desccontroller = TextEditingController();
//   TextEditingController datecontroller = TextEditingController();
//   // List<String> notes = [];  // with this we cannot add title and description together for normal text its working but for two fields we need to use map
//   List<Map<String, String>> notes = [];
//
//
//   @override
//   void initState(){
//     super.initState();
//     loadNotes();
//   }
//   // 👉 Map → String
//   Future<void> saveNotes() async{
//     final pref =  await SharedPreferences.getInstance();
//     // pref.setStringList('notes', notes);
//     List<String> data = notes.map((note)=>jsonEncode(note)).toList(); // data is a variable, notes ko map mai convert krlo then string mai , and then list mai
//     pref.setStringList('notes', data); // this notes is key n data is value that will take value from above line that is covertes in  String
//   }
// //Now this function is simply the reverse:
// // 👉 String → Map
//   Future<void> loadNotes() async{
//     final pref = await SharedPreferences.getInstance();
//     // notes = pref.getStringList('notes')?? [];  // if first time app will run there will be no data n it will throw error bcoz it does not accept null
//     List<String> data = pref.getStringList('notes')?? [];
//     notes = data.map((note)=>Map<String,String>.from(jsonDecode(note))).toList();
//     setState(() {
//     });
//   }
//
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Notes App',),
//         backgroundColor: Colors.blue,
//       ),
//       body: Column(
//         children: [
//           TextField(
//             controller: titlecontroller,
//             decoration: InputDecoration(
//               contentPadding: EdgeInsets.only(left: 16),
//               hintText: 'title'
//             ),
//           ),
//           TextField(
//             controller: desccontroller,
//             decoration: InputDecoration(
//                 contentPadding: EdgeInsets.only(left: 16),
//               hintText: 'description'
//             ),
//           ),
//           Expanded(
//             child: ListView.builder(
//               itemCount: notes.length,
//               itemBuilder: (context, index) {
//
//              // return ListTile(
//              //   title: Text(notes[index]),    // bcoz we want to delete the notes that is coming in listtile so we have to change this Listtile fully
//              // );
//   // to delete note
//                 return Dismissible(
//                     key: Key(index.toString()),  // so that flutter dont get confuse in what to delete or deletion at wrong notes
//                     onDismissed: (direction){
//                       setState(() {
//                         notes.removeAt(index);
//                         saveNotes();
//                       });
//                     },
//                     child: Card(
//                       margin: EdgeInsets.all(8),
//                       child: ListTile(
//                         title: Text(notes[index]['title']!),
//                       // subtitle: Text(notes[index]["desc"]!),
//                         subtitle: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(notes[index]['desc']!),
//                             // Text(notes[index]['date']! ,  // this was giving null error that => null check operator used on null value error
//                             Text(notes[index]['date']?? "",
//                               style: TextStyle(fontSize: 12, color: Colors.grey),)
//                           ],
//                         ),
//
//                       // to edit
//                         onTap: () {
//                           // controller.text = notes[index];  //Pre-fill the TextField  If you don’t write this:Dialog opens → empty text ❌But we want:Dialog opens → old text already filled ✅
//                           titlecontroller.text = notes[index]['title']!;
//                           desccontroller.text = notes[index]['desc']!;
//
//                           showDialog(
//                               context:context ,
//                               builder: (_)=> AlertDialog(
//                                 title: Text('Edit Note'),
//                                 content: Column(
//                                   children: [
//                                     TextField(
//                                       controller: titlecontroller,
//                                     ),
//                                     TextField(
//                                       controller: desccontroller,
//                                     )
//                                   ],
//                                 ), // old note then new note
//                                actions: [
//                                  TextButton(
//                                      onPressed: (){
//                                        setState(() {
//                                          notes[index] = {
//                                            'title':titlecontroller.text,
//                                            'desc': desccontroller.text
//
//
//                                          };  //Replace old text with new text   =>abb jo textfield mai likha hua hai usko uss index parr likh do
//                                          saveNotes();
//                                        });
//
//                                        // controller.clear();
//                                        titlecontroller.clear();
//                                        desccontroller.clear();
//                                        Navigator.pop(context);  // jaise hi update button pr click kroge ye hatt jayga
//                                      },
//                                      child: Text('update'))
//                                ],
//                               ));
//                         },
//
//                       ),
//                     ));
//
//             },
//             ),
//           ) ,
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(onPressed: (){
//        setState(() {
//          notes.add({
//            'title':titlecontroller.text,
//            'desc':desccontroller.text,
//            // 'date':DateTime.now().toString()  // microsecond was also printing by this n that was not userfriendly , like this => 2026-02-20 11:32:22.214920
//            'date': DateFormat('dd MMM yyyy, hh:mm a').format(DateTime.now()) // so we used this format
//          });
//          titlecontroller.clear();
//          desccontroller.clear();
//          saveNotes();
//        });
//       },child: Icon(Icons.add,color: Colors.black,),
//         backgroundColor: Colors.blue,),
//
//
//     );
//   }
// }
