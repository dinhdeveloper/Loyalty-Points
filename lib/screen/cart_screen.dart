import 'dart:ui';

import 'package:accumulate_points/assets/colors.dart';
import 'package:accumulate_points/screen/detail_widgets/app_bar_detail.dart';
import 'package:accumulate_points/shareds/button_action.dart';
import 'package:flutter/material.dart';
import 'package:accumulate_points/assets/assets.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final List<Map<String, dynamic>> cartItems = [
    {"id": "1", "title": "Nhà Giả Kim", "author": "Paulo Coelho", "price": 89000, "quantity": 1, "category": "Tiểu thuyết", "rating": 4.8},
    {"id": "2", "title": "Đắc Nhân Tâm", "author": "Dale Carnegie", "price": 75000, "quantity": 2, "category": "Kỹ năng", "rating": 4.6},
    {
      "id": "3",
      "title": "Tuổi Trẻ Đáng Giá Bao Nhiêu",
      "author": "Rosie Nguyễn",
      "price": 68000,
      "quantity": 1,
      "category": "Self-help",
      "rating": 4.7,
    },
    {
      "id": "4",
      "title": "Tuổi Trẻ Đáng Giá Bao Nhiêu",
      "author": "Rosie Nguyễn",
      "price": 68000,
      "quantity": 1,
      "category": "Self-help",
      "rating": 4.7,
    },
    {
      "id": "5",
      "title": "Tuổi Trẻ Đáng Giá Bao Nhiêu",
      "author": "Rosie Nguyễn",
      "price": 68000,
      "quantity": 1,
      "category": "Self-help",
      "rating": 4.7,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final totalAmount = _calculateTotal();
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(Assets.imgBG), fit: BoxFit.cover),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            appbarDetail(context, title: "Cart Product", isShowCart: false),

            // List cart items
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: cartItems.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) => _buildCartItem(cartItems[index], index),
                ),
              ),
            ),

            // ORDER SUMMARY
            // Container(
            //   margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            //   child: CommonGlassCardLight(
            //     child: Padding(
            //       padding: const EdgeInsets.all(15.0),
            //       child: Column(
            //         children: [
            //           _buildSummaryRow("Tạm tính", "${_formatPrice(totalAmount)}đ"),
            //           _buildSummaryRow("Phí vận chuyển", "15.000đ"),
            //           _buildSummaryRow("Giảm giá", "-10.000đ"),
            //           const SizedBox(height: 12),
            //           Divider(color: Colors.white.withOpacity(0.4)),
            //           const SizedBox(height: 12),
            //           _buildSummaryRow("Tổng cộng", "${_formatPrice(totalAmount + 15000 - 10000)}đ", isTotal: true),
            //         ],
            //       ),
            //     ),
            //   ),
            // ),

            // CHECKOUT BUTTON
            Padding(
              padding: const EdgeInsets.only(bottom: 10,left: 20,right: 20),
              child: CommonGlass(
                colorBlur: Colors.blueAccent,
                  paddingChild: 20,
                  height: 60,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.shopping_bag_outlined, color: AppColors.colorText.withOpacity(0.8), size: 20),
                      const SizedBox(width: 10),
                      Text(
                        'THANH TOÁN',
                        style: TextStyle(fontSize: 16, fontFamily: Assets.SfProMedium, color: AppColors.colorText),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '${_formatPrice(totalAmount + 15000 - 10000)}đ',
                        style: TextStyle(fontSize: 16, fontFamily: Assets.SfProMedium, color: AppColors.colorText),
                      ),
                    ],
                  ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // ----------------------
  // CART ITEM
  Widget _buildCartItem(Map<String, dynamic> item, int index) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 500 + (index * 100)),
      tween: Tween<double>(begin: 0.0, end: 1.0),
      curve: Curves.easeOutQuart,
      builder: (context, value, child) {
        final clamped = value.clamp(0.0, 1.0);
        return Opacity(
          opacity: clamped,
          child: Transform.translate(offset: Offset((1 - clamped) * 30, 0), child: child),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: CommonGlass(
          width: MediaQuery.of(context).size.width,
          height: 145,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              children: [
                // Book Thumbnail
                Container(width: 60, height: 80,
                  decoration: BoxDecoration(color: Colors.brown.shade300, borderRadius: BorderRadius.circular(10)),
                  child: Center(
                    child: Text(
                      item['title'][0],
                      style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // Book info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title'],
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.colorText, fontFamily: Assets.SfProMedium),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item['author'],
                        style: TextStyle(fontSize: 14, color: AppColors.colorText.withOpacity(0.8), fontFamily: Assets.SfProRegular),
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(color: Colors.blue.withOpacity(0.9), borderRadius: BorderRadius.circular(6)),
                            child: Text(
                              item['category'],
                              style: TextStyle(fontSize: 11, color: Colors.white, fontFamily: Assets.SfProRegular),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 14),
                              const SizedBox(width: 2),
                              Text(
                                item['rating'].toString(),
                                style: TextStyle(fontSize: 12, color: AppColors.colorText.withOpacity(0.8), fontFamily: Assets.SfProRegular),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${_formatPrice(item['price'])}đ',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.colorText, fontFamily: Assets.SfProMedium),
                          ),
                          // Quantity Controls
                          CommonGlass(
                            width: 120,
                            height: 40,
                            blur: 20,
                            colorBlur: Colors.white10,
                            child: Row(
                              children: [
                                IconButton(
                                  onPressed: () => _decreaseQuantity(item['id']),
                                  icon: Icon(Icons.remove, size: 16, color: AppColors.colorText.withOpacity(0.7)),
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(minWidth: 20),
                                ),
                                SizedBox(
                                  width: 20,
                                  child: Center(
                                    child: Text(
                                      item['quantity'].toString(),
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.colorText,
                                        fontFamily: Assets.SfProMedium,
                                      ),
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => _increaseQuantity(item['id']),
                                  icon: Icon(Icons.add, size: 16, color: AppColors.colorText.withOpacity(0.7)),
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(minWidth: 20),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ----------------------
  // ORDER SUMMARY ROW
  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: AppColors.colorText,
              fontFamily: isTotal ? Assets.SfProMedium : Assets.SfProRegular,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.blue : AppColors.colorText,
              fontFamily: isTotal ? Assets.SfProMedium : Assets.SfProRegular,
            ),
          ),
        ],
      ),
    );
  }

  // ----------------------
  int _calculateTotal() {
    int total = 0;
    for (var item in cartItems) {
      total += (item["price"] as int) * (item["quantity"] as int);
    }
    return total;
  }

  String _formatPrice(int price) {
    return price.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.');
  }

  void _increaseQuantity(String itemId) {
    setState(() {
      final item = cartItems.firstWhere((e) => e["id"] == itemId);
      item["quantity"] += 1;
    });
  }

  void _decreaseQuantity(String itemId) {
    setState(() {
      final item = cartItems.firstWhere((e) => e["id"] == itemId);
      if (item["quantity"] > 1) item["quantity"] -= 1;
    });
  }

  void _removeItem(String itemId) {
    setState(() {
      cartItems.removeWhere((e) => e["id"] == itemId);
    });
  }

  void _proceedToCheckout(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Chuyển đến trang thanh toán...'),
        duration: Duration(milliseconds: 1500),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
      ),
    );
  }
}
