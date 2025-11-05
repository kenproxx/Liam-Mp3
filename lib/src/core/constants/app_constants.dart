import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary Colors
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryDark = Color(0xFF5548E8);
  static const Color primaryLight = Color(0xFF8B85FF);

  // Accent Colors
  static const Color accent = Color(0xFFFF6B9D);
  static const Color accentDark = Color(0xFFE85588);
  static const Color accentLight = Color(0xFFFF8CB3);

  // Background Colors
  static const Color backgroundLight = Color(0xFFF8F9FA);
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E1E1E);

  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textDisabled = Color(0xFFBDBDBD);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFB0B0B0);

  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF2196F3);

  // Other Colors
  static const Color divider = Color(0xFFE0E0E0);
  static const Color dividerDark = Color(0xFF2C2C2C);
  static const Color shadow = Color(0x1A000000);
  static const Color overlay = Color(0x80000000);
}

class AppSizes {
  AppSizes._();

  // Spacing
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;

  // Border Radius
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;

  // Icon Sizes
  static const double iconSm = 16.0;
  static const double iconMd = 24.0;
  static const double iconLg = 32.0;
  static const double iconXl = 48.0;

  // Button Heights
  static const double buttonHeightSm = 36.0;
  static const double buttonHeightMd = 48.0;
  static const double buttonHeightLg = 56.0;

  // App Bar
  static const double appBarHeight = 56.0;
  static const double bottomNavHeight = 60.0;
  static const double miniPlayerHeight = 64.0;
}

class AppStrings {
  AppStrings._();

  // App
  static const String appName = 'Music App';

  // Auth
  static const String login = 'Login';
  static const String logout = 'Logout';
  static const String register = 'Register';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String forgotPassword = 'Forgot Password?';

  // Navigation
  static const String home = 'Home';
  static const String search = 'Search';
  static const String library = 'Library';
  static const String downloads = 'Downloads';
  static const String settings = 'Settings';

  // Player
  static const String nowPlaying = 'Now Playing';
  static const String play = 'Play';
  static const String pause = 'Pause';
  static const String next = 'Next';
  static const String previous = 'Previous';
  static const String shuffle = 'Shuffle';
  static const String repeat = 'Repeat';

  // General
  static const String loading = 'Loading...';
  static const String error = 'Error';
  static const String retry = 'Retry';
  static const String cancel = 'Cancel';
  static const String ok = 'OK';
  static const String save = 'Save';
}
