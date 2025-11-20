import 'dart:ui';

import 'package:accumulate_points/assets/colors.dart';
import 'package:accumulate_points/shareds/button_action.dart';
import 'package:flutter/material.dart';
import 'package:accumulate_points/assets/assets.dart';
import 'package:accumulate_points/screen/detail_screen.dart';

Widget doubleBooks(BuildContext context, int indexLocation) {
  return TweenAnimationBuilder<double>(
    tween: Tween(begin: 1.0, end: 0.0),
    duration: const Duration(seconds: 2),
    curve: Curves.easeInOutCubic,
    builder: (context, value, child) {
      return Transform.translate(
        offset: Offset(250 * value, 0),
        child: Opacity(opacity: Curves.easeIn.transform(1 - value.abs()), child: child),
      );
    },
    child: Padding(
      padding: EdgeInsets.only(left: (indexLocation % 2 == 0) ? 5 : 25, top: 30, bottom: 0, right: (indexLocation % 2 == 0) ? 15 : 15),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => navigateToDetail(context),
            child: SizedBox(
              width: MediaQuery.of(context).size.width / 2 - 60,
              height: 150,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // --- Nền blur ---
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Stack(
                      children: [
                        // Frosted blur
                        BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                          child: Container(color: Colors.transparent),
                        ),

                        // Gradient corner border painter
                        Positioned.fill(child: CustomPaint(painter: CornerBorderPainter(radius: 10, borderWidth: 1.5, maskFilter: 1))),
                      ],
                    ),
                  ),

                  // --- quyển sổ (được đẩy lên y như cũ) ---
                  Positioned.fill(
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Transform.translate(
                        offset: const Offset(0, -25), // giữ y như code cũ
                        child: Container(
                          width: 80,
                          height: 100,
                          decoration: BoxDecoration(
                            color: const Color(0xFFCFBA95),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(2, 2))],
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                left: 6,
                                top: 8,
                                bottom: 8,
                                child: Container(
                                  width: 3,
                                  decoration: BoxDecoration(color: Colors.grey.shade700, borderRadius: BorderRadius.circular(3)),
                                ),
                              ),
                              Positioned.fill(left: 15, child: CustomPaint(painter: NotebookLinePainter())),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // --- Text bên dưới ---
                  Positioned(
                    bottom: 40,
                    left: 0,
                    right: 0,
                    child: const Align(
                      alignment: Alignment.center,
                      child: Text(
                        "Tony Buổi Sáng",
                        style: TextStyle(
                          fontFamily: Assets.SfProMedium,
                          color: AppColors.colorText,
                          fontWeight: FontWeight.w900,
                          fontSize: 12,
                          shadows: [Shadow(color: Colors.black26, offset: Offset(0, 1), blurRadius: 1)],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    left: 0,
                    right: 0,
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        "240.000 VNĐ",
                        style: TextStyle(
                          fontFamily: Assets.SfProMedium,
                          color: AppColors.colorText.withOpacity(0.8),
                          fontWeight: FontWeight.w900,
                          fontSize: 12,
                          shadows: [Shadow(color: Colors.black26, offset: Offset(0, 1), blurRadius: 1)],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 45),
          GestureDetector(
            onTap: () => navigateToDetail(context),
            child: SizedBox(
              width: MediaQuery.of(context).size.width / 2 - 60,
              height: 150,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // --- Nền blur ---
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Stack(
                      children: [
                        // Frosted blur
                        BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                          child: Container(color: Colors.transparent),
                        ),

                        // Gradient corner border painter
                        Positioned.fill(child: CustomPaint(painter: CornerBorderPainter(radius: 10, borderWidth: 1.5, maskFilter: 1))),
                      ],
                    ),
                  ),

                  // --- quyển sổ (được đẩy lên y như cũ) ---
                  Positioned.fill(
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Transform.translate(
                        offset: const Offset(0, -25), // giữ y như code cũ
                        child: Container(
                          width: 80,
                          height: 100,
                          decoration: BoxDecoration(
                            color: const Color(0xFFA8A7A2),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(2, 2))],
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                left: 6,
                                top: 8,
                                bottom: 8,
                                child: Container(
                                  width: 3,
                                  decoration: BoxDecoration(color: Colors.grey.shade700, borderRadius: BorderRadius.circular(3)),
                                ),
                              ),
                              Positioned.fill(left: 15, child: CustomPaint(painter: NotebookLinePainter())),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // --- Text bên dưới ---
                  Positioned(
                    bottom: 40,
                    left: 0,
                    right: 0,
                    child: const Align(
                      alignment: Alignment.center,
                      child: Text(
                        "Đắc Nhân Tâm",
                        style: TextStyle(
                          fontFamily: Assets.SfProMedium,
                          color: AppColors.colorText,
                          fontWeight: FontWeight.w900,
                          fontSize: 12,
                          shadows: [Shadow(color: Colors.black26, offset: Offset(0, 1), blurRadius: 1)],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    left: 0,
                    right: 0,
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        "130.000 VNĐ",
                        style: TextStyle(
                          fontFamily: Assets.SfProMedium,
                          color: AppColors.colorText.withOpacity(0.8),
                          fontWeight: FontWeight.w900,
                          fontSize: 12,
                          shadows: [Shadow(color: Colors.black26, offset: Offset(0, 1), blurRadius: 1)],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

void navigateToDetail(BuildContext context) {
  Navigator.of(context).push(
    PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 700),
      reverseTransitionDuration: const Duration(milliseconds: 500),
      pageBuilder: (context, animation, secondaryAnimation) => const DetailScreen(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);

        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(curved),
            child: ScaleTransition(scale: Tween<double>(begin: 0.98, end: 1.0).animate(curved), child: child),
          ),
        );
      },
    ),
  );
}

class NotebookLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.4)
      ..strokeWidth = 1;
    const double spacing = 10;
    for (double y = spacing; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
