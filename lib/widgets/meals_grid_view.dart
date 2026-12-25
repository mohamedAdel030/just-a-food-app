import 'package:flutter/material.dart';
import '../models/meals.dart';
import 'meal_tile.dart';
import '../pages/meal_details.dart';

class MenuMealsGrid extends StatefulWidget {

  const MenuMealsGrid({
    super.key,
  });

  @override
  State<MenuMealsGrid> createState() => _MenuMealsGridState();
}

class _MenuMealsGridState extends State<MenuMealsGrid> {
  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final count = isLandscape ? 4 : 2;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: menuMeals.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: count,
        childAspectRatio: .75,
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
      ),
      itemBuilder: (context, index) {
        final meal = menuMeals[index];

        return LayoutBuilder(
          builder: (context, constraints) {
            final bool isWideTile = constraints.maxWidth > 180;

            return MealTile(
              meal: meal,
              isWideTile: isWideTile,
              onTap: () {
                Navigator.of(context)
                    .push(
                      MaterialPageRoute(
                        builder: (context) => MealDetailsPage(meal: meal),
                      ),
                    )
                    .then((_) {
                  if (!mounted) return;
                  setState(() {});
                });
              },
            );
          },
        );
      },
    );
  }
}
