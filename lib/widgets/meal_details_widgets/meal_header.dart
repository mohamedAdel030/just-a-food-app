import 'package:flutter/material.dart';
import '../../models/meals.dart';
import 'counter_widget.dart';

class MealHeaderRow extends StatelessWidget {
  final Meal meal;
  final ValueNotifier<int> quantityNotifier;

  const MealHeaderRow({
    super.key,
    required this.meal,
    required this.quantityNotifier,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                meal.name,
                style: textTheme.bodyLarge,
              ),
              const SizedBox(height: 4),
              Text(
                'crazy burger',
                style: textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w300,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        MealCounter(quantityNotifier: quantityNotifier),
      ],
    );
  }
}
