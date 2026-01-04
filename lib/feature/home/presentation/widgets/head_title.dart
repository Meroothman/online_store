
import 'package:flutter/material.dart';
import 'package:online_store/core/theme/app_colors.dart';
import 'package:online_store/core/theme/app_styles.dart';

class HeadTitle extends StatelessWidget {
  final String title;
  final void Function()? onTap;
  const HeadTitle({super.key , required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: AppStyles.headlineMedium),
                GestureDetector(
                  onTap: onTap,
                  child: Text(
                    "See All",
                    style: AppStyles.bodyLarge.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ) ;
  }
}