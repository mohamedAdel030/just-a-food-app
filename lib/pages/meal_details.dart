import 'package:flutter/material.dart';
import '../models/meals.dart';
import '../widgets/meal_details_widgets/meal_image.dart';
import '../widgets/meal_details_widgets/meal_header.dart';
import '../widgets/meal_details_widgets/meal_prototype.dart';
import '../widgets/meal_details_widgets/meal_checkout_bar.dart';

class MealDetailsPage extends StatefulWidget {
  final Meal meal;

  const MealDetailsPage({super.key, required this.meal});

  @override
  State<MealDetailsPage> createState() => _MealDetailsPageState();
}

class _MealDetailsPageState extends State<MealDetailsPage> {
  final ValueNotifier<int> _quantity = ValueNotifier<int>(1);

  @override
  void dispose() {
    _quantity.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MealHeroSection(meal: widget.meal),
                  const SizedBox(height: 16),
                  MealHeaderRow(
                    meal: widget.meal,
                    quantityNotifier: _quantity,
                  ),
                  const SizedBox(height: 16),
                  const IntrinsicHeight(
                    child: MealPropertiesRow(),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(15, 8, 15, 15),
              child: Row(
                children: [
                  Expanded(
                    child: MealCheckoutBar(
                      price: widget.meal.price, // أو 13 لو لسه ثابت
                      quantityNotifier: _quantity,
                      onCheckout: () {
                        final selectedQty = _quantity.value;
                        // استخدم selectedQty هنا
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
