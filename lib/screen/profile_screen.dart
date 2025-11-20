import 'dart:ui';

import 'package:accumulate_points/assets/colors.dart';
import 'package:accumulate_points/shareds/button_action.dart';
import 'package:flutter/material.dart';
import 'package:accumulate_points/assets/assets.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool isLogin = true;
  final List<Map<String, String>> statsItems = [
    {"label": "Số lượng đơn hàng", "value": "100"},
    {"label": "Tổng chi tiêu", "value": "5,000,000đ"},
    {"label": "Điểm tích lũy", "value": "1,250"},
    {"label": "Hạng thành viên", "value": "Vàng"},
    {"label": "Số sản phẩm yêu thích", "value": "23"},
    {"label": "Thời gian thành viên", "value": "2 năm"},
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          isLogin
              ? CommonGlass(
                  blur: 15,
                  width: MediaQuery.of(context).size.width - 50,
                  height: MediaQuery.of(context).size.width + 90,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min, // <--- cực kỳ quan trọng
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        AnimatedProfileAvatar(controller: _controller),
                        AnimatedProfileText(text: "TRAN CANH DINH", controller: _controller, delay: 300),
                        const SizedBox(height: 10),
                        ...statsItems.asMap().entries.map(
                          (entry) => AnimatedStatItem(
                            item: entry.value,
                            index: entry.key,
                            totalItems: statsItems.length,
                            controller: _controller,
                            delay: 600 + (entry.key * 150),
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                )
              : CommonGlass(
                  blur: 15,
                  width: MediaQuery.of(context).size.width - 50,
                  height: MediaQuery.of(context).size.width + 90,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Image.asset(Assets.imgBackground2, fit: BoxFit.cover),
                    ),
                  ),
                ),

          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  isLogin = !isLogin;
                });
              },
              child: CommonGlass(
                radius: 10,
                width: 120,
                height: 55,
                colorBlur: Colors.white.withOpacity(0.1),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(isLogin ? Icons.logout : Icons.login, color: Color(0xFF0B49E4)),
                    Text(isLogin ? "Đăng xuất" : "Đăng nhập", style: TextStyle(color: Color(0xFF0B49E4))),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

// Widget cho avatar với animation
class AnimatedProfileAvatar extends StatelessWidget {
  final AnimationController controller;

  const AnimatedProfileAvatar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        // Sửa: Sử dụng Tween để đảm bảo giá trị trong khoảng 0-1
        final scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.0, 0.4, curve: Curves.elasticOut),
          ),
        );

        final opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
          ),
        );

        return Transform.scale(
          scale: scaleAnimation.value,
          child: Opacity(
            opacity: opacityAnimation.value.clamp(0.0, 1.0), // Đảm bảo opacity trong khoảng 0-1
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: CircleAvatar(radius: 40, backgroundColor: Colors.blue, backgroundImage: const AssetImage(Assets.img_person)),
            ),
          ),
        );
      },
    );
  }
}

// Widget cho text với animation
class AnimatedProfileText extends StatelessWidget {
  final String text;
  final AnimationController controller;
  final int delay;

  const AnimatedProfileText({super.key, required this.text, required this.controller, required this.delay});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final start = delay / 2000;
        final end = (delay + 600) / 2000;

        // Sửa: Sử dụng Tween để đảm bảo giá trị trong khoảng 0-1
        final opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(
            parent: controller,
            curve: Interval(start.clamp(0.0, 1.0), end.clamp(0.0, 1.0), curve: Curves.easeOutCubic),
          ),
        );

        final translateAnimation = Tween<double>(begin: 20.0, end: 0.0).animate(
          CurvedAnimation(
            parent: controller,
            curve: Interval(start.clamp(0.0, 1.0), end.clamp(0.0, 1.0), curve: Curves.easeOutCubic),
          ),
        );

        return Opacity(
          opacity: opacityAnimation.value.clamp(0.0, 1.0), // Đảm bảo opacity trong khoảng 0-1
          child: Transform.translate(
            offset: Offset(0, translateAnimation.value),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                text,
                style: const TextStyle(
                  color: AppColors.colorText,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  shadows: [Shadow(color: Colors.black26, offset: Offset(0, 1), blurRadius: 2)],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// Widget cho stat item với animation
class AnimatedStatItem extends StatelessWidget {
  final Map<String, String> item;
  final int index;
  final int totalItems;
  final AnimationController controller;
  final int delay;

  const AnimatedStatItem({
    super.key,
    required this.item,
    required this.index,
    required this.totalItems,
    required this.controller,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final start = delay / 2000;
        final end = (delay + 500) / 2000;

        // Sửa: Sử dụng Tween để đảm bảo giá trị trong khoảng 0-1
        final opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(
            parent: controller,
            curve: Interval(start.clamp(0.0, 1.0), end.clamp(0.0, 1.0), curve: Curves.easeOutQuart),
          ),
        );

        final translateAnimation = Tween<double>(begin: 30.0, end: 0.0).animate(
          CurvedAnimation(
            parent: controller,
            curve: Interval(start.clamp(0.0, 1.0), end.clamp(0.0, 1.0), curve: Curves.easeOutQuart),
          ),
        );

        return Opacity(
          opacity: opacityAnimation.value.clamp(0.0, 1.0), // Đảm bảo opacity trong khoảng 0-1
          child: Transform.translate(offset: Offset(translateAnimation.value, 0), child: _buildStatItem(context)),
        );
      },
    );
  }

  Widget _buildStatItem(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                item["label"]!,
                style: TextStyle(
                  color: AppColors.colorText,
                  fontSize: 14,
                  fontFamily: Assets.SfProRegular,
                  // shadows: [
                  //   Shadow(
                  //     color: Colors.black26,
                  //     offset: Offset(0, 1),
                  //     blurRadius: 1,
                  //   ),
                  // ],
                ),
              ),
              Text(
                item["value"]!,
                style: TextStyle(
                  color: AppColors.colorText,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  fontFamily: Assets.SfProLight,
                  // shadows: [
                  //   Shadow(
                  //     color: Colors.black26,
                  //     offset: Offset(0, 1),
                  //     blurRadius: 1,
                  //   ),
                  // ],
                ),
              ),
            ],
          ),
          if (index < totalItems - 1) const SizedBox(height: 15),
          if (index < totalItems - 1)
            Container(color: AppColors.colorText.withAlpha(100), height: 0.5, width: MediaQuery.of(context).size.width - 80),
        ],
      ),
    );
  }
}
