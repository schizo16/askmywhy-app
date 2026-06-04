import 'package:flutter/material.dart';

/// Mystic Calm Feminine 2026 palette.
/// Deep dark purple · lavender · warm gold · soft rose.
class AppColors {
  // ─── Backgrounds — deep mystial dark ───
  static const Color background = Color(0xFF0F0F23); // Deep space purple
  static const Color backgroundLight = Color(0xFFFDF2F8); // Warm cream
  static const Color surface = Color(0xFF1E1B4B); // Dark indigo
  static const Color surfaceGlass = Color(0xCC1E1B4B); // Glassmorphism dark
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceLightGlass = Color(0xF2FFF5F7);

  // ─── Primary — mystial purple ───
  static const Color primary = Color(0xFF7C3AED); // Violet
  static const Color primaryLight = Color(0xFFA78BFA); // Lavender
  static const Color primaryDark = Color(0xFF5B21B6); // Deep purple

  // ─── Accents ───
  static const Color gold = Color(0xFFCA8A04); // Warm gold
  static const Color goldLight = Color(0xFFFDE68A); // Pale gold
  static const Color rose = Color(0xFFEC4899); // Soft rose
  static const Color roseLight = Color(0xFFF9A8D4);

  // ─── Text ───
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFFA78BFA);
  static const Color textMuted = Color(0xFF6B7280);
  static const Color textOnDark = Color(0xFFF8FAFC);
  static const Color textOnLight = Color(0xFF4C1D95);

  // ─── Mood aura colors (glowing orbs) ───
  static const Color auraHappy = Color(0xFFFCD34D); // Gold
  static const Color auraPeaceful = Color(0xFF6EE7B7); // Mint
  static const Color auraNeutral = Color(0xFF94A3B8); // Silver
  static const Color auraTired = Color(0xFFA78BFA); // Lavender
  static const Color auraAnxious = Color(0xFFFDE68A); // Pale gold
  static const Color auraStressed = Color(0xFFFB7185); // Rose
  static const Color auraSad = Color(0xFF60A5FA); // Blue
  static const Color auraAngry = Color(0xFFF97316); // Orange
  static const Color auraEmpty = Color(0xFF6B7280); // Gray
  static const Color auraUnmotivated = Color(0xFF9CA3AF); // Silver gray

  // ─── Status ───
  static const Color error = Color(0xFFF43F5E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color success = Color(0xFF10B981);

  // ─── Glassmorphism ───
  static const Color glassBorder = Color(0x1AC4B5FD);
  static const Color glassShadow = Color(0x40000000);
  static const Color glowPurple = Color(0x407C3AED);
  static const Color glowGold = Color(0x30CA8A04);

  // ─── Gradients ───
  static const List<Color> bgGradient = [
    Color(0xFF0F0F23),
    Color(0xFF1E1B4B),
  ];

  static const List<Color> primaryGradient = [
    Color(0xFF7C3AED),
    Color(0xFF5B21B6),
  ];

  static const List<Color> goldGradient = [
    Color(0xFFCA8A04),
    Color(0xFFA16207),
  ];

  static const List<Color> roseGradient = [
    Color(0xFFEC4899),
    Color(0xFFBE185D),
  ];

  static const List<Color> cardGlow = [
    Color(0xCC1E1B4B),
    Color(0xCC312E81),
  ];
}
