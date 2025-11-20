import 'dart:ui';
import 'package:accumulate_points/shareds/button_action.dart';
import 'package:flutter/material.dart';
import 'package:accumulate_points/assets/assets.dart';
import 'package:lucide_icons/lucide_icons.dart';

Widget appbarDetail(BuildContext context, {required String title,required bool isShowCart}) {
  return Padding(
    padding: const EdgeInsets.only(top: 50),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // NÚT BACK
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: CommonGlass(width: 42, height: 42, blur: 20, radius: 21, child: Icon(LucideIcons.chevronLeft, color: Colors.white, size: 22)),
          ),

          const SizedBox(width: 20),

          // TIÊU ĐỀ — CHIẾM HẾT KHOẢNG TRỐNG
          Expanded(
            child: CommonGlass(height: 42, blur: 10, radius: 21,
              child: Center(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontFamily: Assets.SfProBold, color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ),

          const SizedBox(width: 20),

          // CART BTN
          isShowCart ? GestureDetector(
            onTap: () {},
            child: CommonGlass(width: 42, height: 42, blur: 20, radius: 21, child: Icon(LucideIcons.shoppingCart, color: Colors.white, size: 20)),
          ) : SizedBox(width: 42, height: 42),
        ],
      ),
    ),
  );
}

Widget appbarCart(BuildContext context, {required String title}) {
  return Padding(
    padding: const EdgeInsets.only(top: 20),
    child: Container(
      height: 80,
      width: MediaQuery.of(context).size.width,
      color: Colors.transparent,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(color: Colors.transparent, child: Image.asset(Assets.img_arrow_left, width: 35)),
              ),
              const Spacer(),
              Text(
                title,
                style: TextStyle(fontFamily: Assets.SfProMedium, color: Colors.white, fontWeight: FontWeight.w800, fontSize: 20),
              ),
              const Spacer(),
              Image.asset(Assets.img_man_with_cart, width: 35),
            ],
          ),
        ),
      ),
    ),
  );
}
