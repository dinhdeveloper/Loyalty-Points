import 'package:accumulate_points/assets/assets.dart';
import 'package:accumulate_points/screen/barcode_scanner_screen.dart';
import 'package:accumulate_points/screen/history_screen.dart';
import 'package:accumulate_points/screen/home_screen.dart';
import 'package:accumulate_points/screen/menu_screen.dart';
import 'package:accumulate_points/screen/profile_screen.dart';
import 'package:accumulate_points/screen/search_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'bottom_bar_nav.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int index = 2;
  Key homeKey = UniqueKey();

  @override
  Widget build(BuildContext context) {
    final screens = [
      const MenuScreen(),
      const SearchScreen(),
      HomeScreen(key: homeKey),
      BarcodeScannerScreen(),
      ProfileScreen(),
    ];

    return Container(
      // decoration: BoxDecoration(
      //   image: DecorationImage(
      //     image: CachedNetworkImageProvider(
      //       'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=1200',
      //     ),
      //     fit: BoxFit.cover,
      //   ),
      // ),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(Assets.imgBG), // dùng asset
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        extendBody: true,
        resizeToAvoidBottomInset: true,
        backgroundColor: Colors.transparent,
        body: screens[index],
        bottomNavigationBar: bottomNavigation(
          position: index,
          onItemTapped: _onItemTapped,
        ),
      ),
    );
  }

  void _onItemTapped(int position) {
    if (position == index) {
      // Nếu bấm lại vào Home thì refresh
      if (position == 2) {
        setState(() {
          homeKey = UniqueKey(); // đổi key để rebuild lại HomeScreen
        });
      }
    } else {
      setState(() {
        index = position;
      });
    }
  }
}

