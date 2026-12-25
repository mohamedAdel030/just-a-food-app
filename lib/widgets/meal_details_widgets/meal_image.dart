import 'package:flutter/material.dart';
import '../../models/meals.dart';
import '../image_wiget.dart';
import '../favourite_icon.dart';

class MealHeroSection extends StatelessWidget {
  final Meal meal; // غيّر النوع لو اسم الموديل مختلف عندك
  final double topSpacing;

  const MealHeroSection({
    super.key,
    required this.meal,
    this.topSpacing = 20,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: topSpacing),
        Stack(
          alignment: Alignment.topRight,
          children: [
            Center(
              child: ImageRound(
                imagePath: meal.getPath(),
                imageHeight: size.height * 0.37,
                imagewidth: size.width * 0.95,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 9, right: 25),
              child: FavouriteIcon(
                meal: meal,
                iconSize: 40,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
