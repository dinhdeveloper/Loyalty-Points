import 'dart:ui';

import 'package:accumulate_points/assets/colors.dart';
import 'package:accumulate_points/shareds/common_glass_container.dart';
import 'package:flutter/material.dart';

import '../assets/assets.dart' show Assets;
import '../shareds/button_action.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  final List<Map<String, dynamic>> recentSearches = const [
    {"query": "Turkish Coffee", "count": "128"},
    {"query": "Vietnamese Coffee", "count": "56"},
    {"query": "Irish Coffee", "count": "89"},
  ];

  final List<Map<String, dynamic>> popularCategories = const [
    {"name": "Espresso", "books": "1.2K"},
    {"name": "Americano", "books": "890"},
    {"name": "Cappuccino", "books": "2.1K"},
    {"name": "Latte", "books": "456"},
    {"name": "Flat White", "books": "678"},
    {"name": "Macchiato", "books": "543"},
    {"name": "Affogato", "books": "124"},
    {"name": "Cortado", "books": "256"},
    {"name": "Ristretto", "books": "574"},
    {"name": "Iced Coffee", "books": "232"},
    {"name": "Cold Brew", "books": "501"},
    {"name": "Frappé", "books": "245"},
    {"name": "Doppio", "books": "987"},
    {"name": "Mocha", "books": "122"},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          const SizedBox(height: 40),

          // Search Box với liquid glass
          _buildSearchBox(context),

          const SizedBox(height: 20),

          // Recent Searches
          _buildRecentSearches(context),

          const SizedBox(height: 20),

          // Popular Categories
          _buildPopularCategories(),
        ],
      ),
    );
  }

  Widget _buildSearchBox(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 800),
      tween: Tween<double>(begin: 0.0, end: 1.0),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        final clampedValue = value.clamp(0.0, 1.0);
        return Transform.scale(
          scale: clampedValue,
          child: Opacity(opacity: clampedValue, child: child),
        );
      },
      child: CommonGlass(
        height: 54,
        radius: 27,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.search, color: AppColors.colorText.withOpacity(0.7), size: 20),
              const SizedBox(width: 15),
              Expanded(
                child: TextField(
                  style: TextStyle(color: AppColors.colorText, fontSize: 15, fontFamily: Assets.SfProRegular),
                  decoration: InputDecoration(
                    hintText: 'Search coffee...',
                    hintStyle: TextStyle(color: AppColors.colorText.withOpacity(0.8), fontFamily: Assets.SfProRegular),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  cursorColor: AppColors.colorText,
                ),
              ),
              GestureDetector(
                onTap: () {
                  // Xử lý filter
                  _showFilterOptions(context);
                },
                child: CommonGlass(
                    blur: 20, width: 30,height: 30,radius: 15,
                    child: Icon(Icons.tune, color: AppColors.colorText.withOpacity(0.7), size: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentSearches(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            'Recent search history',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.colorText, fontFamily: Assets.SfProMedium),
          ),
        ),
        const SizedBox(height: 15),
        ...recentSearches.asMap().entries.map((entry) => _buildRecentSearchItem(context, entry.value, entry.key)),
      ],
    );
  }

  Widget _buildRecentSearchItem(BuildContext context, Map<String, dynamic> search, int index) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 600 + (index * 100)),
      tween: Tween<double>(begin: 0.0, end: 1.0),
      curve: Curves.easeOutQuart,
      builder: (context, value, child) {
        final clampedValue = value.clamp(0.0, 1.0);
        return Opacity(
          opacity: clampedValue,
          child: Transform.translate(offset: Offset((1 - clampedValue) * 30, 0), child: child),
        );
      },
      child: GestureDetector(
        onTap: () {
          // Xử lý khi chọn recent search
          _handleRecentSearchTap(search['query']);
        },
        child: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: CommonGlass(
            radius: 10, blur: 15,
            width: MediaQuery.of(context).size.width,
            height: 60,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Row(
                children: [
                  Icon(Icons.history, color: AppColors.colorText.withOpacity(0.9), size: 18),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      search['query'],
                      style: TextStyle(color: AppColors.colorText, fontSize: 14, fontFamily: Assets.SfProRegular),
                    ),
                  ),
                  CommonGlass(
                    radius: 20, blur: 10, width: 45,height: 28,
                    child: Text(
                      '${search['count']}+',
                      style: TextStyle(color: AppColors.colorText.withOpacity(0.9), fontSize: 12, fontFamily: Assets.SfProRegular),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPopularCategories() {
    return Flexible(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 10,right: 10,bottom: 5),
            child: Text(
              'Trending genres',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.colorText, fontFamily: Assets.SfProMedium),
            ),
          ),
          Flexible(
            child: GridView.builder(
              padding: const EdgeInsets.only(top: 15,bottom: 100),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 3.0,
              ),
              itemCount: popularCategories.length,
              itemBuilder: (context, index) {
                return _buildCategoryItem(popularCategories[index], index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(Map<String, dynamic> category, int index) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 700 + (index * 100)),
      tween: Tween<double>(begin: 0.0, end: 1.0),
      curve: Curves.easeOutBack,
      builder: (context, value, child) {
        final clampedValue = value.clamp(0.0, 1.0);
        return Transform.scale(
          scale: clampedValue,
          child: Opacity(opacity: clampedValue, child: child),
        );
      },
      child: GestureDetector(
        onTap: () {
          _handleCategoryTap(category['name']);
        },
        child: CommonGlass(
          blur: 15,
          colorBlur: Colors.white.withOpacity(0.1),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    category['name'],
                    style: TextStyle(color: AppColors.colorText, fontSize: 14, fontWeight: FontWeight.w600, fontFamily: Assets.SfProMedium),
                  ),
                  CommonGlass(
                    blur: 25, width: 40,height: 25,radius: 20,
                    child: Text(
                      category['books'],
                      style: TextStyle(color: AppColors.colorText, fontSize: 10, fontFamily: Assets.SfProRegular),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showFilterOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return CommonGlass(
          radius: 25,
          blur: 20,
          paddingChild: 20,
          colorBlur: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Bộ lọc tìm kiếm',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black, fontFamily: Assets.SfProMedium),
              ),
              const SizedBox(height: 20),
              // Thêm các option filter ở đây
              _buildFilterOption('Thể loại', Icons.category),
              _buildFilterOption('Tác giả', Icons.person),
              _buildFilterOption('Năm xuất bản', Icons.calendar_today),
              _buildFilterOption('Giá tiền', Icons.attach_money),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF1E90FF),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: Text('Áp dụng bộ lọc', style: TextStyle(fontFamily: Assets.SfProMedium)),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterOption(String title, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(color: Colors.black.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Icon(icon, color: Colors.black.withOpacity(0.7), size: 20),
          const SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(color: Colors.black, fontSize: 16, fontFamily: Assets.SfProRegular),
          ),
          const Spacer(),
          Icon(Icons.arrow_forward_ios, color: Colors.black.withOpacity(0.5), size: 16),
        ],
      ),
    );
  }

  void _handleRecentSearchTap(String query) {
    // Xử lý khi chọn recent search
    print('Selected search: $query');
  }

  void _handleCategoryTap(String category) {
    // Xử lý khi chọn category
    print('Selected category: $category');
  }
}
