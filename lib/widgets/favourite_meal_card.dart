import 'package:flutter/material.dart';
import '../widgets/image_wiget.dart';
import '../models/meals.dart';
import 'favourite_icon.dart';

class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback? onFavouriteChanged;
  final VoidCallback cardOnTap;
  const MealCard({
    super.key,
    required this.meal,
    required this.onFavouriteChanged,
    required this.cardOnTap,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLandScape = MediaQuery.of(context).orientation== Orientation.landscape;
    final imageHeight = isLandScape ?  size.height * 0.3 : size.height * .12;
    final imageWidth = isLandScape ?  size.width * 0.142 : size.width * .25;
 
    
    return 
    
    InkWell(
      
      onTap:cardOnTap,
      child: 
    Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: ImageRound(
                imagePath: meal.getPath(),
                imageHeight: imageHeight,
                imagewidth: imageWidth,
              ),
            ),
            Expanded(
              child: 
              
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    meal.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '\$ ${meal.price}',
                    style: const TextStyle(
                      fontSize: 22,
                      color: Color.fromARGB(255, 247, 71, 59),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
              FavouriteIcon(meal: meal,onFavouriteChanged: onFavouriteChanged,iconSize: 30,)  ,
          ],
        ),
      ),
    )
    
    ,)
    ;
  }
}