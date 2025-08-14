import 'package:cloud_walk/features/home/data_sources/gemini_data_source_impl.dart';
import 'package:cloud_walk/features/home/repositories/color_repository_impl.dart';
import 'package:cloud_walk/features/home/presentation/blocs/bg_color/bg_color_cubit.dart';

final class AppDependencyInjection {
  static final GeminiDataSourceImpl geminiDataSource = GeminiDataSourceImpl();
  static final ColorRepositoryImpl colorRepository = ColorRepositoryImpl(
    geminiDataSource: geminiDataSource,
  );
  static final BgColorCubit bgColorCubit = BgColorCubit(
    colorRepository: colorRepository,
  );
}
