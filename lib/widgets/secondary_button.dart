import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';

/// Secondary/Outline button with customizable styling
class SecondaryButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isEnabled;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double height;
  final Color? borderColor;
  final Color? textColor;
  final TextStyle? textStyle;

  const SecondaryButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.isEnabled = true,
    this.padding,
    this.width,
    this.height = 56,
    this.borderColor,
    this.textColor,
    this.textStyle,
  }) : super(key: key);

  @override
  State<SecondaryButton> createState() => _SecondaryButtonState();
}

class _SecondaryButtonState extends State<SecondaryButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppTheme.durationFast,
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
  }

  void _onTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.isEnabled ? _onTapDown : null,
      onTapUp: widget.isEnabled ? _onTapUp : null,
      onTapCancel: widget.isEnabled ? _onTapCancel : null,
      onTap: widget.isEnabled ? widget.onPressed : null,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Padding(
          padding: widget.padding ?? EdgeInsets.zero,
          child: SizedBox(
            width: widget.width,
            height: widget.height,
            child: Material(
              color: Colors.transparent,
              child: OutlinedButton(
                onPressed: widget.isEnabled ? widget.onPressed : null,
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: widget.borderColor ?? AppColors.primary,
                    width: 1.5,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppTheme.radiusL),
                  ),
                ),
                child: Text(
                  widget.label,
                  style: widget.textStyle ??
                      AppTextStyles.labelLarge.copyWith(
                        color: widget.textColor ?? AppColors.primary,
                      ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
