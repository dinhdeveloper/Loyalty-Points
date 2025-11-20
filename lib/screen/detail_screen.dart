import 'package:accumulate_points/screen/widgets/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:accumulate_points/screen/detail_widgets/app_bar_detail.dart';
import '../assets/assets.dart' show Assets;
import 'detail_widgets/footer_detail.dart';
import 'detail_widgets/notebook_card.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> with SingleTickerProviderStateMixin {
  Color _blueNotebookColor = const Color(0xff213247);
  late AnimationController _animationController;

  // Animations for different sections
  late Animation<Offset> _titleSlideAnimation;
  late Animation<Offset> _subtitleSlideAnimation;
  late Animation<Offset> _notebookSlideAnimation;
  late Animation<Offset> _colorSectionSlideAnimation;
  late Animation<Offset> _footerSlideAnimation;

  late Animation<double> _titleFadeAnimation;
  late Animation<double> _subtitleFadeAnimation;
  late Animation<double> _notebookFadeAnimation;
  late Animation<double> _colorSectionFadeAnimation;
  late Animation<double> _footerFadeAnimation;

  // Additional animations for more fluid movement
  late Animation<double> _titleScaleAnimation;
  late Animation<double> _notebookScaleAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    // More fluid slide animations with overlapping intervals
    _titleSlideAnimation = Tween<Offset>(
      begin: const Offset(-0.5, 0), // Start slightly left
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.4, curve: Curves.easeOutQuart),
    ));

    _subtitleSlideAnimation = Tween<Offset>(
      begin: const Offset(-0.3, 0), // Less offset for smoother flow
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 0.5, curve: Curves.easeOutQuart),
    ));

    _notebookSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.8), // From bottom
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.4, 0.8, curve: Curves.easeOutBack),
    ));

    _colorSectionSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3), // From slightly below
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.6, 0.9, curve: Curves.easeOutCubic),
    ));

    _footerSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5), // From bottom
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.7, 1.0, curve: Curves.easeOutCubic),
    ));

    // Fade animations with smoother curves
    _titleFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.4, curve: Curves.easeInOut),
    ));

    _subtitleFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 0.5, curve: Curves.easeInOut),
    ));

    _notebookFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.4, 0.8, curve: Curves.easeInOut),
    ));

    _colorSectionFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.6, 0.9, curve: Curves.easeInOut),
    ));

    _footerFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.7, 1.0, curve: Curves.easeInOut),
    ));

    // Scale animations for more dynamic movement
    _titleScaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.4, curve: Curves.elasticOut),
    ));

    _notebookScaleAnimation = Tween<double>(
      begin: 0.9,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.4, 0.8, curve: Curves.elasticOut),
    ));

    // Start animation after build with a slight delay for better UX
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 300), () {
        _animationController.forward();
      });
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(decoration: BoxDecoration(image: DecorationImage(image: AssetImage(Assets.imgBG), fit: BoxFit.cover)), child: Scaffold(
        extendBody: true,
        backgroundColor: Colors.transparent,
        body: Column(mainAxisSize:MainAxisSize.min, children: [
          appbarDetail(context, title: "Detail Product", isShowCart: true),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 15,left: 15),
              child: SingleChildScrollView(
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Animated Title with scale
                      AnimatedBuilder(
                        animation: _animationController,
                        builder: (context, child) {
                          return Transform(
                            transform: Matrix4.identity()
                              ..translate(
                                _titleSlideAnimation.value.dx * size.width * 0.1,
                                _titleSlideAnimation.value.dy * size.height * 0.1,
                              )
                              ..scale(_titleScaleAnimation.value),
                            child: Opacity(
                              opacity: _titleFadeAnimation.value,
                              child: child,
                            ),
                          );
                        },
                        child: Text(
                          "Customize",
                          style: TextStyle(
                              fontFamily: Assets.SfProMedium,
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 25,),
                        ),
                      ),
                      const SizedBox(height: 5),

                      // Animated Subtitle
                      AnimatedBuilder(
                        animation: _animationController,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(
                              _subtitleSlideAnimation.value.dx * size.width * 0.1,
                              _subtitleSlideAnimation.value.dy * size.height * 0.1,
                            ),
                            child: Opacity(
                              opacity: _subtitleFadeAnimation.value,
                              child: child,
                            ),
                          );
                        },
                        child: Text(
                          "You's Notebooks here",
                          style: TextStyle(
                              fontFamily: Assets.SfProLight,
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                              fontSize: 21),
                        ),
                      ),
                      const SizedBox(height: 50),

                      // Animated NotebookStack with scale
                      AnimatedBuilder(
                        animation: _animationController,
                        builder: (context, child) {
                          return Transform(
                            transform: Matrix4.identity()
                              ..translate(
                                _notebookSlideAnimation.value.dx * size.width * 0.1,
                                _notebookSlideAnimation.value.dy * size.height * 0.1,
                              )
                              ..scale(_notebookScaleAnimation.value),
                            child: Opacity(
                              opacity: _notebookFadeAnimation.value,
                              child: child,
                            ),
                          );
                        },
                        child: Center(
                          child: NotebookStack(
                            blueColor: _blueNotebookColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 60),

                      // Animated Color Section
                      AnimatedBuilder(
                        animation: _animationController,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(
                              _colorSectionSlideAnimation.value.dx * size.width * 0.1,
                              _colorSectionSlideAnimation.value.dy * size.height * 0.1,
                            ),
                            child: Opacity(
                              opacity: _colorSectionFadeAnimation.value,
                              child: child,
                            ),
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Choose color:",
                              style: TextStyle(
                                  fontFamily: Assets.SfProRegular,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 18),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                _colorOption(const Color(0xff213247)),
                                _colorOption(const Color(0xFFB6D7C2)),
                                _colorOption(const Color(0xFF68C6ED)),
                                _colorOption(const Color(0xFFA881F3)),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Text(
                              "The animation now feels more like a natural flow rather than separate mechanical movements, with elements gently sliding, scaling, and fading in a coordinated dance rather than stiff sequential appearances.The animation now feels more like a natural flow rather than separate mechanical movements, with elements gently sliding, scaling, and fading in a coordinated dance rather than stiff sequential appearances.",
                              style: TextStyle(
                                  fontFamily: Assets.SfProLight,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Animated Footer
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(
                  _footerSlideAnimation.value.dx * size.width * 0.1,
                  _footerSlideAnimation.value.dy * size.height * 0.1,
                ),
                child: Opacity(
                  opacity: _footerFadeAnimation.value,
                  child: child,
                ),
              );
            },
            child: GestureDetector(
                onTap: (){
                  navigateToCart(context);
                },
                child: footerDetail(context)),
          ),
        ])
      ),
    );
  }

  Widget _colorOption(Color color) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _blueNotebookColor = color;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.black12),
        ),
      ),
    );
  }
}


