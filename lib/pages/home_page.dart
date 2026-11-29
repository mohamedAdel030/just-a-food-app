import 'package:flutter/material.dart';
import '../widgets/image_wiget.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(),
      appBar: AppBar(
        title: Title(color:Colors.deepOrange , child: Text("FOODAK")) ,
        backgroundColor: const Color.fromARGB(255, 235, 200, 212),
        elevation: 10,
        foregroundColor: const Color.fromARGB(255, 165, 17, 17),
      ),

      body: 
      Padding(padding: const EdgeInsets.all(10),child:
       Column(children: [
       ImageRound(imagePath:'assets/images/FOODAK.jpg'),
       SizedBox(height: 20,),
       Expanded(child: GridView(
       gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
       crossAxisCount: 3,
       mainAxisSpacing:20,
       crossAxisSpacing:20),
       children: [
        Container(decoration: BoxDecoration(),
        child: Column(
          children: [
            Placeholder(fallbackHeight:50 ,
            fallbackWidth: 50,),
            Text("Meal Name"),
            Text("Meal Price \$"),
          ],),),
          // ------------
           Container(decoration: BoxDecoration(),
        child: Column(
          children: [
            Placeholder(fallbackHeight:50 ,
            fallbackWidth: 50,),
            Text("Meal Name"),
            Text("Meal Price \$"),
          ],),),
          
          
       ],
        ))
       
       
      ],) ,)
    
    ,) ;
  }
}