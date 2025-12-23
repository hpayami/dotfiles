import 'package:flutter/material.dart';

extension ColorsExtension on BuildContext {
  // Helper to check if current theme is dark
  bool get isDarkMode {
    final brightness = Theme.of(this).brightness;
    return brightness == Brightness.dark;
  }

  // Primary colors - LinkedIn blue accent (same for both themes)
  Color get yellow => const Color(0xFF0077B5); // LinkedIn blue (#0077B5) - primary accent
  Color get yellowDark => const Color(0xFF005885); // Darker LinkedIn blue for highlights
  Color get yellowLight => const Color(0xFF00A0DC); // Light LinkedIn blue for subtle accents
  
  // Background colors - Theme aware
  Color get backgroundDark => isDarkMode 
      ? const Color(0xFF171718) // Main dark background
      : const Color(0xFFFFFFFF); // White background for light theme
  
  Color get backgroundSecondary => isDarkMode
      ? const Color(0xFF1A1A1C) // Secondary dark background
      : const Color(0xFFF5F5F5); // Light gray background
  
  Color get backgroundCard => isDarkMode
      ? const Color(0xFF242424) // Card background (dark)
      : const Color(0xFFF5F5F5); // Light card background
  
  Color get backgroundElevated => isDarkMode
      ? const Color(0xFF2A2A2A) // Elevated surfaces (dark)
      : const Color(0xFFFFFFFF); // White elevated surfaces
  
  // Text colors - Theme aware
  Color get textPrimary => isDarkMode
      ? const Color(0xFFFFFFFF) // White text for dark theme
      : const Color(0xFF000000); // Black text for light theme
  
  Color get textSecondary => isDarkMode
      ? const Color(0xFFB0B0B0) // Light gray text (dark theme)
      : const Color(0xFF666666); // Dark gray text (light theme)
  
  Color get textTertiary => isDarkMode
      ? const Color(0xFF848484) // Medium gray text (dark theme)
      : const Color(0xFF999999); // Medium gray text (light theme)
  
  // Legacy colors (keeping for backward compatibility)
  Color get blue => const Color(0xFF0077B5); // LinkedIn blue for theme consistency
  Color get darkBlue => isDarkMode
      ? const Color(0xFF242424) // Dark card color
      : const Color(0xFFE0E0E0); // Light card color
  
  Color get darkGray => const Color(0xFF6D6D6D);
  Color get gray => isDarkMode
      ? const Color(0xFF848484)
      : const Color(0xFF999999);
  
  Color get lightGray => isDarkMode
      ? const Color(0xFFB0B0B0)
      : const Color(0xFF666666);
  
  Color get superLightGray => isDarkMode
      ? const Color(0xFF2A2A2A)
      : const Color(0xFFF5F5F5);
  
  Color get black => const Color(0xFF000000);
  Color get white => const Color(0xFFFFFFFF);
  Color get error => const Color(0xFFD83D32);
  Color get warning => const Color(0xFFFFD700); // Yellow
  
  Color get surface => isDarkMode
      ? const Color(0xFF242424) // Dark card color
      : const Color(0xFFF5F5F5); // Light card color
  
  // Status colors (same for both themes)
  Color get success => const Color(0xFF4CAF50); // Green for success states
  Color get openStatus => const Color(0xFF4CAF50); // Green for "Open Now" status
}