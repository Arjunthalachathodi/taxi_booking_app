import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../utils/screen_utils.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final ButtonType type;
  final ButtonSize size;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? textColor;

  const CustomButton({
    Key? key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.type = ButtonType.primary,
    this.size = ButtonSize.medium,
    this.icon,
    this.backgroundColor,
    this.textColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool disabled = isDisabled || isLoading || onPressed == null;

    return SizedBox(
      height: _getHeight(),
      width: double.infinity,
      child: _buildButton(disabled),
    );
  }

  Widget _buildButton(bool disabled) {
    switch (type) {
      case ButtonType.primary:
        return ElevatedButton(
          onPressed: disabled ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? AppColors.primary,
            foregroundColor: textColor ?? AppColors.white,
            disabledBackgroundColor: AppColors.greyLight,
            disabledForegroundColor: AppColors.grey,
            elevation: disabled ? 0 : 2,
            padding: EdgeInsets.symmetric(
              horizontal: ScreenUtils.spacing24,
              vertical: ScreenUtils.spacing12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(ScreenUtils.radius12),
            ),
          ),
          child: _buildContent(),
        );
      case ButtonType.secondary:
        return OutlinedButton(
          onPressed: disabled ? null : onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: backgroundColor ?? AppColors.primary,
            disabledForegroundColor: AppColors.grey,
            side: BorderSide(
              color: disabled
                  ? AppColors.greyLight
                  : (backgroundColor ?? AppColors.primary),
              width: 1.5,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: ScreenUtils.spacing24,
              vertical: ScreenUtils.spacing12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(ScreenUtils.radius12),
            ),
          ),
          child: _buildContent(),
        );
      case ButtonType.text:
        return TextButton(
          onPressed: disabled ? null : onPressed,
          style: TextButton.styleFrom(
            foregroundColor: backgroundColor ?? AppColors.primary,
            disabledForegroundColor: AppColors.grey,
            padding: EdgeInsets.symmetric(
              horizontal: ScreenUtils.spacing16,
              vertical: ScreenUtils.spacing8,
            ),
          ),
          child: _buildContent(),
        );
    }
  }

  Widget _buildContent() {
    if (isLoading) {
      return SizedBox(
        height: _getIconSize(),
        width: _getIconSize(),
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            type == ButtonType.primary ? AppColors.white : AppColors.primary,
          ),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: _getIconSize()),
          SizedBox(width: ScreenUtils.spacing8),
          Text(text, style: _getTextStyle()),
        ],
      );
    }

    return Text(text, style: _getTextStyle());
  }

  double _getHeight() {
    switch (size) {
      case ButtonSize.small:
        return ScreenUtils.buttonHeightSmall;
      case ButtonSize.medium:
        return ScreenUtils.buttonHeightMedium;
      case ButtonSize.large:
        return ScreenUtils.buttonHeightLarge;
    }
  }

  double _getIconSize() {
    switch (size) {
      case ButtonSize.small:
        return ScreenUtils.iconSmall;
      case ButtonSize.medium:
        return ScreenUtils.iconMedium;
      case ButtonSize.large:
        return ScreenUtils.iconMedium;
    }
  }

  TextStyle _getTextStyle() {
    switch (size) {
      case ButtonSize.small:
        return AppTextStyles.buttonSmall;
      case ButtonSize.medium:
        return AppTextStyles.buttonMedium;
      case ButtonSize.large:
        return AppTextStyles.buttonLarge;
    }
  }
}

enum ButtonType {
  primary,
  secondary,
  text,
}

enum ButtonSize {
  small,
  medium,
  large,
}
