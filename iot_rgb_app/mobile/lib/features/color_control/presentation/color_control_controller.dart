import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../../core/config.dart';

final colorStateProvider = StateNotifierProvider<ColorStateNotifier, Color>((ref) {
  return ColorStateNotifier();
});

class ColorStateNotifier extends StateNotifier<Color> {
  ColorStateNotifier() : super(Colors.white);

  void updateColor(Color color) {
    state = color;
  }

  Future<bool> sendVoiceCommand(String command, String deviceId) async {
    try {
      final response = await http.post(
        Uri.parse('${AppConfig.apiBaseUrl}/api/voice-command'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'command': command,
          'deviceId': deviceId,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final rgb = List<int>.from(data['rgb']);
        state = Color.fromARGB(255, rgb[0], rgb[1], rgb[2]);
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error sending voice command: $e');
      return false;
    }
  }
}
