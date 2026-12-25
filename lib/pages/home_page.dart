// Dart
import 'dart:io';
import 'package:flutter/material.dart';
import '../widgets/image_wiget.dart';
import '../widgets/meals_grid_view.dart';
import 'meal_details.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    //-----------------------------------------------------------------------
    Platform.isIOS;
    // -----------------------------------------------------------------------
    final size = MediaQuery.of(context).size;
    final isLandScape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final imageHeight = isLandScape ? size.height * 0.9 : size.height * .24;
    // -----------------------------------------------------------------------
    // -----------------------------------------------------------------------
    return Padding(
      padding: const EdgeInsets.all(10),
      child: ListView(
        children: [
          ImageRound(
            imagePath: 'assets/images/FOODAK.jpg',
            imageHeight: imageHeight,
            imagewidth: MediaQuery.of(context).size.width,
          ),
          const SizedBox(height: 20),
          MenuMealsGrid(
          ),
          // ------------
        ],
      ),
    );
    // ------------------------------------------------------------
  }
}
