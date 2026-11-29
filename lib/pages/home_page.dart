import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Title(color:Colors.deepOrange , child: Text("FOODAK")) ,
        backgroundColor: const Color.fromARGB(255, 235, 200, 212),
        elevation: 10,
        foregroundColor: const Color.fromARGB(255, 165, 17, 17),
      ),
      drawer: Drawer(),
      body: 
    Center(child: Text("data"),)
    ,) ;
  }
}