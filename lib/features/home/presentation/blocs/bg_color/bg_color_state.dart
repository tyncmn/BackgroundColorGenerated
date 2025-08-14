part of 'bg_color_cubit.dart';

@immutable
sealed class BgColorState {}

final class BgColorInitial extends BgColorState {}

final class BgColorLoading extends BgColorState {}

final class BgColorChanged extends BgColorState {
  final Color color;

  BgColorChanged(this.color);
}

final class BgColorError extends BgColorState {
  final String message;

  BgColorError(this.message);
}
