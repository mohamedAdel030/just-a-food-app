import 'package:flutter/material.dart';

class MealPropertiesRow extends StatelessWidget {
  final String sizeLabel;
  final String caloriesLabel;
  final String cookingLabel;

  const MealPropertiesRow({
    super.key,
    this.sizeLabel = 'Medium',
    this.caloriesLabel = '150 Kcal',
    this.cookingLabel = '15-20 Min',
  });

  @override
  Widget build(BuildContext context) {
    final spacing = MediaQuery.of(context).size.width * 0.05;

    return IntrinsicHeight(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          PropertyItem(
            propertyName: 'size',
            propertyValue: sizeLabel,
          ),
          SizedBox(width: spacing),
          const VerticalDivider(
            width: 10,
            color: Colors.black45,
          ),
          SizedBox(width: spacing),
          PropertyItem(
            propertyName: 'calories',
            propertyValue: caloriesLabel,
          ),
          SizedBox(width: spacing),
          const VerticalDivider(
            width: 10,
            color: Colors.black45,
          ),
          SizedBox(width: spacing),
          PropertyItem(
            propertyName: 'cooking',
            propertyValue: cookingLabel,
          ),
        ],
      ),
    );
  }
}

class PropertyItem extends StatelessWidget {
  final String propertyName;
  final String propertyValue;

  const PropertyItem({
    super.key,
    required this.propertyName,
    required this.propertyValue,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          propertyName,
          style: textTheme.bodySmall,
        ),
        const SizedBox(height: 4),
        Text(
          propertyValue,
          style: textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
