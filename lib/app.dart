import 'package:cloud_walk/features/app_router.dart';
import 'package:flutter/material.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Cloud Walk',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      routerConfig: AppRouter.router,
    );
  }
}
