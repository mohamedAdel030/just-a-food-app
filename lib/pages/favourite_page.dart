import 'package:flutter/material.dart';
import '../widgets/favourite_meal_card.dart';
import '../models/meals.dart';
import 'meal_details.dart';

// ---------------------------------------

class FavouritePage extends StatefulWidget {
  const FavouritePage({super.key});

  @override
  State<FavouritePage> createState() => _FavouritePageState();
}

// ---------------------------------------

class _FavouritePageState extends State<FavouritePage> {
  @override
  Widget build(BuildContext context) {
    final favouriteMeals =
        menuMeals.where((meal) => meal.isFavourite).toList();
    final size = MediaQuery.of(context).size;

    return favouriteMeals.isNotEmpty
        ? ListView(
            children: favouriteMeals
                .map(
                  (favouriteMeal) => MealCard(
                    meal: favouriteMeal,
                    onFavouriteChanged: () {
                      setState(() {});
                    },
                    cardOnTap: () {
                      Navigator.of(context)
                          .push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  MealDetailsPage(meal: favouriteMeal),
                            ),
                          )
                          .then((_) {
                            if (!mounted) return;
                            setState(() {});
                          });
                    },
                  ),
                )
                .toList(),
          )
        : Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Image.asset(
                'assets/images/no favorite food.png',
                width: size.width * .8,
                fit: BoxFit.contain,
              ),
            ),
          );
  }
}
