import 'dart:async';
import 'package:cloud_walk/features/home/repositories/color_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'bg_color_state.dart';

class BgColorCubit extends Cubit<BgColorState> {
  final ColorRepository _colorRepository;
  final StreamController<Color> _backgroundColorController =
      StreamController<Color>.broadcast();

  Stream<Color> get backgroundColorStream => _backgroundColorController.stream;

  BgColorCubit({required ColorRepository colorRepository})
    : _colorRepository = colorRepository,
      super(BgColorInitial()) {
    // Initial color
    _backgroundColorController.add(Colors.white);
  }

  Future<void> generateColor(String prompt) async {
    emit(BgColorLoading());
    try {
      final color = await _colorRepository.generateColorFromPrompt(prompt);
      _backgroundColorController.add(color);
      emit(BgColorChanged(color));
    } catch (e) {
      emit(BgColorError(e.toString()));
    }
  }

  @override
  Future<void> close() {
    _backgroundColorController.close();
    return super.close();
  }
}
