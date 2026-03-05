
// notes app with hive
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:practice1/hive/hive_demo.dart';



void main() async{
  WidgetsFlutterBinding.ensureInitialized();  // i forgot this so circular indicator was infinite running
  await Hive.initFlutter();   //starts Hive database engine
  await Hive.openBox<String>('notesBox');  //notesBox = small local database  -> by this line we created small local database named notesBox
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),

    );
  }
}








// provider notes app
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import 'providers/note_provider.dart';
// import 'providers/theme_provider.dart';
// import 'providers/pro_home_screen.dart';
//
// void main() {
//   runApp(
//     MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (_) => NoteProvider()),
//         ChangeNotifierProvider(create: (_) => ThemeProvider()),
//       ],
//       child: const MyApp(), // ⭐ YOU FORGOT THIS BEFORE
//     ),
//   );
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     // ⭐⭐ THIS LINE WAS MISSING ⭐⭐
//     final themeProvider = Provider.of<ThemeProvider>(context);
//
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData.light(),
//       darkTheme: ThemeData.dark(),
//       themeMode: themeProvider.themeMode, // now works
//       home: const HomeScreen(),
//     );
//   }
// }