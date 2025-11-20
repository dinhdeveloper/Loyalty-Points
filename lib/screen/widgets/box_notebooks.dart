import 'package:accumulate_points/assets/colors.dart';
import 'package:accumulate_points/shareds/button_action.dart';
import 'package:flutter/material.dart';
import 'package:accumulate_points/assets/assets.dart';

import '../../shareds/common_glass_container.dart';

Widget boxNotebooks() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 10),
    child: Row(
      children: [
        /// Ô trắng - chạy từ trái vào
        Expanded(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: -1.0, end: 0.0),
            duration: const Duration(seconds: 2),
            curve: Curves.easeInOutCubic,
            builder: (context, value, child) {
              return Transform.translate(
                offset: Offset(300 * value, 0),
                child: Opacity(opacity: Curves.easeIn.transform(1 - value.abs()), child: child),
              );
            },
            child: CommonGlass(
              width: double.infinity,
              height: 120,
              blur: 15,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Notebooks",
                      style: TextStyle(fontFamily: Assets.SfProMedium, color: AppColors.colorText, fontWeight: FontWeight.w800, fontSize: 25,shadows: [
                        Shadow(
                        color: Colors.black12,
                        offset: Offset(0, 1),
                        blurRadius: 1,
                      ),
                  ],),
                    ),
                    const Text(
                      "Premium luxury notebooks made from stone paper.",
                      style: TextStyle(fontFamily: Assets.SfProLight, color: AppColors.colorText, fontWeight: FontWeight.w400, fontSize: 14, shadows: [
                        Shadow(
                          color: Colors.black12,
                          offset: Offset(0, 1),
                          blurRadius: 1,
                        ),
                      ],),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),

        /// Ô nhỏ bên phải - chạy từ phải vào
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 1.0, end: 0.0),
          duration: const Duration(seconds: 2),
          curve: Curves.easeInOutCubic,
          builder: (context, value, child) {
            return Transform.translate(
              offset: Offset(200 * value, 0),
              child: Opacity(opacity: Curves.easeIn.transform(1 - value.abs()), child: child),
            );
          },
          child: SizedBox(
            width: 70,
            height: 120,
            child: CommonGlass(
              blur: 15,
              child: const Center(
                child: RotatedBox(
                  quarterTurns: 3,
                  child: Text(
                    "Notebooks",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontFamily: Assets.SfProMedium, color: AppColors.colorText, fontWeight: FontWeight.w600, fontSize: 16,shadows: [
                      Shadow(
                        color: Colors.black12,
                        offset: Offset(0, 1),
                        blurRadius: 1,
                      ),
                    ]),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
