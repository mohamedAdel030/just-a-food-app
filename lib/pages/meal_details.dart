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
final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: CustomScrollView(
                 physics: const ClampingScrollPhysics(),
                slivers: [
                  // 1) SliverAppBar فاضي (هنا ممكن تبني الهيدر/الصورة القابلة للتمدد)
                SliverAppBar(
                expandedHeight: size.height*.42,
                flexibleSpace: FlexibleSpaceBar(
                background: MealHeroSection(meal:widget.meal),
                ),
                  ),

                SliverPadding(
  padding: const EdgeInsets.symmetric(horizontal: 20),
  sliver: SliverList(
    delegate: SliverChildListDelegate(
      [

        const SizedBox(height: 16),
        MealHeaderRow(
          meal: widget.meal,
          quantityNotifier: _quantity,
        ),
        const SizedBox(height: 16),
        const IntrinsicHeight(child: MealPropertiesRow()),
        const SizedBox(height: 500),
      ],
    ),
  ),
),

                  // 3) SliverToBoxAdapter فاضي (لو عايز تحط Widget عادي واحد)
                  const SliverToBoxAdapter(
                    child: SizedBox.shrink(),
                  ),

                  // 4) SliverPadding فاضي (لإضافة هوامش حول Sliver آخر)
                  const SliverPadding(
                    padding: EdgeInsets.all(15),
                    sliver: SliverToBoxAdapter(
                      child: SizedBox.shrink(),
                    ),
                  ),

                  // 5) SliverGrid فاضي (لو هتضيف شبكة إضافات/مكونات لاحقاً)
                  SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                    ),
                    delegate: SliverChildListDelegate(const []),
                  ),
                ],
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
                        price: widget.meal.price,
                        quantityNotifier: _quantity,
                        onCheckout: () {},
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}