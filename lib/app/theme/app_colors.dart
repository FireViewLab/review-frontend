import 'package:flutter/material.dart';

abstract final class AppColors {
  static const primary = Color(0xFF2563EB);
  static const primaryDark = Color(0xFF0F172A);
  static const primaryLight = Color(0xFFEFF4FF);
  static const onPrimary = Colors.white;

  static const background = Color(0xFFF8FAFC);
  static const surface = Colors.white;
  static const surfaceMuted = Color(0xFFF8FAFC);
  static const surfaceInset = Color(0xFFF1F5F9);
  static const surfaceElevated = Color(0xFFFFFFFF);

  static const textPrimary = Color(0xFF111827);
  static const textSecondary = Color(0xFF6B7280);
  static const textTertiary = Color(0xFF9CA3AF);
  static const textInverse = Colors.white;

  static const border = Color(0xFFE5E7EB);
  static const borderStrong = Color(0xFFD1D5DB);

  static const success = Color(0xFF2E7D32);
  static const successSoft = Color(0xFFF1F8F3);
  static const warning = Color(0xFFE65100);
  static const warningSoft = Color(0xFFFFF7ED);
  static const error = Color(0xFFC62828);
  static const errorSoft = Color(0xFFFFF5F5);
  static const errorBorder = Color(0xFFF7C6C6);
  static const info = Color(0xFF0891B2);
  static const infoSoft = Color(0xFFCFFAFE);
  static const noticeBorder = Color(0xFFCFE0FF);

  static const _amberAccent = Color(0xFFF59E0B);
  static const _redAccent = Color(0xFFEF4444);

  static const ratingStar = _amberAccent;
  static const reviewRiskWarning = _amberAccent;
  static const reviewRiskDanger = _redAccent;
  static const favoriteActive = _redAccent;

  static const shadowLowest = Color(0x080F172A);
  static const shadowLow = Color(0x0D0F172A);
  static const shadowMedium = Color(0x0F0F172A);
  static const overlay = Color(0x660F172A);
  static const shadow = Color(0x1A0F172A);
}
