import 'dart:ui';

abstract class ColorRepository {
  Future<Color> generateColorFromPrompt(String prompt);
}