/**
    return Scaffold(
    backgroundColor: const Color(0xFFE9F0FF),
    body: Stack(
    children: [
    Container(
    decoration: const BoxDecoration(
    gradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: AppColors.backgroundApp
    ),
    ),
    ),
    Align(
    alignment: Alignment.centerRight,
    child: Container(
    width: size.width * 0.9,
    height: size.height,
    decoration: const BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.only(
    topLeft: Radius.circular(40),
    bottomLeft: Radius.circular(40)),
    boxShadow: [
    BoxShadow(
    color: Colors.black12, blurRadius: 12, offset: Offset(40, 0))
    ],
    ),
    child: Column(
    children: [
    appbarDetail(context, title: "Notebooks"),
    Flexible(
    child: SingleChildScrollView(
    physics: NeverScrollableScrollPhysics(),
    child: IntrinsicHeight(
    child: Container(
    padding: const EdgeInsets.all(20),
    width: size.width,
    height: size.height,
    color: Colors.white,
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    // Animated Title with scale
    AnimatedBuilder(
    animation: _animationController,
    builder: (context, child) {
    return Transform(
    transform: Matrix4.identity()
    ..translate(
    _titleSlideAnimation.value.dx * size.width * 0.1,
    _titleSlideAnimation.value.dy * size.height * 0.1,
    )
    ..scale(_titleScaleAnimation.value),
    child: Opacity(
    opacity: _titleFadeAnimation.value,
    child: child,
    ),
    );
    },
    child: Text(
    "Customize",
    style: TextStyle(
    fontFamily: Assets.SfProMedium,
    color: Colors.black,
    fontWeight: FontWeight.w800,
    fontSize: 25),
    ),
    ),
    const SizedBox(height: 5),

    // Animated Subtitle
    AnimatedBuilder(
    animation: _animationController,
    builder: (context, child) {
    return Transform.translate(
    offset: Offset(
    _subtitleSlideAnimation.value.dx * size.width * 0.1,
    _subtitleSlideAnimation.value.dy * size.height * 0.1,
    ),
    child: Opacity(
    opacity: _subtitleFadeAnimation.value,
    child: child,
    ),
    );
    },
    child: Text(
    "You's Notebooks here",
    style: TextStyle(
    fontFamily: Assets.SfProLight,
    color: Colors.black,
    fontWeight: FontWeight.w400,
    fontSize: 21),
    ),
    ),
    const SizedBox(height: 50),

    // Animated NotebookStack with scale
    AnimatedBuilder(
    animation: _animationController,
    builder: (context, child) {
    return Transform(
    transform: Matrix4.identity()
    ..translate(
    _notebookSlideAnimation.value.dx * size.width * 0.1,
    _notebookSlideAnimation.value.dy * size.height * 0.1,
    )
    ..scale(_notebookScaleAnimation.value),
    child: Opacity(
    opacity: _notebookFadeAnimation.value,
    child: child,
    ),
    );
    },
    child: Center(
    child: NotebookStack(
    blueColor: _blueNotebookColor,
    ),
    ),
    ),
    const SizedBox(height: 60),

    // Animated Color Section
    AnimatedBuilder(
    animation: _animationController,
    builder: (context, child) {
    return Transform.translate(
    offset: Offset(
    _colorSectionSlideAnimation.value.dx * size.width * 0.1,
    _colorSectionSlideAnimation.value.dy * size.height * 0.1,
    ),
    child: Opacity(
    opacity: _colorSectionFadeAnimation.value,
    child: child,
    ),
    );
    },
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Text(
    "Choose color:",
    style: TextStyle(
    fontFamily: Assets.SfProRegular,
    color: Colors.black,
    fontWeight: FontWeight.w400,
    fontSize: 18),
    ),
    const SizedBox(height: 10),
    Row(
    children: [
    _colorOption(const Color(0xff213247)),
    _colorOption(const Color(0xFFB6D7C2)),
    _colorOption(const Color(0xFF68C6ED)),
    _colorOption(const Color(0xFFA881F3)),
    ],
    ),
    const SizedBox(height: 20),
    Text(
    maxLines: 3,
    overflow:TextOverflow.ellipsis,
    "The animation now feels more like a natural flow rather than separate mechanical movements, with elements gently sliding, scaling, and fading in a coordinated dance rather than stiff sequential appearances.",
    style: TextStyle(
    fontFamily: Assets.SfProLight,
    color: Colors.black,
    fontWeight: FontWeight.w400,
    fontSize: 17),
    ),
    ],
    ),
    ),
    ],
    ),
    ),
    ),
    ),
    ),

    // Animated Footer
    AnimatedBuilder(
    animation: _animationController,
    builder: (context, child) {
    return Transform.translate(
    offset: Offset(
    _footerSlideAnimation.value.dx * size.width * 0.1,
    _footerSlideAnimation.value.dy * size.height * 0.1,
    ),
    child: Opacity(
    opacity: _footerFadeAnimation.value,
    child: child,
    ),
    );
    },
    child: GestureDetector(
    onTap: (){
    ///add cart
    },
    child: footerDetail(context)),
    ),
    ],
    ),
    ),
    ),
    ],
    ),
    );
 */