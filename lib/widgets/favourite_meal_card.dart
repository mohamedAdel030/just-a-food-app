import 'package:flutter/material.dart';
import '../widgets/image_wiget.dart';
import '../models/meals.dart';
import 'favourite_icon.dart';

class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback? onFavouriteChanged;
  const MealCard({
    super.key,
    required this.meal,
    required this.onFavouriteChanged
  });

  @override
  Widget build(BuildContext context) {
    final double imageSize = MediaQuery.sizeOf(context).width * 0.2;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: ImageRound(
                imagePath: meal.getPath(),
                imageHeight: imageSize,
                imagewidth: imageSize,
              ),
            ),
            Expanded(
              child: Column(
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
              FavouriteIcon(meal: meal,onFavouriteChanged: onFavouriteChanged,)  ,
          ],
        ),
      ),
    );
  }
}