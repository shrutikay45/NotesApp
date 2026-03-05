// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:practice1/noteApp_with_Fb/screens/HomeScreen.dart';
// import 'package:practice1/noteApp_with_Fb/screens/SignupScreen.dart';
// import 'package:practice1/noteApp_with_Fb/services/auth_services.dart';
//
// class Loginscreen extends StatefulWidget {
//   const Loginscreen({super.key});
//
//   @override
//   State<Loginscreen> createState() => _LoginscreenState();
// }
//
// class _LoginscreenState extends State<Loginscreen> {
//   final email  = TextEditingController();
//   final pass = TextEditingController();
//   final AuthService auth = AuthService();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Login'),),
//       body: Column(
//         children: [
//           TextField(
//             controller: email,
//           ),
//           TextField(
//             controller: pass,
//           ),
//           ElevatedButton(onPressed: () async{
//             await auth.login(email.text,pass.text);
//             Navigator.push(context, MaterialPageRoute(builder: (_) =>Homescreen() ,));
//           },
//               child: Text('login')),
//           TextButton(
//               onPressed: (){
//                 Navigator.push(context, MaterialPageRoute(builder: (_) =>Signupscreen() ,));
//               },
//               child: Text('signup'))
//         ],),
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
//
//
//
//
// //
// //
// // import 'package:firebase_auth/firebase_auth.dart';
// // import 'package:flutter/material.dart';
// // import 'package:practice1/noteApp_with_Fb/screens/HomeScreen.dart';
// // import 'package:practice1/noteApp_with_Fb/screens/SignupScreen.dart';
// // import 'package:practice1/noteApp_with_Fb/services/auth_services.dart';
// //
// // class Loginscreen extends StatefulWidget {
// //   const Loginscreen({super.key});
// //
// //   @override
// //   State<Loginscreen> createState() => _LoginscreenState();
// // }
// //
// // class _LoginscreenState extends State<Loginscreen> {
// //   final email = TextEditingController();
// //   final password = TextEditingController();
// //   final AuthService auth = AuthService();
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text('Signin'),
// //       ),
// //       body: Column(
// //         children: [
// //           TextField(
// //             controller: email,
// //           ),
// //           TextField(
// //             controller: password,
// //           ),
// //           ElevatedButton(onPressed: () async{
// //             await auth.login(email.text,password.text);
// //             Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) =>Homescreen() ,));
// //           }, child: Text('Login'),),
// //           TextButton(onPressed:(){
// //             Navigator.push(context,MaterialPageRoute(builder: (_) =>Signupscreen() ,));
// //           },
// //               child: Text('Create Account'))
// //         ],
// //       ),
// //     );
// //   }
// // }
