import 'package:flutter/material.dart';
import 'package:home_nursing/app/routes/app_router.dart';
import 'package:home_nursing/app/theme/app_theme.dart';

class HomeNursingApp extends StatelessWidget {
  const HomeNursingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Home Nursing App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      routerConfig: AppRouter.router,
    );
  }
}
