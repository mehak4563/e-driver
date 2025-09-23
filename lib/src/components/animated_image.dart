import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AnimatedImage extends StatefulWidget {
  final String imagePath;
  final double initialScale;
  final int duration;
  final VoidCallback onInit, onAnimationComplete;

  const AnimatedImage({
    super.key,
    this.duration = 2,
    required this.onInit,
    this.initialScale = 1,
    required this.imagePath,
    required this.onAnimationComplete,
  });

  @override
  State<AnimatedImage> createState() => _AnimatedImageState();
}

class _AnimatedImageState extends State<AnimatedImage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    widget.onInit();
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: widget.duration),
    );
    _scaleAnimation = Tween<double>(
      begin: widget.initialScale,
      end: widget.initialScale * 2.25,
    ).animate(_animationController)
      ..addListener(() => setState(() {}));
    _animationController.forward().then((value) {
      if (_animationController.isCompleted) {
        widget.onAnimationComplete();
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: SvgPicture.asset(
          widget.imagePath,
          //color: Colors.white,
          height: 50,
          width: 50,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
