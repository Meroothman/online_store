import 'package:flutter/material.dart';
import 'package:online_store/core/app_images.dart';
import 'package:online_store/core/theme/app_colors.dart';
import 'package:online_store/core/theme/app_styles.dart';
import 'package:online_store/core/widget/custom_text_feild.dart';
import 'package:online_store/feature/home/data/model/product_model.dart';
import 'package:online_store/feature/home/presentation/widgets/custom_product_card.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    List products = [
      ProductModel(
        id: 12345,
        name: "RedApple",
        detail: "hsdgjhsdkjhsdjsdgsd",
        price: 50,
        image: AppImages.apple,
        category: "Fruits",
        review: 5,
        size: "1kg",
        createdAt: DateTime.now(),
        quantity: 100,
      ),
      ProductModel(
        id: 12345,
        name: "RedApple",
        detail: "hsdgjhsdkjhsdjsdgsd",
        price: 50,
        image: AppImages.apple,
        category: "Fruits",
        review: 5,
        size: "1kg",
        createdAt: DateTime.now(),
        quantity: 100,
      ),
      ProductModel(
        id: 12345,
        name: "RedApple",
        detail: "hsdgjhsdkjhsdjsdgsd",
        price: 50,
        image: AppImages.apple,
        category: "Fruits",
        review: 5,
        size: "1kg",
        createdAt: DateTime.now(),
        quantity: 100,
      ),
      ProductModel(
        id: 12345,
        name: "RedApple",
        detail: "hsdgjhsdkjhsdjsdgsd",
        price: 50,
        image: AppImages.apple,
        category: "Fruits",
        review: 5,
        size: "1kg",
        createdAt: DateTime.now(),
        quantity: 100,
      ),
      ProductModel(
        id: 12345,
        name: "RedApple",
        detail: "hsdgjhsdkjhsdjsdgsd",
        price: 50,
        image: AppImages.apple,
        category: "Fruits",
        review: 5,
        size: "1kg",
        createdAt: DateTime.now(),
        quantity: 100,
      ),
    ];
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          spacing: 10,
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 40),
                child: Image.asset(AppImages.logo),
              ),
            ),
            Text("Alex , Sisi Basher"),
            CustomTextFeild(
              controller: TextEditingController(),
              hintText: "Search",
              fillColor: AppColors.border,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AppImages.banner),
                  fit: BoxFit.fill,
                ),
              ),
            ),
            Row(
              children: [
                Text("Exclusive Offer", style: AppStyles.headlineMedium),
                Spacer(),
                Text(
                  "View all",
                  style: AppStyles.bodyLarge.copyWith(color: AppColors.primary),
                ),
              ],
            ),
            SizedBox(
              height: 200,
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CustomProductCard(product: products[index]),
                  );
                },
                itemCount: products.length,
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
              ),
            ),
            Row(
              children: [
                Text("Best Selling", style: AppStyles.headlineMedium),
                Spacer(),
                Text(
                  "View all",
                  style: AppStyles.bodyLarge.copyWith(color: AppColors.primary),
                ),
              ],
            ),
            SizedBox(
              height: 200,
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CustomProductCard(product: products[index]),
                  );
                },
                itemCount: products.length,
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
              ),
            ),
            Row(
              children: [
                Text("Groceriesx", style: AppStyles.headlineMedium),
                Spacer(),
                Text(
                  "View all",
                  style: AppStyles.bodyLarge.copyWith(color: AppColors.primary),
                ),
              ],
            ),
            SizedBox(
              height: 200,
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CustomProductCard(product: products[index]),
                  );
                },
                itemCount: products.length,
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
