import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ColorHistoryItem {
  final String text;
  final Color color;
  final DateTime timestamp;

  ColorHistoryItem({
    required this.text,
    required this.color,
    required this.timestamp,
  });
}

class ColorHistoryNotifier extends StateNotifier<List<ColorHistoryItem>> {
  ColorHistoryNotifier() : super([]);

  void add(String text, Color color) {
    state = [
      ColorHistoryItem(text: text, color: color, timestamp: DateTime.now()),
      ...state,
    ];
    // Keep only last 10
    if (state.length > 10) state = state.sublist(0, 10);
  }
}

final colorHistoryProvider = StateNotifierProvider<ColorHistoryNotifier, List<ColorHistoryItem>>((ref) {
  return ColorHistoryNotifier();
});
