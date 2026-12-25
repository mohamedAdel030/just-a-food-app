 

import 'package:flutter/material.dart';

class ImageRound extends StatelessWidget {
  final String imagePath;
  final double imageHeight;
  final double imagewidth;
 
  const ImageRound({super.key, required this.imagePath, required this.imageHeight,required this.imagewidth});

  @override
  Widget build(BuildContext context) {
    return Container(
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(16),
    border: Border.all(
      color: const Color.fromARGB(255, 24, 19, 17),
      width: 5,
    ),
  ),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(11),
    child: Image.asset(
      imagePath,
      height: imageHeight,
      width: imagewidth,
      fit: BoxFit.fill,
    ),
  ),
);

  }
}