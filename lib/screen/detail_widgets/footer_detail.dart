import 'package:accumulate_points/shareds/button_action.dart';
import 'package:flutter/material.dart';
import 'package:accumulate_points/assets/assets.dart';

Widget footerDetail(BuildContext context){
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      CommonGlass(
        width: 100, height: 60,blur: 25, colorBlur: Colors.white.withOpacity(0.08),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Price",
              style: TextStyle(fontFamily: Assets.SfProLight, color: Colors.white, fontWeight: FontWeight.w400, fontSize: 15),
            ),
            Text(
              "29 USD",
              style: TextStyle(fontFamily: Assets.SfProMedium, color: Colors.white, fontWeight: FontWeight.w800, fontSize: 20),
            ),
          ],
        ),
      ),
      Container(
        width: 80,
        height: 100,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xff213247), Color(0xFFA8CAF6)],
          ),
          borderRadius: BorderRadius.only(topLeft: Radius.circular(12),topRight: Radius.circular(12)),
        ),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Buy",
                style: TextStyle(fontFamily: Assets.SfProMedium, color: Colors.white, fontWeight: FontWeight.w800, fontSize: 20),
              ),
              Image.asset(Assets.img_arrow_top,width: 40)
            ],
          ),
        ),
      ),
    ],
  );
}