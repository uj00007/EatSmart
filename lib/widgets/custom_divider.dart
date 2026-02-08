import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';

/// Custom divider with optional text and animations
class CustomDivider extends StatelessWidget {
  final String? text;
  final Color? color;
  final double thickness;
  final double indent;
  final double endIndent;

  const CustomDivider({
    Key? key,
    this.text,
    this.color,
    this.thickness = 1,
    this.indent = 0,
    this.endIndent = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (text == null || text!.isEmpty) {
      return Divider(
        color: color ?? AppColors.lightGray,
        thickness: thickness,
        indent: indent,
        endIndent: endIndent,
      );
    }

    return Row(
      children: [
        Expanded(
          child: Divider(
            color: color ?? AppColors.lightGray,
            thickness: thickness,
            endIndent: AppTheme.spacingS,
          ),
        ),
        Text(
          text!,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        Expanded(
          child: Divider(
            color: color ?? AppColors.lightGray,
            thickness: thickness,
            indent: AppTheme.spacingS,
          ),
        ),
      ],
    );
  }
}
