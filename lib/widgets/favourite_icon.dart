import 'package:flutter/material.dart';
import 'package:food_delivery/models/meals.dart';

class FavouriteIcon extends StatefulWidget {
  final Meal meal;
  final double iconSize;
  final VoidCallback? onFavouriteChanged;
  const FavouriteIcon(
  {super.key,required this.meal,
  this.onFavouriteChanged,
  required this.iconSize});
  
  @override
  State<FavouriteIcon> createState() => _FavouriteIconState();
}


class _FavouriteIconState extends State<FavouriteIcon> {
  // --- function to switch the favourite state
  void switchFavourite(){
    setState(() {
      widget.meal.switchFavourite();
      widget.onFavouriteChanged?.call();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
  width: 30,
  height: 30,
  child: InkWell(
      onTap: switchFavourite,
      child: Center(
        child: Icon(
          widget.meal.isFavourite
              ? Icons.favorite_rounded
              : Icons.favorite_outline,
          size: widget.iconSize ,
          color: widget.meal.isFavourite
              ? const Color.fromARGB(255, 226, 7, 7)
              : Theme.of(context).colorScheme.primary,
        ),
      ),
    ),
  
);
                
  }
}