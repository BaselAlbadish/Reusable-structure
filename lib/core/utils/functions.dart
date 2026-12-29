import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class Functions {
  static void printWarning(String text) {
    if (kDebugMode) {
    }
  }

  static void printError(String text) {
    if (kDebugMode) {
    }
  }

  static void printNormal(String text) {
    if (kDebugMode) {
    }
  }

  static void printDone(String text) {
    if (kDebugMode) {
    }
  }

  static Size textSize({
    required String text,
    required TextStyle? style,
    int maxLines = 1,
    double maxWidth = double.infinity,
  }) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: maxLines,
      textDirection: TextDirection.ltr,
    )..layout(minWidth: 0, maxWidth: maxWidth);
    return textPainter.size;
  }
}
