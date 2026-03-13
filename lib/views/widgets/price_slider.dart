import 'package:flutter/material.dart';
import 'package:hotel_booking/core/utils/constants/app_colors.dart';
import 'package:hotel_booking/core/utils/constants/styles.dart';

class PriceSlider extends StatelessWidget {
  final double currentPrice;
  final ValueChanged<double> onChanged;
  final bool isDetailed;

  const PriceSlider({
    super.key,
    required this.currentPrice,
    required this.onChanged,
    this.isDetailed = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Price Range:", style: Styles.style16Medium),
        const SizedBox(height: 12),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.slate300),
          ),
          child: isDetailed
              ? Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Text(
                    "${currentPrice.toInt()}",
                    style: Styles.style16Regular,
                  ),
                )
              : Row(
                  children: [
                    Text(
                      "\$ ${currentPrice.toInt()}",
                      style: Styles.style16Regular,
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.trending_up,
                      color: AppColors.slate500,
                      size: 20,
                    ),
                  ],
                ),
        ),

        const SizedBox(height: 16),

      
        TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 1, end: currentPrice),
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
          builder: (context, value, child) {
            return SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: isDetailed ? 6 : 4,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
                activeTrackColor: AppColors.primaryBlue,
                inactiveTrackColor: AppColors.slate300,
                thumbColor: Colors.white,
                overlayColor: AppColors.primaryBlue.withOpacity(0.1),
                showValueIndicator: ShowValueIndicator.never,
              ),
              child: Slider(
                value: value,
                min: 1,
                max: 10000,
                onChanged: onChanged,
              ),
            );
          },
        ),

        const SizedBox(height: 4),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "\$1",
                style: TextStyle(color: AppColors.slate500, fontSize: 12),
              ),
              Text(
                "\$10k",
                style: TextStyle(color: AppColors.slate500, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
