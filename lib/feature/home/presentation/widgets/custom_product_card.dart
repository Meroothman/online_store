import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_store/core/theme/app_colors.dart';
import 'package:online_store/core/theme/app_styles.dart';
import 'package:online_store/feature/cart/cubit/cart/cart_cubit.dart';
import 'package:online_store/feature/home/data/model/product_model.dart';

class CustomProductCard extends StatelessWidget {
  final ProductModel product;
  const CustomProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      height: 180,
      width: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Image.network(product.image, height: 80, width: 80)),
          Text(product.name, style: AppStyles.bodyLarge),
          Text(product.size, style: AppStyles.bodyMedium),
          Spacer(),
          Row(
            children: [
              Text("${product.price} EGP", style: AppStyles.bodyLarge),
              Spacer(),
              GestureDetector(
                onTap: () {
                  BlocProvider.of<CartCubit>(context).addToCart(product.id);
                },
                child: Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.add, color: Colors.white),
                ),
              ),
            ],
          ),
          Spacer(),
        ],
      ),
    );
  }
}
