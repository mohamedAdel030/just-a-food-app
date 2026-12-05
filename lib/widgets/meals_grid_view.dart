import 'package:flutter/material.dart';
import '../models/meals.dart';
import 'meal_tile.dart';
class MenuMealsGrid extends StatelessWidget {

  const MenuMealsGrid({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
  itemCount: menuMeals.length,
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    childAspectRatio: 1,
    mainAxisSpacing: 20,
    crossAxisSpacing: 20,
  ),
  itemBuilder: (context, index) {
    final meal = menuMeals[index];

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWideTile = constraints.maxWidth > 180;

        return MealTile(meal:meal,isWideTile:isWideTile);
      },
    );
  },
);
  }
}