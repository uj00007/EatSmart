import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';

/// Reusable Primary Button with customizable properties
class PrimaryButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool isEnabled;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double height;
  final TextStyle? textStyle;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const PrimaryButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.isEnabled = true,
    this.padding,
    this.width,
    this.height = 56,
    this.textStyle,
    this.backgroundColor,
    this.foregroundColor,
  }) : super(key: key);

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton>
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
      onTapDown: widget.isEnabled && !widget.isLoading ? _onTapDown : null,
      onTapUp: widget.isEnabled && !widget.isLoading ? _onTapUp : null,
      onTapCancel: widget.isEnabled && !widget.isLoading ? _onTapCancel : null,
      onTap: widget.isEnabled && !widget.isLoading ? widget.onPressed : null,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Padding(
          padding: widget.padding ?? EdgeInsets.zero,
          child: SizedBox(
            width: widget.width,
            height: widget.height,
            child: Material(
              color: Colors.transparent,
              child: ElevatedButton(
                onPressed:
                    widget.isEnabled && !widget.isLoading ? widget.onPressed : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      widget.backgroundColor ?? AppColors.primary,
                  foregroundColor:
                      widget.foregroundColor ?? AppColors.textOnPrimary,
                  disabledBackgroundColor: AppColors.lightGray,
                  disabledForegroundColor: AppColors.gray,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(AppTheme.radiusL),
                  ),
                ),
                child: widget.isLoading
                    ? SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            widget.foregroundColor ??
                                AppColors.textOnPrimary,
                          ),
                        ),
                      )
                    : Text(
                        widget.label,
                        style: widget.textStyle ??
                            AppTextStyles.labelLarge.copyWith(
                              color: widget.foregroundColor ??
                                  AppColors.textOnPrimary,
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
