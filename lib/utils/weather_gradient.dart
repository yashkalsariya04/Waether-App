import 'package:flutter/material.dart';

class WeatherGradient {
  static LinearGradient fromCondition(String? condition, Brightness brightness) {
    final value = condition?.toLowerCase() ?? '';
    final isDark = brightness == Brightness.dark;

    if (value.contains('rain') || value.contains('drizzle')) {
      return LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: isDark
            ? const [Color(0xFF0F172A), Color(0xFF1E3A8A), Color(0xFF164E63)]
            : const [Color(0xFF60A5FA), Color(0xFF2563EB), Color(0xFF0F766E)],
      );
    }

    if (value.contains('cloud')) {
      return LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: isDark
            ? const [Color(0xFF111827), Color(0xFF334155), Color(0xFF475569)]
            : const [Color(0xFFCBD5E1), Color(0xFF94A3B8), Color(0xFF38BDF8)],
      );
    }

    if (value.contains('snow')) {
      return LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: isDark
            ? const [Color(0xFF0F172A), Color(0xFF334155), Color(0xFF64748B)]
            : const [Color(0xFFE0F2FE), Color(0xFFBAE6FD), Color(0xFFA5F3FC)],
      );
    }

    if (value.contains('thunder')) {
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF111827), Color(0xFF4338CA), Color(0xFF7C2D12)],
      );
    }

    if (value.contains('mist') ||
        value.contains('fog') ||
        value.contains('haze')) {
      return LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: isDark
            ? const [Color(0xFF111827), Color(0xFF374151), Color(0xFF52525B)]
            : const [Color(0xFFE5E7EB), Color(0xFFD1D5DB), Color(0xFF67E8F9)],
      );
    }

    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: isDark
          ? const [Color(0xFF020617), Color(0xFF1D4ED8), Color(0xFF0F766E)]
          : const [Color(0xFF38BDF8), Color(0xFF2563EB), Color(0xFF14B8A6)],
    );
  }
}
