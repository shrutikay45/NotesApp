import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class NameSaver extends StatefulWidget {
  const NameSaver({super.key});

  @override
  State<NameSaver> createState() => _NameSaverState();
}

class _NameSaverState extends State<NameSaver> {
  int count = 0;
  @override
  void initState(){
    super.initState();
    // loadCount();    // when i have not used it data is saved but not loaded
    loadCount(); // as the app opens loadcount run so if will not use this then data will get lost
  }

Future<void> saveCount() async{
    final prefs = await SharedPreferences.getInstance(); // SharedPreferences -> is like locker , getInstance-> is a key to locker, opening storage takes time so we use await
  await prefs.setInt('count', count);

}
Future<void> loadCount() async{
    final prefs = await SharedPreferences.getInstance();
   setState(() {
     count = prefs.getInt('count')??0;
   }); // here we used null safety operator if value is there use it otherwise 0
}
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Counter Saver")),

      body: Center(
        child: Text(
          count.toString(), // count is integer and text needs string
            style: TextStyle(fontSize: 40),
        ),
      ),
     
     floatingActionButton: FloatingActionButton(onPressed: (){
       setState(() {
         count++;
       });
     }, child: Icon(Icons.add),),

    );
  }
}
