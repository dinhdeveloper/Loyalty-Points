import 'dart:math' as Math;

import 'package:accumulate_points/assets/assets.dart';
import 'package:accumulate_points/shareds/button_action.dart';
import 'package:accumulate_points/shareds/common_glass_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'assets/colors.dart';



import 'package:flutter/material.dart';

Widget bottomNavigation({required int position, required Function(int) onItemTapped}){
  return Stack(
    clipBehavior: Clip.none,
    alignment: Alignment.center,
    children: [
      // Thanh dưới
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1.2,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _navIcon(LucideIcons.menu, 0, position, onItemTapped),
              _navIcon(LucideIcons.search, 1, position, onItemTapped),
              const SizedBox(width: 70),
              _navIcon(LucideIcons.qrCode, 3, position, onItemTapped),
              _navIcon(LucideIcons.user, 4, position, onItemTapped),
            ],
          ),
        ),
      ),

      //Nút giữa - lục giác
      Positioned(
        top: -10,
        child: GestureDetector(
          onTap: () => onItemTapped(2),
          child: CommonGlass(
            width: 64,
            height: 64,
            radius: 32,
            blur: 30,
            colorBlur: position == 2 ? AppColors.colorView.withOpacity(0.8) : Colors.transparent,
            child: SvgPicture.asset(
              Assets.imgHouse,
              width: 30, height: 30,
            ),
          ),
        ),
      ),
    ],
  );
}

class CapsuleButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const CapsuleButton({super.key,
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: selected ? Colors.black : Colors.white.withOpacity(0.5),
            width: 1.2,
          ),
        ),
        child: Icon(
          icon,
          size: 25,
          color: selected ? Colors.black : Colors.white,
        ),
      ),
    );
  }
}

Widget _navIcon(IconData icon, int i, int position, Function(int) onItemTapped) {
  final selected = position == i;

  return GestureDetector(
    onTap: () => onItemTapped(i),
    child: CommonGlass(
      width: 50,height: 50, radius: 25, blur: 15,
      child: Icon(icon, size: 22, color: selected ? AppColors.colorView : Colors.white),
    ),
  );
}

class HexagonPainter extends CustomPainter {
  final bool isActive;

  HexagonPainter({required this.isActive});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = LinearGradient(
        colors: isActive
            ? AppColors.backgroundApp
            : [Color(0xFFDEB887), Color(0xFFDEB887)], // Màu xanh khi không active
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final cy = h / 2;
    final radius = w * 0.48;
    final cornerRadius = 5.0;

    final path = Path();

    // Tạo các điểm của lục giác
    final points = <Offset>[];
    for (int i = 0; i < 6; i++) {
      final angle = (3.14159 / 3) * i - 3.14159 / 6;
      final x = cx + radius * Math.cos(angle);
      final y = cy + radius * Math.sin(angle);
      points.add(Offset(x, y));
    }

    // Vẽ lục giác với góc bo tròn
    for (int i = 0; i < 6; i++) {
      final current = points[i];
      final next = points[(i + 1) % 6];
      final prev = points[(i + 5) % 6];

      if (i == 0) {
        path.moveTo(current.dx, current.dy);
      }

      // Tính vector hướng
      final toNext = next - current;
      final toPrev = prev - current;

      // Tính điểm bắt đầu và kết thúc của góc bo
      final start = current + toPrev.normalized() * cornerRadius;
      final end = current + toNext.normalized() * cornerRadius;

      // Vẽ đường thẳng đến điểm bắt đầu góc bo
      path.lineTo(start.dx, start.dy);

      // Vẽ góc bo
      path.arcToPoint(
        end,
        radius: Radius.circular(17),
      );
    }

    path.close();

    // Cũng đổi màu shadow khi active
    canvas.drawShadow(
        path,
        isActive ? Color(0xFF0B49E4) :  Color(0xFFC7F5FE),
        2,
        true
    );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant HexagonPainter oldDelegate) {
    return oldDelegate.isActive != isActive;
  }
}

// Extension để normalize vector
extension on Offset {
  Offset normalized() {
    final length = distance;
    return length > 0 ? this / length : this;
  }
}