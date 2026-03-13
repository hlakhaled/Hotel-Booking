import 'package:flutter/material.dart';
import 'package:hotel_booking/core/utils/constants/app_colors.dart';
import 'package:hotel_booking/core/utils/constants/styles.dart';

class BookButton extends StatefulWidget {
  final VoidCallback onPressed;

  const BookButton({super.key, required this.onPressed});

  @override
  State<BookButton> createState() => _BookButtonState();
}

class _BookButtonState extends State<BookButton> {
  double _scale = 1.0;

  void _onTap() async {
    setState(() => _scale = 0.95);
    await Future.delayed(const Duration(milliseconds: 100));
    setState(() => _scale = 1.0);
    widget.onPressed();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _scale,
      duration: const Duration(milliseconds: 100),
      curve: Curves.easeInOut,
      child: SizedBox(
        width: double.infinity,
        height: 54,
        child: ElevatedButton(
          onPressed: _onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 0,
          ),
          child: Text(
            "Book Now",
            style: Styles.style16Bold.copyWith(color: AppColors.white),
          ),
        ),
      ),
    );
  }
}
