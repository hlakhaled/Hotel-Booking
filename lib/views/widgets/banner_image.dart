import 'package:flutter/material.dart';
import 'package:hotel_booking/core/utils/constants/app_colors.dart';
import 'package:hotel_booking/views/widgets/star_rating.dart';

class BannerImage extends StatefulWidget {
  final String imagePath;

  const BannerImage({super.key, required this.imagePath});

  @override
  State<BannerImage> createState() => _BannerImageState();
}

class _BannerImageState extends State<BannerImage> {
  bool isPressed = true;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isPressed = !isPressed;
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            height: isPressed ? 250 : 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(isPressed ? 0 : 20),
              image: DecorationImage(
                image: AssetImage(widget.imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          isPressed
              ? AnimatedOpacity(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                  opacity: isPressed ? 1 : 0,
                  child: IgnorePointer(
                    ignoring: !isPressed,
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Row(
                              children: [
                                Text(
                                  "Grand Hyatt Manila",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Spacer(),
                                StarRating(
                                  count: 4,
                                  color: AppColors.warningYellow,
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Deluxe King Room",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                            Text(
                              "Deluxe King Roome a to din I Ansor",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              : Container(),
        ],
      ),
    );
  }
}
