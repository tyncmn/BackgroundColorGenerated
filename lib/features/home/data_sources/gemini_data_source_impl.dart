import 'dart:ui';

import 'package:cloud_walk/features/home/data_sources/gemini_data_source.dart';
import 'package:firebase_ai/firebase_ai.dart';

class GeminiDataSourceImpl implements GeminiDataSource {
  late final GenerativeModel _model;
  GeminiDataSourceImpl() {
    _model = FirebaseAI.googleAI().generativeModel(model: 'gemini-2.5-flash');
  }

  @override
  Future<Color> generateColorFromPrompt(String prompt) async {
    try {
      final colorPrompt =
          '''
Based on the following prompt, generate a single hex color code (including the # symbol) that best represents the mood, feeling, or concept described:

Prompt: "$prompt"

Rules:
- Return ONLY the hex color code (e.g., #FF5733)
- No additional text or explanation
- Choose colors that emotionally match the prompt
- Use vibrant, meaningful colors

Hex color code:
''';

      final response = await _model.generateContent([
        Content.text(colorPrompt),
      ]);

      if (response.text == null || response.text!.isEmpty) {
        throw Exception('No response from Gemini AI');
      }

      final colorText = response.text!.trim();
      final hexMatch = RegExp(r'#[0-9A-Fa-f]{6}').firstMatch(colorText);

      if (hexMatch == null) {
        final hexMatchNoHash = RegExp(r'[0-9A-Fa-f]{6}').firstMatch(colorText);
        if (hexMatchNoHash != null) {
          final hexColor = '#${hexMatchNoHash.group(0)!}';
          final colorValue = int.parse(hexColor.substring(1), radix: 16);
          return Color(colorValue | 0xFF000000);
        }
        throw Exception('Invalid color format received: $colorText');
      }

      final hexColor = hexMatch.group(0)!;
      final colorValue = int.parse(hexColor.substring(1), radix: 16);

      return Color(colorValue | 0xFF000000); // Ensure alpha is 255
    } catch (e) {
      throw Exception('Failed to generate color from Gemini: $e');
    }
  }
}
