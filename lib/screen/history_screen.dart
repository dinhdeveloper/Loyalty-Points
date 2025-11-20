import 'dart:ui';

import 'package:accumulate_points/assets/colors.dart';
import 'package:accumulate_points/shareds/common_glass_container.dart';
import 'package:flutter/material.dart';
import 'package:accumulate_points/assets/assets.dart';

class HistoryScreen extends StatelessWidget {
  HistoryScreen({super.key});

  final List<Map<String, dynamic>> orders = [
    {
      "id": "#ORD001",
      "date": "15/11/2024",
      "status": "Hoàn thành",
      "total": "450.000đ",
      "items": "3 sản phẩm",
      "statusColor": Color(0xFF4ecdc4),
    },
    {
      "id": "#ORD002",
      "date": "12/11/2024",
      "status": "Đang giao",
      "total": "320.000đ",
      "items": "2 sản phẩm",
      "statusColor": Color(0xFFFFA726),
    },
    {
      "id": "#ORD003",
      "date": "08/11/2024",
      "status": "Đã hủy",
      "total": "280.000đ",
      "items": "1 sản phẩm",
      "statusColor": Color(0xFFf5576c),
    },
    {
      "id": "#ORD004",
      "date": "02/11/2024",
      "status": "Hoàn thành",
      "total": "620.000đ",
      "items": "4 sản phẩm",
      "statusColor": Color(0xFF4ecdc4),
    },
    {
      "id": "#ORD005",
      "date": "28/10/2024",
      "status": "Hoàn thành",
      "total": "190.000đ",
      "items": "1 sản phẩm",
      "statusColor": Color(0xFF4ecdc4),
    },
    {
      "id": "#ORD006",
      "date": "25/10/2024",
      "status": "Đang xử lý",
      "total": "550.000đ",
      "items": "3 sản phẩm",
      "statusColor": Color(0xFFf093fb),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 50),

            // Header
            _buildHeader(),

            const SizedBox(height: 30),

            // Stats Summary
            _buildStatsSummary(context),

            const SizedBox(height: 30),

            // Filter Bar
            _buildFilterBar(),

            const SizedBox(height: 25),

            // Orders List
            _buildOrdersList(context),
          ],
        ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Lịch Sử Đơn Hàng',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.colorText,
              fontFamily: Assets.SfProMedium,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Theo dõi và quản lý đơn hàng của bạn',
            style: TextStyle(
              fontSize: 16,
              color: AppColors.colorText.withOpacity(0.8),
              fontFamily: Assets.SfProRegular,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSummary(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 800),
      tween: Tween<double>(begin: 0.0, end: 1.0),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        final clampedValue = value.clamp(0.0, 1.0);
        return Transform.scale(
          scale: clampedValue,
          child: Opacity(
            opacity: clampedValue,
            child: child,
          ),
        );
      },
      child: CommonGlassContainer(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem("10", "Tổng đơn", Icons.shopping_bag, const Color(0xFF6A5AE0)),
            _buildStatItem("4", "Hoàn thành", Icons.check_circle, const Color(0xFF4ecdc4)),
            _buildStatItem("10", "Đang giao", Icons.local_shipping, const Color(0xFFFFA726)),
            _buildStatItem("5", "Đang xử lý", Icons.autorenew, const Color(0xFFf093fb)),
            _buildStatItem("2", "Đã hủy", Icons.cancel, const Color(0xFFf5576c)),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String count, String label, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: color,
            size: 20,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          count,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
            fontFamily: Assets.SfProMedium,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.colorText.withOpacity(0.7),
            fontFamily: Assets.SfProRegular,
          ),
        ),
      ],
    );
  }

  Widget _buildFilterBar() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildFilterChip("Tất cả", true),
          const SizedBox(width: 10),
          _buildFilterChip("Đang xử lý", false),
          const SizedBox(width: 10),
          _buildFilterChip("Đang giao", false),
          const SizedBox(width: 10),
          _buildFilterChip("Hoàn thành", false),
          const SizedBox(width: 10),
          _buildFilterChip("Đã hủy", false),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 7),
      decoration: BoxDecoration(
        color: isSelected ? Colors.black.withOpacity(0.07) : Colors.transparent,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: AppColors.colorText.withOpacity(0.3),
          width: 1.0,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: AppColors.colorText,
          fontSize: 14,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          fontFamily: Assets.SfProRegular,
        ),
      ),
    );
  }

  Widget _buildOrdersList(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          return _buildOrderItem(context, orders[index], index);
        },
      ),
    );
  }

  Widget _buildOrderItem(BuildContext context, Map<String, dynamic> order, int index) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 600 + (index * 100)),
      tween: Tween<double>(begin: 0.0, end: 1.0),
      curve: Curves.easeOutQuart,
      builder: (context, value, child) {
        final clampedValue = value.clamp(0.0, 1.0);
        return Opacity(
          opacity: clampedValue,
          child: Transform.translate(
            offset: Offset((1 - clampedValue) * 30, 0),
            child: child,
          ),
        );
      },
      child: GestureDetector(
        onTap: () {
          _showOrderDetails(context, order);
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 15),
          child: CommonGlassContainer(
            child: Column(
              children: [
                // Order Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order["id"],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.colorText,
                            fontFamily: Assets.SfProMedium,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          order["date"],
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.colorText.withOpacity(0.7),
                            fontFamily: Assets.SfProRegular,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: order["statusColor"].withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: order["statusColor"].withOpacity(0.4),
                          width: 1.0,
                        ),
                      ),
                      child: Text(
                        order["status"],
                        style: TextStyle(
                          fontSize: 12,
                          color: order["statusColor"],
                          fontWeight: FontWeight.w600,
                          fontFamily: Assets.SfProMedium,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                // Order Details
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.inventory_2,
                          color: AppColors.colorText.withOpacity(0.6),
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          order["items"],
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.colorText.withOpacity(0.8),
                            fontFamily: Assets.SfProRegular,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      order["total"],
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.colorText,
                        fontFamily: Assets.SfProMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: _buildActionButton(
                          context,
                          "Chi tiết",
                          Icons.visibility,
                              () {
                            _showOrderDetails(context, order);
                          }
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildActionButton(
                          context,
                          "Mua lại",
                          Icons.shopping_cart,
                              () {
                            _reorderItems(context, order);
                          }
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, String text, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.07),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: AppColors.colorText.withOpacity(0.8),
              size: 16,
            ),
            const SizedBox(width: 6),
            Text(
              text,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.colorText.withOpacity(0.8),
                fontFamily: Assets.SfProRegular,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showOrderDetails(BuildContext context, Map<String, dynamic> order) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
                border: Border.all(
                  color: const Color(0x26FFFFFF),
                  width: 1.0,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Chi tiết đơn hàng',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontFamily: Assets.SfProMedium,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(Icons.close, color: Colors.black.withOpacity(0.7)),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Order Info
                  _buildDetailItem("Mã đơn hàng", order["id"]),
                  _buildDetailItem("Ngày đặt", order["date"]),
                  _buildDetailItem("Trạng thái", order["status"]),
                  _buildDetailItem("Số lượng", order["items"]),
                  _buildDetailItem("Tổng tiền", order["total"]),

                  const SizedBox(height: 30),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            _reorderItems(context, order);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                          ),
                          child: Text(
                            'Mua lại',
                            style: TextStyle(
                              fontFamily: Assets.SfProMedium,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            _contactSupport(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF1E90FF),
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                          ),
                          child: Text(
                            'Hỗ trợ',
                            style: TextStyle(
                              fontFamily: Assets.SfProMedium,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.black.withOpacity(0.8),
              fontSize: 14,
              fontFamily: Assets.SfProRegular,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              fontFamily: Assets.SfProMedium,
            ),
          ),
        ],
      ),
    );
  }

  void _reorderItems(BuildContext context, Map<String, dynamic> order) {
    // Xử lý mua lại
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Đã thêm đơn hàng ${order["id"]} vào giỏ hàng'),
        duration: const Duration(milliseconds: 1500),
        backgroundColor: Colors.black,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  void _contactSupport(BuildContext context) {
    // Xử lý liên hệ hỗ trợ
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Đang kết nối với hỗ trợ...'),
        duration: const Duration(milliseconds: 1500),
        backgroundColor: Colors.black,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}