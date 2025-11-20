import 'dart:ui';
import 'package:accumulate_points/assets/colors.dart';
import 'package:flutter/material.dart';

class CommonGlassContainer extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final double blurSigma;
  final Color overlayColor;
  final double borderWidth;
  final Color borderColor;
  final EdgeInsetsGeometry padding;

  const CommonGlassContainer({
    super.key,
    required this.child,
    this.borderRadius = 20.0,
    this.blurSigma = 15.0,
    this.overlayColor = const Color.fromRGBO(0, 0, 0, 0.07),
    this.borderWidth = 1.0,
    this.borderColor = const Color(0x26FFFFFF),
    this.padding = const EdgeInsets.all(20),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: overlayColor,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(
              color: borderColor,
              width: borderWidth,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}


class CommonGlassCardLight extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final double blurSigma;
  final Color overlayColor;
  final double borderWidth;
  final Color borderColor;

  const CommonGlassCardLight({
    super.key,
    required this.child,
    this.borderRadius = 12.0,
    this.blurSigma = 10.0,
    this.overlayColor = const Color(0x1AFFFFFF),
    this.borderWidth = 1.0,
    this.borderColor = AppColors.colorText,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: Container(
          decoration: BoxDecoration(
            color: overlayColor,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: borderColor, width: borderWidth),
          ),
          child: child,
        ),
      ),
    );
  }
}

class CommonGlassCardStrong extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final double blurSigma;
  final Color overlayColor;
  final double borderWidth;
  final Color borderColor;
  final List<BoxShadow>? boxShadow;
  final EdgeInsetsGeometry padding;

  const CommonGlassCardStrong({
    super.key,
    required this.child,
    this.borderRadius = 20.0,
    this.blurSigma = 25.0,
    this.overlayColor = const Color(0x14FFFFFF),
    this.borderWidth = 1.0,
    this.borderColor = const Color(0xFFFFFFFF),
    this.boxShadow,
    this.padding = const EdgeInsets.all(20),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: overlayColor,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(
              color: borderColor.withOpacity(0.1),
              width: borderWidth,
            ),
            boxShadow: boxShadow ??
                [
                  const BoxShadow(
                    color: Color(0x08000000),
                    blurRadius: 25,
                    offset: Offset(0, 10),
                  ),
                ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class GlassmorphicCard extends StatelessWidget {
  final Widget child;

  const GlassmorphicCard({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      // ClipRect là cần thiết để áp dụng blur chỉ trong vùng
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0), // Tạo hiệu ứng mờ
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2), // Màu nền mờ
            borderRadius: BorderRadius.circular(20.0),
            border: Border.all(color: Colors.white.withOpacity(0.3), width: 1.0),
          ),
          child: child,
        ),
      ),
    );
  }
}