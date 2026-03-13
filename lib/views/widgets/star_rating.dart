import 'package:flutter/material.dart';
import 'package:hotel_booking/core/utils/constants/app_colors.dart';

class StarRating extends StatelessWidget {
  final int count;
  final Color color;
  const StarRating({
    super.key,
    required this.count,
    this.color = AppColors.successGreen,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        count,
        (index) => Icon(Icons.star_outline, color: color, size: 16),
      ),
    );
  }
}
