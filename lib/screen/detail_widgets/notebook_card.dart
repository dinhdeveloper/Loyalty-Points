import 'dart:math';

import 'package:flutter/material.dart';


class NotebookStack extends StatelessWidget {
  final Color blueColor;
  const NotebookStack({super.key, required this.blueColor});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Quyển trắng (dưới)
        Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..rotateZ(-0.06)
            ..translate(-20.0, 15.0),
          child: const NotebookCard(
            width: 170, height: 240,
            baseColor: Color(0xffe9e8e4), dotColor: Colors.black54,
            textColor: Color(0xffb38b2d), title: 'NOTEBOOK',
            subtitle: 'MOCKUP SET VOL.3', embossText: 'NOTEBOOK',
            shadowColor: Colors.black26,
          ),
        ),

        // Quyển xanh (trên)
        Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..rotateZ(0.08)
            ..translate(30.0, -20.0),
          child: NotebookCard(
            width: 170, height: 240,
            baseColor: blueColor, dotColor: Colors.white, //Color(0xff213247)
            textColor: const Color(0xffd5b35f),
            title: 'NOTEBOOK', subtitle: 'MOCKUP SET VOL.3',
            embossText: 'POCKET', shadowColor: Colors.black38,
          ),
        ),
      ],
    );
  }
}


class NotebookCard extends StatefulWidget {
  final double width;
  final double height;
  final Color baseColor;
  final Color dotColor;
  final Color textColor;
  final String title;
  final String subtitle;
  final String embossText;
  final Color shadowColor;

  const NotebookCard({
    super.key,
    required this.width,
    required this.height,
    required this.baseColor,
    required this.dotColor,
    required this.textColor,
    required this.title,
    required this.subtitle,
    required this.embossText,
    required this.shadowColor,
  });

  @override
  State<NotebookCard> createState() => _NotebookCardState();
}

class _NotebookCardState extends State<NotebookCard> {
  late final List<Offset> dots;
  late final List<double> radii;

  @override
  void initState() {
    super.initState();

    /// Khởi tạo 1 lần duy nhất
    final rand = Random();
    dots = List.generate(
      220,
          (i) => Offset(
        rand.nextDouble() * widget.width,
        rand.nextDouble() * widget.height * 0.4,
      ),
    );
    radii = List.generate(220, (i) => rand.nextDouble() * 1.8);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: widget.baseColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: widget.shadowColor,
            offset: const Offset(10, 12),
            blurRadius: 18,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Vân da
          CustomPaint(size: Size(widget.width, widget.height), painter: LeatherTexturePainter()),

          // Họa tiết chấm trắng (dùng data cố định)
          CustomPaint(
            size: Size(widget.width, widget.height),
            painter: DotPatternPainter(widget.dotColor, dots, radii),
          ),

          // Nội dung text
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 70),
              ShaderMask(
                shaderCallback: (Rect bounds) {
                  return const LinearGradient(
                    colors: [
                      Color(0xffe0c770),
                      Color(0xffb8923a),
                      Color(0xffe0c770),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ).createShader(bounds);
                },
                child: Text(
                  widget.title,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: widget.textColor,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                widget.subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: widget.textColor.withOpacity(0.9),
                  letterSpacing: 1.1,
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 18),
                child: ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [Colors.black26, Colors.white24],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ).createShader(bounds),
                  blendMode: BlendMode.overlay,
                  child: Text(
                    widget.embossText,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black.withOpacity(0.25),
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class DotPatternPainter extends CustomPainter {
  final Color color;
  final List<Offset> dots;
  final List<double> radii;

  DotPatternPainter(this.color, this.dots, this.radii);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color.withOpacity(0.8);

    for (int i = 0; i < dots.length; i++) {
      canvas.drawCircle(dots[i], radii[i], paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}


class LeatherTexturePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withOpacity(0.03)
      ..strokeWidth = 0.5;
    final rand = Random();
    for (int i = 0; i < 800; i++) {
      final dx = rand.nextDouble() * size.width;
      final dy = rand.nextDouble() * size.height;
      canvas.drawCircle(Offset(dx, dy), 0.4, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}