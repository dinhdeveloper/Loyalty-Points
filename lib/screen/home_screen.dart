import 'package:accumulate_points/assets/colors.dart';
import 'package:accumulate_points/shareds/button_action.dart';
import 'package:flutter/material.dart';
import 'package:accumulate_points/screen/detail_screen.dart';
import 'package:accumulate_points/screen/widgets/app_bar.dart';
import 'package:accumulate_points/screen/widgets/box_notebooks.dart';
import 'package:accumulate_points/screen/widgets/item_books.dart';
import 'package:accumulate_points/screen/widgets/item_double_books.dart';

import '../assets/assets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ///Appbar
          appbarHome(context),

          ///text h1
          Padding(
            padding: const EdgeInsets.only(left: 25),
            child: TweenAnimationBuilder(
              tween: Tween<Offset>(begin: const Offset(-1.0, 0), end: Offset.zero),
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeOut,
              builder: (context, offset, child) {
                return Transform.translate(
                  offset: Offset(offset.dx * MediaQuery.of(context).size.width, 0),
                  child: child,
                );
              },
              child: RichText(
                text: TextSpan(
                  children: [
                    const TextSpan(
                      text: 'Find best\n',
                      style: TextStyle(
                        fontFamily: Assets.SfProLight,
                        color: AppColors.colorText, fontSize: 37,
                        fontWeight: FontWeight.w400,
                        shadows: [
                          Shadow(
                            color: Colors.black26, offset: Offset(0, 2), blurRadius: 1,
                          ),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: "Coffee for you",
                      style: TextStyle(
                        fontFamily: Assets.SfProMedium,
                        color: AppColors.colorText, fontSize: 38,
                        fontWeight: FontWeight.w800,
                        shadows: [
                          Shadow(
                            color: Colors.black26, offset: Offset(0, 2), blurRadius: 2,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          boxNotebooks(),

          const SizedBox(height: 10),

          Center(
            child: CommonGlass(
              width: MediaQuery.of(context).size.width - 50,
                height: 200,
                child: ImagePager()),
          ),

          ///tab top
          Padding(
            padding: const EdgeInsets.only(top: 20,left: 25),
            child: Text("Types Of Coffee",style:  TextStyle(fontFamily: Assets.SfProMedium,color: AppColors.colorText,
                fontSize: 18,shadows: [ Shadow(
                color: Colors.black26, offset: Offset(0, 1), blurRadius: 1,
              ),
            ])),
          ),
          Wrap(
            spacing: 0,
            children: List.generate(2, (index) {
              return Row(
                children: [
                  if (index % 2 == 0) // Index chẵn
                    ...[
                      itemBooks(context, index),
                      doubleBooks(context, index),
                    ]
                  else // Index lẻ
                    ...[
                      doubleBooks(context, index),
                      itemBooks(context, index),
                    ]
                ],
              );
            }),
          ),
          ///Slider
          // Center(
          //   child: SizedBox(
          //       height: 200,width: MediaQuery.of(context).size.width - 50,
          //       child: FacebookLikeStories()),
          // ),

          const SizedBox(height: 100)
        ],
      ),
    );
  }

  void navigateToDetail(BuildContext context) {
    Navigator.of(context).push(PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 700),
      reverseTransitionDuration: const Duration(milliseconds: 500),
      pageBuilder: (context, animation, secondaryAnimation) => const DetailScreen(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );

        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.1),
              end: Offset.zero,
            ).animate(curved),
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.98, end: 1.0).animate(curved),
              child: child,
            ),
          ),
        );
      },
    ));
  }
}

class ImagePager extends StatefulWidget {
  @override
  State<ImagePager> createState() => _ImagePagerState();
}

class _ImagePagerState extends State<ImagePager> with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  late AnimationController _animationController;
  late Animation<double> _animation;

  final List<String> images = [
    Assets.imgCoffee1,
    Assets.imgCoffee2,
    Assets.imgCoffee3,
    Assets.imgCoffee4,
    Assets.imgCoffee5,
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 600),
    );

    _animation = Tween<double>(
      begin: -200, // Bắt đầu từ vị trí -200px phía trên
      end: 0,      // Về vị trí 0
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    ));

    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _animation.value),
          child: Stack(
            children: [
              PageView.builder(
                controller: _pageController,
                itemCount: images.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        image: AssetImage(images[index]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),

              Positioned(
                bottom: 10,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(images.length, (index) {
                    return Container(
                      width: 6,
                      height: 6,
                      margin: EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _currentPage == index
                            ? Colors.white
                            : Colors.white.withOpacity(0.5),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pageController.dispose();
    super.dispose();
  }
}