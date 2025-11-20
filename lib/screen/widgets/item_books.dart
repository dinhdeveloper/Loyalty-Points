import 'package:accumulate_points/assets/colors.dart';
import 'package:accumulate_points/shareds/button_action.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../assets/assets.dart' show Assets;
import 'item_double_books.dart';

Widget itemBooks(BuildContext context, int indexLocation) {
  return TweenAnimationBuilder<double>(
    tween: Tween(begin: -1.0, end: 0.0),
    duration: const Duration(seconds: 3),
    curve: Curves.easeInOutCubic,
    builder: (context, value, child) {
      return Transform.translate(
        offset: Offset(250 * value, 0),
        child: Opacity(opacity: Curves.easeIn.transform(1 - value.abs()), child: child),
      );
    },
    child: Padding(
      padding: EdgeInsets.only(left: (indexLocation % 2 == 0) ? 20 :5, bottom: 0, right: (indexLocation % 2 == 0) ? 20 : 10),
      child: GestureDetector(
        onTap: () => navigateToDetail(context),
        child: SizedBox(
          width: MediaQuery.of(context).size.width / 2 - 5,
          height: 320,
          child: CommonGlass(
            blur: 5,
            child: Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Center(
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(Assets.imgCoffeeItem2, width: 150, height: 220, fit: BoxFit.cover),
                          ),
                          Positioned(
                            top: 10,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(topLeft: Radius.circular(50), bottomLeft: Radius.circular(50)),
                                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
                              ),
                              child: const Text(
                                'Top',
                                style: TextStyle(fontFamily: Assets.SfProBold, color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "Coffee Robusta Bag",
                      textAlign: TextAlign.start,
                      style: TextStyle(fontFamily: Assets.SfProMedium, color: AppColors.colorText, fontWeight: FontWeight.w900, fontSize: 14,
                        shadows: [
                          Shadow(
                            color: Colors.black26,
                            offset: Offset(0, 1),
                            blurRadius: 1,
                          ),
                        ],),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: Text(
                      "1.950.000 VNĐ",
                      style: TextStyle(fontFamily: Assets.SfProMedium, color: AppColors.colorText.withOpacity(0.9), fontWeight: FontWeight.w900, fontSize: 13,
                        shadows: [
                          Shadow(
                            color: Colors.black26,
                            offset: Offset(0, 1),
                            blurRadius: 1,
                          ),
                        ],),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(left: 10,right: 10,bottom: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "150 Review",
                              textAlign: TextAlign.start,
                              style: TextStyle(fontFamily: Assets.SfProLight, color: AppColors.colorText, fontWeight: FontWeight.w300, fontSize: 12,
                                shadows: [
                                  Shadow(
                                    color: Colors.black26,
                                    offset: Offset(0, 1),
                                    blurRadius: 1,
                                  ),
                                ]),
                            ),

                            Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: SvgPicture.asset('assets/images/star-rating.svg',width: 100),
                            ),
                          ],
                        ),
                        Container(
                          width: 25,
                          height: 25,
                          decoration: const BoxDecoration(color: Colors.redAccent, borderRadius: BorderRadius.all(Radius.circular(15))),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
