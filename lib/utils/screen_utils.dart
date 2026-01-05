import 'package:flutter/material.dart';

class ScreenUtils {
  static late double _screenWidth;
  static late double _screenHeight;
  static late double _statusBarHeight;
  static late double _bottomBarHeight;
  static late double _textScaleFactor;

  static const double _designWidth = 375.0;
  static const double _designHeight = 812.0;

  static void init(BuildContext context) {
    final MediaQueryData mediaQuery = MediaQuery.of(context);
    _screenWidth = mediaQuery.size.width;
    _screenHeight = mediaQuery.size.height;
    _statusBarHeight = mediaQuery.padding.top;
    _bottomBarHeight = mediaQuery.padding.bottom;
    _textScaleFactor = mediaQuery.textScaleFactor;
  }

  static double get screenWidth => _screenWidth;

  static double get screenHeight => _screenHeight;

  static double get statusBarHeight => _statusBarHeight;

  static double get bottomBarHeight => _bottomBarHeight;

  static double get textScaleFactor => _textScaleFactor;

  static double width(double designWidth) {
    return (designWidth / _designWidth) * _screenWidth;
  }

  static double height(double designHeight) {
    return (designHeight / _designHeight) * _screenHeight;
  }

  static double fontSize(double designFontSize) {
    return (designFontSize / _designWidth) * _screenWidth;
  }

  static double radius(double designRadius) {
    return (designRadius / _designWidth) * _screenWidth;
  }

  static double spacing(double designSpacing) {
    return (designSpacing / _designWidth) * _screenWidth;
  }

  static bool get isLandscape => _screenWidth > _screenHeight;

  static bool get isPortrait => _screenHeight > _screenWidth;

  static bool get isTablet => _screenWidth >= 600;

  static bool get isPhone => _screenWidth < 600;

  static double get safeAreaHeight =>
      _screenHeight - _statusBarHeight - _bottomBarHeight;

  static double get spacing4 => spacing(4);
  static double get spacing6 => spacing(6);
  static double get spacing8 => spacing(8);
  static double get spacing10 => spacing(10);
  static double get spacing12 => spacing(12);
  static double get spacing16 => spacing(16);
  static double get spacing20 => spacing(20);
  static double get spacing24 => spacing(24);
  static double get spacing32 => spacing(32);
  static double get spacing40 => spacing(40);
  static double get spacing48 => spacing(48);
  static double get spacing80 => spacing(80);

  static double get radius4 => radius(4);
  static double get radius8 => radius(8);
  static double get radius12 => radius(12);
  static double get radius16 => radius(16);
  static double get radius20 => radius(20);
  static double get radius24 => radius(24);

  static double get iconSmall => width(16);
  static double get iconMedium => width(24);
  static double get iconLarge => width(32);
  static double get iconXLarge => width(48);

  static double get buttonHeightSmall => height(36);
  static double get buttonHeightMedium => height(48);
  static double get buttonHeightLarge => height(56);

  static EdgeInsets get horizontalPadding => EdgeInsets.symmetric(
        horizontal: spacing16,
      );

  static EdgeInsets get verticalPadding => EdgeInsets.symmetric(
        vertical: spacing16,
      );

  static EdgeInsets get allPadding => EdgeInsets.all(spacing16);

  static EdgeInsets customPadding({
    double? left,
    double? top,
    double? right,
    double? bottom,
  }) {
    return EdgeInsets.only(
      left: left != null ? spacing(left) : 0,
      top: top != null ? spacing(top) : 0,
      right: right != null ? spacing(right) : 0,
      bottom: bottom != null ? spacing(bottom) : 0,
    );
  }

  static EdgeInsets symmetricPadding({
    double? horizontal,
    double? vertical,
  }) {
    return EdgeInsets.symmetric(
      horizontal: horizontal != null ? spacing(horizontal) : 0,
      vertical: vertical != null ? spacing(vertical) : 0,
    );
  }
}

extension ResponsiveNum on num {
  double get w => ScreenUtils.width(toDouble());

  double get h => ScreenUtils.height(toDouble());

  double get sp => ScreenUtils.fontSize(toDouble());

  double get r => ScreenUtils.radius(toDouble());

  double get s => ScreenUtils.spacing(toDouble());
}
