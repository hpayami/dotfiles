import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

/// Helper class for Lottie animations
class LottieHelper {
  // Animation paths - these should be downloaded from LottieFiles
  static const String loading = 'assets/lottie/loading.json';
  static const String empty = 'assets/lottie/empty.json';
  static const String success = 'assets/lottie/success.json';
  static const String error = 'assets/lottie/error.json';
  static const String add = 'assets/lottie/add.json';
  static const String delete = 'assets/lottie/delete.json';
  static const String edit = 'assets/lottie/edit.json';
  static const String statistics = 'assets/lottie/statistics.json';
  static const String survey = 'assets/lottie/survey.json';
  static const String socialMedia = 'assets/lottie/social_media.json';
  static const String products = 'assets/lottie/products.json';
  static const String generalInfo = 'assets/lottie/general_info.json';

  /// Get Lottie animation widget with error handling
  static Widget getAnimation(
    String path, {
    double? width,
    double? height,
    bool repeat = true,
    bool animate = true,
    Color? color,
  }) {
    return Lottie.asset(
      path,
      width: width,
      height: height,
      repeat: repeat,
      animate: animate,
      errorBuilder: (context, error, stackTrace) {
        // Fallback to icon if animation not found
        return Icon(
          Icons.animation,
          size: width ?? 100,
          color: color ?? Colors.grey,
        );
      },
    );
  }

  /// Loading animation
  static Widget loadingAnimation({
    double size = 100,
    Color? color,
  }) {
    return getAnimation(
      loading,
      width: size,
      height: size,
      color: color,
    );
  }

  /// Empty state animation
  static Widget emptyAnimation({
    double size = 150,
    Color? color,
  }) {
    return getAnimation(
      empty,
      width: size,
      height: size,
      color: color,
    );
  }

  /// Success animation
  static Widget successAnimation({
    double size = 100,
    Color? color,
  }) {
    return getAnimation(
      success,
      width: size,
      height: size,
      repeat: false,
      color: color,
    );
  }

  /// Error animation
  static Widget errorAnimation({
    double size = 100,
    Color? color,
  }) {
    return getAnimation(
      error,
      width: size,
      height: size,
      repeat: false,
      color: color,
    );
  }
}

