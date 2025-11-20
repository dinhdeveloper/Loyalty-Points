import 'package:accumulate_points/assets/colors.dart';
import 'package:accumulate_points/shareds/button_action.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:accumulate_points/assets/assets.dart';
import 'package:accumulate_points/screen/cart_screen.dart';

Widget appbarHome(BuildContext context){
  return Padding(
    padding: const EdgeInsets.only(top: 65, left: 25, right: 25),
    child: Container(
      color: Colors.transparent,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ///icon option
          GestureDetector(
              onTap: () => navigateToCart(context),
              child: Icon(LucideIcons.shoppingCart, color: AppColors.colorText, size: 25)),

          ///search
          CommonGlass(
            width: 150, height: 42, paddingChild: 10, radius: 21,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Tìm kiếm...",
                  style: TextStyle(fontFamily: Assets.SfProLight,color: AppColors.colorText, fontWeight: FontWeight.w500, fontSize: 14),
                ),
                Icon(LucideIcons.search, color: AppColors.colorText, size: 18),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
void navigateToCart(BuildContext context) {
  Navigator.of(context).push(PageRouteBuilder(
    transitionDuration: const Duration(milliseconds: 700),
    reverseTransitionDuration: const Duration(milliseconds: 500),
    pageBuilder: (context, animation, secondaryAnimation) =>  CartScreen(),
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