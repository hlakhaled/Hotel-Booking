import 'package:flutter/material.dart';
import 'package:hotel_booking/core/utils/constants/app_colors.dart';
import '../core/utils/constants/assets.dart';
import '../core/utils/constants/styles.dart';
import 'widgets/banner_image.dart';
import 'widgets/home_tab_bar.dart';
import 'widgets/first_tab_content.dart';
import 'widgets/second_tab_content.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> with TickerProviderStateMixin {
  late TabController _tabController;
  double _currentPrice = 1.0;
  bool isVisible = true;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BannerImage(imagePath: Assets.assetsImagesCover),
              const SizedBox(height: 32),
              HomeTabBar(tabController: _tabController),
              const SizedBox(height: 24),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return FadeTransition(opacity: animation, child: child);
                },
                child: _tabController.index == 0
                    ? FirstTabContent(
                        currentPrice: _currentPrice,
                        onPriceChanged: (value) {
                          setState(() {
                            _currentPrice = value;
                          });
                        },
                      )
                    : SecondTabContent(
                        currentPrice: _currentPrice,
                        onPriceChanged: (value) {
                          setState(() {
                            _currentPrice = value;
                          });
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      title: Text("Smart Hotel Booking", style: Styles.style18Bold),
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.slate300),
          ),
          child: IconButton(
            icon: const Icon(
              Icons.arrow_back,
              color: AppColors.black,
              size: 18,
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
    );
  }
}
