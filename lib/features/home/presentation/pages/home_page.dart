import 'package:cloud_walk/core/di/app_dependency_injection.dart';
import 'package:cloud_walk/features/home/presentation/blocs/bg_color/bg_color_cubit.dart';
import 'package:cloud_walk/features/home/presentation/widgets/app_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AppDependencyInjection.bgColorCubit,
      child: const HomePageView(),
    );
  }
}

class HomePageView extends StatefulWidget {
  const HomePageView({super.key});

  @override
  State<HomePageView> createState() => _HomePageViewState();
}

class _HomePageViewState extends State<HomePageView> {
  final _promptController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BgColorCubit>();

    return StreamBuilder<Color>(
      stream: cubit.backgroundColorStream,
      initialData: Colors.white,
      builder: (context, colorSnapshot) {
        final backgroundColor = colorSnapshot.data ?? Colors.white;

        return BlocConsumer<BgColorCubit, BgColorState>(
          listener: (context, state) {
            if (state is BgColorError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            return Scaffold(
              backgroundColor: backgroundColor,
              appBar: AppBar(
                title: const Text('AI Color Generator'),
                backgroundColor: backgroundColor,
                elevation: 0,
              ),
              body: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 20),
                      Text(
                        'Describe a mood, feeling, or concept',
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              color: _getContrastColor(backgroundColor),
                            ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'AI will generate a color that matches your description',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: _getContrastColor(
                            backgroundColor,
                          ).withValues(alpha: .7),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 32),
                      AppTextFormField(
                        label: 'Your prompt',
                        controller: _promptController,
                        hintText:
                            'e.g., "peaceful sunset", "energetic morning", "calm ocean"',
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter a prompt';
                          }
                          return null;
                        },
                        textInputAction: TextInputAction.done,
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: state is BgColorLoading
                            ? null
                            : () => _generateColor(context),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: state is BgColorLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'Generate Color',
                                style: TextStyle(fontSize: 16),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _generateColor(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      context.read<BgColorCubit>().generateColor(_promptController.text);
    }
  }

  Color _getContrastColor(Color backgroundColor) {
    final luminance = backgroundColor.computeLuminance();
    return luminance > 0.5 ? Colors.black : Colors.white;
  }
}
