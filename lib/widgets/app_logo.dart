import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// Animated app logo widget with customizable size and animation
class AppLogo extends StatefulWidget {
  final double size;
  final bool animate;
  final Duration animationDuration;
  final Curve animationCurve;

  const AppLogo({
    Key? key,
    this.size = 80,
    this.animate = true,
    this.animationDuration = AppTheme.durationSlow,
    this.animationCurve = Curves.easeInOut,
  }) : super(key: key);

  @override
  State<AppLogo> createState() => _AppLogoState();
}

class _AppLogoState extends State<AppLogo> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    if (widget.animate) {
      _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
        CurvedAnimation(parent: _controller, curve: widget.animationCurve),
      );
      _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _controller, curve: widget.animationCurve),
      );
      _controller.forward();
    } else {
      _scaleAnimation = AlwaysStoppedAnimation(1.0);
      _fadeAnimation = AlwaysStoppedAnimation(1.0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryLight,
          ),
          child: Center(
            child: Icon(
              Icons.apple, // Apple icon as placeholder for fruit icon
              size: widget.size * 0.5,
              color: AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}
