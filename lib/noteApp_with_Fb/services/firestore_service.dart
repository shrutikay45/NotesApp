// //It handles ONLY: addNote() getNotes() deleteNote() updateNote() NOT authentication.
//
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class FirestoreService{
//   final CollectionReference notes = FirebaseFirestore.instance.collection('notes');
//   //FirebaseFirestore.instance -> connects your app to Firebase -> .collection('notes') -> selects the collection named notes
//
// // add note
// Future<void> addNote(String text) async{   //notes.add() 👉 adds a new document, Firestore automatically: creates document ID ,saves your data
//   await notes.add({'text':text});
// }
// // get notes(live stream)
// Stream<QuerySnapshot> getNotes(){   //  QuerySnapshot -> It contains:all documents,their IDs,their fields
//   return notes.snapshots();   //This listens to Firestore ->Whenever: document added,deleted,updated -> It sends new data automatically.
// }
//
// }
//
