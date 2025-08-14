import 'dart:ui';
import 'package:cloud_walk/features/home/data_sources/gemini_data_source.dart';
import 'package:cloud_walk/features/home/repositories/color_repository.dart';

class ColorRepositoryImpl implements ColorRepository {
  final GeminiDataSource _geminiDataSource;

  ColorRepositoryImpl({required GeminiDataSource geminiDataSource})
    : _geminiDataSource = geminiDataSource;

  @override
  Future<Color> generateColorFromPrompt(String prompt) async {
    if (prompt.trim().isEmpty) {
      throw Exception('Prompt cannot be empty');
    }

    try {
      return await _geminiDataSource.generateColorFromPrompt(prompt);
    } catch (e) {
      throw Exception('Failed to generate color: $e');
    }
  }
}
