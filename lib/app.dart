import 'package:flutter/material.dart';
import 'package:test_emotion_app/constants/constants.dart';
import 'package:test_emotion_app/screen/mood_diary_screen.dart';
import 'package:test_emotion_app/theme/app_theme.dart';

class EmotionApp extends StatelessWidget {
  const EmotionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appTitle,
      theme: AppTheme.lightTheme,
      home: const MoodDiaryScreen(),
    );
  }
}
