// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:practice1/noteApp_with_Fb/screens/HomeScreen.dart';
// import 'package:practice1/noteApp_with_Fb/services/auth_services.dart';
//
// import 'LoginScreen.dart';
//
// class Signupscreen extends StatefulWidget {
//   const Signupscreen({super.key});
//
//   @override
//   State<Signupscreen> createState() => _SignupscreenState();
// }
//
// class _SignupscreenState extends State<Signupscreen> {
//   final email = TextEditingController();
//   final pass = TextEditingController();
//   final AuthService auth = AuthService(); //  This connects screen → Firebase
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Signup'),),
//       body: Column(
//         children: [
//           TextField(
//             controller: email,
//             decoration: InputDecoration(hintText: 'email'),
//           ),
//           TextField(
//             controller: pass,
//             decoration: InputDecoration(hintText: 'password'),
//           ),
//           ElevatedButton(onPressed: () async{
//             await auth.signup(email.text,pass.text);
//             Navigator.push(context, MaterialPageRoute(builder: (_) =>Homescreen() ,));
//           },
//               child: Text('signup')),
//           TextButton(onPressed: (){
//             Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Loginscreen(),));
//
//           }, child: Text('Already have an account? Sign In'))
//         ],
//       ),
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
// // import 'package:flutter/material.dart';
// // import 'package:practice1/noteApp_with_Fb/screens/HomeScreen.dart';
// // import 'package:practice1/noteApp_with_Fb/screens/LoginScreen.dart';
// //
// // import '../services/auth_services.dart';
// //
// // class SignupScreen extends StatefulWidget {
// //   const SignupScreen({super.key});
// //
// //   @override
// //   State<SignupScreen> createState() => _SignupScreenState();
// // }
// // class _SignupScreenState extends State<SignupScreen > {
// //   final email = TextEditingController();
// //   final password = TextEditingController();
// //   final AuthService auth = AuthService();  //This connects screen → Firebase
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text('Login'),),
// //       body: Column(
// //         children: [
// //           TextField(
// //               controller: email,
// //               decoration: InputDecoration(hintText: "Email")
// //           ),
// //           SizedBox(height: 20),
// //           TextField(
// //               controller: password,
// //               decoration: InputDecoration(hintText: "Password")
// //           ),
// //           SizedBox(height: 20),
// //           ElevatedButton(onPressed: () async{
// //             try{
// //               print("Before signup");
// //               await auth.signup(email.text,password.text);
// //               print("After signup");
// //               Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => Homescreen()) );
// //             }
// //             catch (e) {
// //               print("Signup Error: $e");
// //
// //               ScaffoldMessenger.of(context).showSnackBar(
// //                 SnackBar(content: Text(e.toString())),
// //               );
// //             }
// //           }, child: Text('Signup'),),
// //           TextButton(
// //               onPressed: (){
// //                 Navigator.push(context, MaterialPageRoute(
// //                     builder: (context) => Loginscreen(),));
// //               },
// //               child: Text("Already have an account? Sign In"))
// //         ],
// //
// //       ),
// //     );
// //   }
// // }
