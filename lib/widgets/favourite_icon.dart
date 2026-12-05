import 'package:flutter/material.dart';
import 'package:food_delivery/models/meals.dart';

class FavouriteIcon extends StatefulWidget {
  final Meal meal;
  final VoidCallback? onFavouriteChanged;
  const FavouriteIcon({super.key,required this.meal,this.onFavouriteChanged});
  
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
    return  IconButton(onPressed: switchFavourite ,
                icon: widget.meal.isFavourite
                ?Icon(Icons.favorite_rounded,color: const Color.fromARGB(255, 255, 6, 6),size: 30,)
                : Icon(Icons.favorite_outline ,size: 30,));
                
  }
}