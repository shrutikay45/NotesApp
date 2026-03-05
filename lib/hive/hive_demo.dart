import 'package:hive/hive.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int? editingIndex;  //editingIndex can store an integer OR null
  final TextEditingController controller = TextEditingController();//  by this line flutter can read the text
  final TextEditingController searchcontroller = TextEditingController();
  final Box<String> notesbox =  Hive.box<String>('notesBox');   //👉 Create a variable named notesBox👉 which is a box👉 that stores strings👉 connected to database named 'notesBox'

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Notes (${notesbox.length})')),
     body: Padding(
       padding: const EdgeInsets.all(16),
       child: Column(
         children: [
           TextField(
             controller: controller,
             decoration: InputDecoration(
               hintText: 'write a note..',
               border: OutlineInputBorder()
             ),
           ),
           SizedBox(height: 10),
           ElevatedButton(
               onPressed: () {
                 //Don’t save empty note
                 if(controller.text.isNotEmpty){// without this if statement empty text were also saving
                   if(editingIndex!= null){
                     notesbox.putAt(editingIndex!, controller.text);
                     editingIndex=null;
                   }
                   else{
                     notesbox.add(controller.text);
                   }
                   controller.clear();

                   // notesbox.add(controller.text);
                   // controller.clear();
                 }

               }, child: Text('save')),
           TextField(
             controller: searchcontroller,
             decoration: InputDecoration(
               hintText: "Search notes...",
               prefixIcon: Icon(Icons.search),
             ),
             onChanged: (value) {
               setState(() {});
             },
           ),
           SizedBox(height: 10),
           Expanded(child: ValueListenableBuilder(
               valueListenable: notesbox.listenable(),
               builder: (context, Box, child) {
                 final searchText = searchcontroller.text.toLowerCase();
                 if(notesbox.isEmpty){
                   return Center(child: Text('no notes yet'),);
                 }
                 return ListView.builder(
                   itemCount: notesbox.length,
                     itemBuilder: (context, index) {
                       final note = notesbox.getAt(index)?? "";
                       if(!note.toLowerCase().contains(searchcontroller.text.toLowerCase())){
                         return SizedBox();
                       }
                       return Column(
                         children: [
                           ListTile(
                             title: Text(note!),
                             trailing: Row(
                               mainAxisSize: MainAxisSize.min,
                               children: [
                                 IconButton(
                                     onPressed: () {
                                       controller.text = notesbox.getAt(index).toString();  // "Go to the database and get the note at this position."
                                       //So this part fetches the note from Hive.    =>  controller.text means put it inside textfield
                                       //👉 ONLY loads data for editing  // It does not update the database.
                                       editingIndex = index;  // Now we know which note is being edited.

                                     }, icon: Icon(Icons.edit)),
                                 IconButton(
                                     onPressed: () {
                                       notesbox.deleteAt(index);
                                     },
                                     icon: Icon(Icons.delete)),
                               ],
                             ),

                           ),
                           Divider()  // this will give lines btw notes, but you have to wrap listtile in column
                         ],
                       );

                     },);

               },))
         ],
       ),
     ),
    );
  }
}







