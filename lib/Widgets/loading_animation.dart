// lib/widgets/four_dot_loader.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smart_habit_tracker/utils/images.dart';

class FourDotLoader extends StatefulWidget {
  const FourDotLoader({super.key});

  @override
  _FourDotLoaderState createState() => _FourDotLoaderState();
}

class _FourDotLoaderState extends State<FourDotLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(); // Repeat the animation

    _animation = Tween(begin: 0.0, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.rotate(
          angle:
              _animation.value *
              2 *
              3.1415926535897932, // Rotate in a full circle
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(AppImages.loader, height: 9.75, width: 9.75),
                  SizedBox(width: 10),
                  SvgPicture.asset(AppImages.loader, height: 9.75, width: 9.75),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(AppImages.loader, height: 9.75, width: 9.75),
                  SizedBox(width: 10),
                  SvgPicture.asset(AppImages.loader, height: 9.75, width: 9.75),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
