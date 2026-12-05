 

import 'package:flutter/material.dart';

class ImageRound extends StatelessWidget {
  final String imagePath;
  final double imageHeight;
  final double imagewidth;
 
  const ImageRound({super.key, required this.imagePath, required this.imageHeight,required this.imagewidth});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.asset(
        imagePath,
        height: imageHeight,
        width: imagewidth ,
        fit: BoxFit.fill,
      ),
    );
  }
}