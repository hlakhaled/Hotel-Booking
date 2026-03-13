import 'package:flutter/material.dart';
import 'package:hotel_booking/core/utils/constants/app_colors.dart';

class StarRating extends StatelessWidget {
  final int count;

  const StarRating({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        count,
        (index) => const Icon(
          Icons.star_outline,
          color: AppColors.successGreen,
          size: 16,
        ),
      ),
    );
  }
}
