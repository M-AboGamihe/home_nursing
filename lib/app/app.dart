import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:home_nursing/app/routes/app_router.dart';
import 'package:home_nursing/app/theme/app_theme.dart';

import 'package:home_nursing/features/auth/auth_injection.dart';
import 'package:home_nursing/features/auth/presentation/blocs/cubit/auth_cubit.dart';

class HomeNursingApp extends StatelessWidget {
  const HomeNursingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider<AuthCubit>(create: (_) => sl<AuthCubit>())],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Home Nursing App',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
