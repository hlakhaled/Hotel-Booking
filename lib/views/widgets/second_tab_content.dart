import 'package:flutter/material.dart';
import 'package:hotel_booking/core/utils/constants/app_colors.dart';
import 'package:hotel_booking/views/widgets/book_button.dart';
import 'package:hotel_booking/views/widgets/price_slider.dart';
import 'package:hotel_booking/views/widgets/star_rating.dart';

class SecondTabContent extends StatelessWidget {
  const SecondTabContent({
    super.key,
    required this.currentPrice,
    required this.onPriceChanged,
  });
  final double currentPrice;
  final ValueChanged<double> onPriceChanged;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              ListTile(
                title: Row(
                  children: [
                    const Text("John D."),
                    Spacer(),
                    StarRating(count: 3),
                  ],
                ),
                subtitle: const Text("Amazing stay, highly recommend the spa!"),
              ),
              ListTile(
                title: Row(
                  children: [
                    const Text("Sarah K."),
                    Spacer(),
                    const StarRating(count: 4),
                  ],
                ),
                subtitle: const Text("Great service, room was very clean."),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        PriceSlider(
          currentPrice: currentPrice,
          onChanged: onPriceChanged,
          isDetailed: true,
        ),
        const SizedBox(height: 32),
        BookButton(onPressed: () {}),
        const SizedBox(height: 16),
      ],
    );
  }
}
