// //This talks to Firebase Auth. -> Responsibilities: -> signup() login() logout()
// // 👉 This file ONLY talks to Firebase
// // 👉 No UI here
//
//
//
// //Now that the backend is ready, your signup and login screens should call these functions.
//
// import 'package:firebase_auth/firebase_auth.dart';
//
// class AuthService{
//   final FirebaseAuth _auth = FirebaseAuth.instance;   //This line connects your app to Firebase Authentication.
//   //FirebaseAuth.instance gives you a singleton object you can use to create users, login, logout, etc.
//
//   //This method creates a new user in Firebase Auth with an email and password.
//   Future<void> signup(String email, String password) async{
//    await _auth.createUserWithEmailAndPassword(
//         email: email,
//         password: password);
//   }
//
// //This method logs in an existing user.
//   Future<void> login(String email, String password) async{
//     await _auth.signInWithEmailAndPassword(
//         email: email,
//         password: password);
//   }
//
// }
//
//
//
//
//
// // // here we  will only make functions of signup n login screen
// //
// // import 'package:firebase_auth/firebase_auth.dart';
// // import 'package:firebase_core/firebase_core.dart';
// //
// // class AuthService{
// //   final FirebaseAuth _auth = FirebaseAuth.instance;
// //
// //   Future<void> signup(String email,String password) async{
// //     await _auth.createUserWithEmailAndPassword(
// //       email:email,
// //       password:password
// //     );
// //   }
// //   Future<void> login(String email, String password) async{
// //     await _auth.signInWithEmailAndPassword(
// //       email:email,
// //       password:password
// //     );
// //   }
// // }
//
//
