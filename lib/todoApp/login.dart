import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  TextEditingController controller= TextEditingController();
  String savedName= "";

  @override
  void initState(){
    super.initState();
    loadData();

  }
  Future<void> saveData() async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name',controller.text);
  }

  Future<void> loadData() async{
    final prefs = await SharedPreferences.getInstance();
     setState(() {
       savedName= prefs.getString('name')??"";
     });
  }


  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login Remember Me!!'),
      ),
      body: Column(
        children: [
          TextField(
            controller: controller,
          ),
          ElevatedButton(
              onPressed:(){
                saveData();
               setState(() {
                 savedName=controller.text;
               });
              }, 
              child: Text('save')),
          Text('savedname : $savedName')
          
        ],
      ),


    );
  }
}
