import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:lottie/lottie.dart';
import 'color_control_controller.dart';
import 'color_picker_widget.dart';
import '../domain/color_history.dart';

class ColorControlScreen extends ConsumerStatefulWidget {
  final String deviceId;

  const ColorControlScreen({super.key, required this.deviceId});

  @override
  ConsumerState<ColorControlScreen> createState() => _ColorControlScreenState();
}

class _ColorControlScreenState extends ConsumerState<ColorControlScreen> {
  late stt.SpeechToText _speech;
  bool _isListening = false;
  String _text = 'Press the mic and say a color';
  double _confidence = 1.0;

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
  }

  void _listen() async {
    if (!_isListening) {
      bool available = await _speech.initialize(
        onStatus: (val) => print('onStatus: $val'),
        onError: (val) => print('onError: $val'),
      );
      if (available) {
        setState(() => _isListening = true);
        _speech.listen(
          onResult: (val) => setState(() {
            _text = val.recognizedWords;
            if (val.hasConfidenceRating && val.confidence > 0) {
              _confidence = val.confidence;
            }
            if (val.finalResult) {
               _processVoiceCommand(_text);
            }
          }),
        );
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
    }
  }

  void _processVoiceCommand(String text) async {
    final success = await ref.read(colorStateProvider.notifier).sendVoiceCommand(text, widget.deviceId);
    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Color not recognized. Try saying "Ocean Blue" or "Light Green"')),
      );
    } else {
      // Add to local history
      ref.read(colorHistoryProvider.notifier).add(text, ref.read(colorStateProvider));
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentColor = ref.watch(colorStateProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Control Light'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: AnimatedContainer(
        duration: const Duration(seconds: 1),
        curve: Curves.easeInOut,
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              currentColor.withOpacity(0.8),
              Colors.black,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               // Premium Glassmorphism Container for Voice Feedback
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 40,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      _text,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight: FontWeight.w300,
                      ),
                    ).animate().fadeIn().scale(),
                    const SizedBox(height: 10),
                    if (_isListening)
                       const Icon(Icons.waves, color: Colors.white, size: 40)
                       .animate(onPlay: (controller) => controller.repeat())
                       .scale(duration: 500.ms, curve: Curves.easeInOut)
                  ],
                ),
              ),

              const Spacer(),

              // Animated Mic Button
              GestureDetector(
                onTap: _listen,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: _isListening ? Colors.red.withOpacity(0.7) : Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: (_isListening ? Colors.red : currentColor).withOpacity(0.5),
                        blurRadius: 30,
                        spreadRadius: 10,
                      ),
                    ],
                  ),
                  child: Icon(
                    _isListening ? Icons.mic : Icons.mic_none,
                    size: 60,
                    color: Colors.white,
                  ),
                ).animate(target: _isListening ? 1 : 0)
                 .shimmer(duration: 2.seconds)
                 .scale(begin: const Offset(1,1), end: const Offset(1.1, 1.1), curve: Curves.elasticOut),
              ),

              const SizedBox(height: 40),

              Text(
                _isListening ? 'Listening...' : 'Tap to Speak',
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),

              const Spacer(),

              // Manual Color Picker & History (Bonus)
              ManualColorPicker(deviceId: widget.deviceId),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
