import 'package:flutter/material.dart';

class BannerImage extends StatelessWidget {
  final String imagePath;
  final double height;

  const BannerImage({super.key, required this.imagePath, this.height = 200});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}