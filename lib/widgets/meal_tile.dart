import 'package:flutter/material.dart';
import '../models/meals.dart';
import 'image_wiget.dart';
import 'favourite_icon.dart'
;
class MealTile extends StatelessWidget {
  final Meal meal;
  final bool isWideTile;
  final VoidCallback onTap;

  const MealTile({
    super.key,
    required this.meal,
    this.isWideTile = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
  onTap: () {
     onTap();
  },
  borderRadius: BorderRadius.circular(16),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Expanded(
        child: Stack(
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final double parentWidth = constraints.maxWidth;
                final double parentHeight = constraints.maxHeight;

                return Container(
                  width: parentWidth,
                  height: parentHeight,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.grey.shade300, // اختياري: إطار رفيع
                      width: 1,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: ImageRound(
                      imagePath: meal.getPath(),
                      imageHeight: parentHeight,
                      imagewidth: parentWidth,
                    ),
                  ),
                );
              },
            ),
            Align(
              alignment: Alignment.topRight,
              child:
              Padding(padding: EdgeInsetsGeometry.all(7),
              child:FavouriteIcon(meal: meal,iconSize: 30,),)
            ),
          ],
        ),
      ),
      const SizedBox(height: 6),
      // --------- Name Part ------------
      FittedBox(
        child: Text(
          meal.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: isWideTile ? 14 : 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      const SizedBox(height: 2),
      Text(
        '${meal.price.toStringAsFixed(0)} EGP',
        maxLines: 1,
        style: TextStyle(
          fontSize: isWideTile ? 13 : 12,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).primaryColor,
        ),
      ),
    ],
  ),
)
;
  }
}