import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:ui';


class LiquidGlassCard extends StatelessWidget {
  final Widget child;
  final double intensity;
  final double borderRadius;
  final double blurSigma;
  final Color tintColor;

  const LiquidGlassCard({
    super.key,
    required this.child,
    this.intensity = 0.25,
    this.borderRadius = 25.0,
    this.blurSigma = 10.0,
    this.tintColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Stack(
        children: [
          // Layer 1: Blur nền (hiệu ứng "liquid glass")
          BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: blurSigma * intensity,
              sigmaY: blurSigma * intensity,
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.center,
                  colors: [
                    tintColor.withOpacity(0.25 * intensity),
                    tintColor.withOpacity(0.05 * intensity),
                    tintColor.withOpacity(0.02),
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
              child: child,
            ),
          ),

          // Layer 2: Reflection sáng ở góc trên
          Positioned(
            top: 0, left: 0, right: 0, height: 1,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.center,
                  colors: [
                    tintColor.withOpacity(0.45),
                    tintColor.withOpacity(0.15),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Layer 3: Light reflection nghiêng nhẹ
          Positioned(
            top: 0, left: 0, right: 0, bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.center,
                  colors: [
                    tintColor.withOpacity(0.08),
                    Colors.transparent,
                    tintColor.withOpacity(0.04),
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),

          // Layer 4: viền highlight subtle quanh mép
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(borderRadius),
                border: Border.all(
                  color: tintColor.withOpacity(0.12),
                  width: 0.8,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class LiquidGlassPainter extends CustomPainter {
  final double time;

  LiquidGlassPainter(this.time);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withOpacity(0.1),
          Colors.white.withOpacity(0.05),
          Colors.white.withOpacity(0.02),
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    // Vẽ các lớp liquid chồng lên nhau
    _drawLiquidLayer(canvas, size, time, 0, paint);
    _drawLiquidLayer(canvas, size, time * 1.3, 0.3, paint);
    _drawLiquidLayer(canvas, size, time * 0.7, 0.6, paint);

    // Vẽ các bong bóng liquid
    _drawLiquidBubbles(canvas, size, time);
  }

  void _drawLiquidLayer(Canvas canvas, Size size, double time,
      double offset, Paint paint) {
    final path = Path();
    final waveHeight = 60.0;
    final baseHeight = size.height * (0.2 + offset * 0.6);

    path.moveTo(0, baseHeight);

    for (double x = 0; x <= size.width; x += 2) {
      final y = baseHeight +
          sin(time + x * 0.01 + offset * pi) * waveHeight *
              (0.8 + sin(time * 0.5 + x * 0.005) * 0.2);
      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    // Tạo hiệu ứng trong suốt cho các lớp
    final layerPaint = Paint()
      ..shader = paint.shader
      ..color = Colors.white.withOpacity(0.15 - offset * 0.1)
      ..style = PaintingStyle.fill;

    canvas.drawPath(path, layerPaint);

    // Viền sáng cho liquid
    final borderPaint = Paint()
      ..color = Colors.white.withOpacity(0.3 - offset * 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..shader = LinearGradient(
        colors: [
          Colors.white.withOpacity(0.4),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawPath(path, borderPaint);
  }

  void _drawLiquidBubbles(Canvas canvas, Size size, double time) {
    final bubblePaint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    final highlightPaint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 8; i++) {
      final angle = time + i * 0.8;
      final x = size.width * 0.2 + cos(angle) * size.width * 0.3;
      final y = size.height * 0.3 + sin(angle * 1.5) * size.height * 0.2;
      final radius = 20 + sin(angle * 2) * 15;

      // Vẽ bong bóng
      canvas.drawCircle(Offset(x, y), radius, bubblePaint);

      // Vẽ highlight
      final highlightX = x - radius * 0.3;
      final highlightY = y - radius * 0.3;
      canvas.drawCircle(
          Offset(highlightX, highlightY),
          radius * 0.15,
          highlightPaint
      );

      // Viền bong bóng
      final borderPaint = Paint()
        ..color = Colors.white.withOpacity(0.2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5;

      canvas.drawCircle(Offset(x, y), radius, borderPaint);
    }
  }

  @override
  bool shouldRepaint(covariant LiquidGlassPainter oldDelegate) {
    return oldDelegate.time != time;
  }
}