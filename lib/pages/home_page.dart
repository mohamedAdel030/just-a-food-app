import 'package:flutter/material.dart';
import '../widgets/image_wiget.dart';
import '../widgets/meals_grid_view.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
        padding: const EdgeInsets.all(10),
        child: ListView(
          children: [
           Column(
          children: [
            ImageRound(imagePath: 'assets/images/FOODAK.jpg' , imageHeight: MediaQuery.of(context).size.height*.25,imagewidth: MediaQuery.of(context).size.width,),
            SizedBox(height: 20),
            MenuMealsGrid(),
            // ------------
          ],
        ),
          ],
        )
       
      );
// ------------------------------------------------------------


    
     
  }
}