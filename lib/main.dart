import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:messenger/domain/constant/appthemes.dart';
import 'package:messenger/domain/constant/cubits/themescubit.dart';
import 'package:messenger/domain/constant/cubits/themestates.dart';
import 'package:messenger/repository/screens/onboarding/onboardingscreen.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => ThemeCubit(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeStates>(
      builder: (context, state) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Chat App',
          theme: state is LightThemeStates
              ? AppThemes.lightTheme
              : AppThemes.darkTheme,
          home: const OnBoardingScreen(), // ✅ FIXED
        );
      },
    );
  }
}
