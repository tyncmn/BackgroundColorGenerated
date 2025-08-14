import 'package:flutter/material.dart';

abstract class GeminiDataSource {
  Future<Color> generateColorFromPrompt(String prompt);
}
