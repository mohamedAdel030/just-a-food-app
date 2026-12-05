import 'package:flutter/material.dart';
import '../models/meals.dart';
import 'image_wiget.dart';
import 'favourite_icon.dart'
;
class MealTile extends StatelessWidget {
  final Meal meal;
  final bool isWideTile;

  const MealTile({
    super.key,
    required this.meal,
    this.isWideTile = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          child: Stack(
            children: [
              LayoutBuilder(
  builder: (context, constraints) {
    final double parentWidth = constraints.maxWidth;
    final double parentHeight = constraints.maxHeight;

    return ImageRound(
                imagePath: meal.getPath(),
                imageHeight: parentHeight,
                imagewidth: parentWidth,
              );
  },
),
              
              Align(
                alignment: Alignment.topRight,
                child: FavouriteIcon(meal: meal),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          meal.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: isWideTile ? 14 : 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          '${meal.price.toStringAsFixed(0)} EGP',
          maxLines: 1,
          style: TextStyle(
            fontSize: isWideTile ? 13 : 12,
            fontWeight: FontWeight.bold,
            color: Colors.deepOrange,
          ),
        ),
      ],
    );
  }
}