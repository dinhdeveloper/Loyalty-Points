import 'dart:ui';

import 'package:accumulate_points/assets/colors.dart';
import 'package:accumulate_points/shareds/button_action.dart';
import 'package:flutter/material.dart';
import 'package:accumulate_points/assets/assets.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  final List<Map<String, dynamic>> menuItems = const [
    {"title": "Sách Mới", "icon": Icons.new_releases, "color": Color(0xFF4facfe)},
    {"title": "Bán Chạy", "icon": Icons.trending_up, "color": Color(0xFF00f2fe)},
    {"title": "Khuyến Mãi", "icon": Icons.local_offer, "color": Color(0xFF667eea)},
    {"title": "Thể Loại", "icon": Icons.category, "color": Color(0xFF764ba2)},
    {"title": "Tác Giả", "icon": Icons.person, "color": Color(0xFFf093fb)},
    {"title": "Yêu Thích", "icon": Icons.favorite, "color": Color(0xFFf5576c)},
    {"title": "Lịch Sử", "icon": Icons.history, "color": Color(0xfff1a502)},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 60),
          //Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'BookStore Menu',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.colorText, fontFamily: Assets.SfProMedium),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'Khám phá thế giới sách',
              style: TextStyle(fontSize: 14, color: AppColors.colorText.withOpacity(0.7), fontFamily: Assets.SfProRegular),
            ),
          ),
          // Grid Menu Items
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 1.0,
              ),
              itemCount: menuItems.length,
              itemBuilder: (context, index) {
                return _buildMenuItem(context, menuItems[index]['title'], menuItems[index]['icon'], menuItems[index]['color'], index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, IconData icon, Color color, int index) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 600 + (index * 100)),
      tween: Tween<double>(begin: 0.0, end: 1.0),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        // Sửa: Đảm bảo opacity không vượt quá 1.0
        final clampedValue = value.clamp(0.0, 1.0);
        return Transform.scale(
          scale: clampedValue,
          child: Opacity(
            opacity: clampedValue, // Sử dụng giá trị đã clamp
            child: child,
          ),
        );
      },
      child: GestureDetector(
        onTap: () {
          // Xử lý khi nhấn vào item
          _handleMenuItemTap(context, title);
        },
        child: CommonGlass(
          radius: 10, blur: 10,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon với background circle
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: color.withOpacity(0.6), shape: BoxShape.circle),
                child: Icon(icon, size: 30, color: AppColors.colorText),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.colorText, fontFamily: Assets.SfProMedium),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleMenuItemTap(BuildContext context, String title) {
    // Hiển thị snackbar thông báo
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Đã chọn: $title'),
        duration: const Duration(milliseconds: 800),
        backgroundColor: Colors.black, // White với 20% opacity
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );

    // Xử lý navigation tùy theo item
    switch (title) {
      case 'Sách Mới':
        // Navigator.push(context, MaterialPageRoute(builder: (_) => NewBooksScreen()));
        break;
      case 'Bán Chạy':
        // Navigator.push(context, MaterialPageRoute(builder: (_) => BestsellersScreen()));
        break;
      case 'Khuyến Mãi':
        // Navigator.push(context, MaterialPageRoute(builder: (_) => PromotionsScreen()));
        break;
      case 'Thể Loại':
        // Navigator.push(context, MaterialPageRoute(builder: (_) => CategoriesScreen()));
        break;
      case 'Tác Giả':
        // Navigator.push(context, MaterialPageRoute(builder: (_) => AuthorsScreen()));
        break;
      case 'Yêu Thích':
        // Navigator.push(context, MaterialPageRoute(builder: (_) => FavoritesScreen()));
        break;
      case 'Đơn Hàng':
        // Navigator.push(context, MaterialPageRoute(builder: (_) => OrdersScreen()));
        break;
      case 'Tài Khoản':
        // Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileScreen()));
        break;
    }
  }
}
