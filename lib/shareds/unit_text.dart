import 'package:accumulate_points/assets/assets.dart';
import 'package:flutter/material.dart';

class UnitText extends StatelessWidget {
  String? text;
  double? fontSize = 14;

  UnitText({super.key,
    required String text,
    double? fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Text("$text",style: TextStyle(
        fontSize: fontSize,
        fontFamily: Assets.SfProRegular
    ));
  }
}
