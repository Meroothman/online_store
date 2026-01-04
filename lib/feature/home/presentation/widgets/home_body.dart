import 'package:flutter/material.dart';
import 'package:online_store/core/app_images.dart';
import 'package:online_store/core/theme/app_colors.dart';
import 'package:online_store/core/widget/custom_text_feild.dart';
import 'package:online_store/feature/home/data/model/product_model.dart';
import 'package:online_store/feature/home/presentation/widgets/grocery_card.dart';
import 'package:online_store/feature/home/presentation/widgets/head_title.dart';
import 'package:online_store/feature/home/presentation/widgets/product_list.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    List<ProductModel> products = [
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
            HeadTitle(title: "Exclusive Offer  ", onTap: () {}),
            ProductList(products: products),
            HeadTitle(title: "Best Seller", onTap: () {}),
            ProductList(products: products),
            HeadTitle(title: "Groceries", onTap: () {}),
            GroceryCard(title: "Rice", color: Colors.green[50]!),
            ProductList(products: products),
          ],
        ),
      ),
    );
  }
}
