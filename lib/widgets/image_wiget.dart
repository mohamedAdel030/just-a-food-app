import 'package:flutter/material.dart';


class ImageRound extends StatelessWidget {
  final String imagePath ;
  const ImageRound({super.key,required this.imagePath});
  
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(50)),
        child: Center(child: Image.asset( imagePath,
        fit:BoxFit.contain,
       ),),);
  }
  
  
  }