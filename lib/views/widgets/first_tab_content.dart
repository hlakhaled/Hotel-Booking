import 'package:flutter/material.dart';
import '../../core/utils/constants/assets.dart';
import 'promo_banner.dart';
import 'price_slider.dart';
import 'book_button.dart';

class FirstTabContent extends StatelessWidget {
  final double currentPrice;
  final ValueChanged<double> onPriceChanged;

  const FirstTabContent({
    super.key,
    required this.currentPrice,
    required this.onPriceChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PromoBanner(
          imagePath: Assets.assetsImagesImg22,
          title: "20% off this weekend!",
          subtitle: "Book now and save big on your stay.",
        ),
        const SizedBox(height: 24),
        PriceSlider(
          isDetailed: false,
          currentPrice: currentPrice,
          onChanged: onPriceChanged,
        ),
        const SizedBox(height: 32),
        BookButton(onPressed: () {}),
        const SizedBox(height: 16),
      ],
    );
  }
}