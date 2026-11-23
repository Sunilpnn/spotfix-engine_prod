import 'package:flutter/material.dart';

class TicketDashboardStyles {
  TicketDashboardStyles._();

  // ==========================================
  // COLORS
  // ==========================================

  static const Color background = Color(0xFF101418);
  static const Color appBar = Color(0xFF1D242A);
  static const Color card = Color(0xFF252D34);
  static const Color imageBackground = Color(0xFF343E47);

  static const Color primary = Color(0xFF82B7FF);
  static const Color success = Color(0xFF48C78E);
  static const Color warning = Color(0xFFFFB74D);
  static const Color danger = Color(0xFFFF6B6B);

  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.white70;
  static const Color textMuted = Colors.white54;

  // ==========================================
  // SPACING
  // ==========================================

  static const double pagePadding = 14;
  static const double cardPadding = 12;
  static const double cardRadius = 20;
  static const double imageRadius = 14;

  // ==========================================
  // CARD DECORATION
  // ==========================================

  static BoxDecoration cardDecoration() {
    return BoxDecoration(
      color: card,
      borderRadius: BorderRadius.circular(cardRadius),
      border: Border.all(
        color: Colors.white.withValues(alpha: 0.07),
      ),
    );
  }

  // ==========================================
  // IMAGE DECORATION
  // ==========================================

  static BoxDecoration imageDecoration() {
    return BoxDecoration(
      color: imageBackground,
      borderRadius: BorderRadius.circular(imageRadius),
    );
  }

  // ==========================================
  // USER AVATAR
  // ==========================================

  static const Color avatarBackground =
      Color(0xFF46535E);

  // ==========================================
  // TEXT STYLES
  // ==========================================

  static const TextStyle appTitle = TextStyle(
    color: textPrimary,
    fontSize: 25,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle username = TextStyle(
    color: textPrimary,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle ticketNumber = TextStyle(
    color: Colors.white60,
    fontSize: 12,
  );

  static const TextStyle description = TextStyle(
    color: textPrimary,
    fontSize: 15,
    height: 1.4,
  );

  static const TextStyle smallText = TextStyle(
    color: textSecondary,
    fontSize: 12,
  );

  // ==========================================
  // STATUS COLORS
  // ==========================================

  static Color statusColor(String status) {
    final value = status.toUpperCase();

    if (value.contains('COMPLETE') ||
        value.contains('RESOLVED')) {
      return success;
    }

    if (value.contains('PROGRESS') ||
        value.contains('ASSIGNED')) {
      return warning;
    }

    if (value.contains('REJECT')) {
      return danger;
    }

    return primary;
  }

  // ==========================================
  // STATUS DECORATION
  // ==========================================

  static BoxDecoration statusDecoration(
    String status,
  ) {
    final color = statusColor(status);

    return BoxDecoration(
      color: color.withValues(alpha: 0.13),
      borderRadius: BorderRadius.circular(30),
      border: Border.all(
        color: color.withValues(alpha: 0.45),
      ),
    );
  }

  static TextStyle statusTextStyle(String status) {
    return TextStyle(
      color: statusColor(status),
      fontSize: 11,
      fontWeight: FontWeight.bold,
    );
  }

  // ==========================================
  // IMAGE COUNTER DECORATION
  // ==========================================

  static BoxDecoration imageCounterDecoration() {
    return BoxDecoration(
      color: Colors.black54,
      borderRadius: BorderRadius.circular(20),
    );
  }

  // ==========================================
  // VIEW BUTTON DECORATION
  // ==========================================

  static BoxDecoration viewButtonDecoration() {
    return BoxDecoration(
      color: Colors.black54,
      borderRadius: BorderRadius.circular(20),
    );
  }

  // ==========================================
  // PAGE INDICATOR
  // ==========================================

  static BoxDecoration pageIndicator({
    required bool selected,
  }) {
    return BoxDecoration(
      color: selected ? primary : Colors.white30,
      borderRadius: BorderRadius.circular(10),
    );
  }

  // ==========================================
  // TOGGLE
  // ==========================================

  static BoxDecoration toggleDecoration({
    required bool value,
  }) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      color: value
          ? imageBackground
          : card,
      border: Border.all(
        color: Colors.white.withValues(
          alpha: value ? 0.28 : 0.14,
        ),
      ),
    );
  }

  static BoxDecoration toggleCircleDecoration({
    required bool value,
  }) {
    return BoxDecoration(
      shape: BoxShape.circle,
      color: value
          ? const Color(0xFF566370)
          : const Color(0xFF3B454F),
      border: Border.all(
        color: Colors.white.withValues(alpha: 0.3),
      ),
    );
  }
}