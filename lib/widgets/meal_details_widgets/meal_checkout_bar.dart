import 'package:flutter/material.dart';

class MealCheckoutBar extends StatelessWidget {
  final double price;
  final ValueNotifier<int> quantityNotifier;
  final VoidCallback onCheckout;

  const MealCheckoutBar({
    super.key,
    required this.price,
    required this.quantityNotifier,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(15, 8, 15, 15),
        child: Row(
          children: [
            Expanded(
              child: ValueListenableBuilder<int>(
                valueListenable: quantityNotifier,
                builder: (context, quantity, _) {
                  final totalPrice = price * quantity;
                  return Text(
                    '\$ ${totalPrice.toStringAsFixed(2)}',
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: onCheckout,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('checkout'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
