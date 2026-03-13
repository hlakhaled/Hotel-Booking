import 'package:flutter/material.dart';
import 'package:hotel_booking/core/utils/constants/app_colors.dart';
import 'package:hotel_booking/core/utils/constants/styles.dart';

class PromoBanner extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;

  const PromoBanner({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 178,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.2),
            BlendMode.darken,
          ),
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              title,
              style: Styles.style24Bold.copyWith(color: AppColors.white),
            ),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 14, color: AppColors.borderGray),
            ),
          ],
        ),
      ),
    );
  }
}
