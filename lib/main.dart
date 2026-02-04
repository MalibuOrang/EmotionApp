import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_emotion_app/app.dart';
import 'controllers/date_time_controller.dart';
import 'controllers/mood_diary_controller.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DateTimeController()),
        ChangeNotifierProvider(create: (_) => MoodDiaryController()),
      ],
      child: const EmotionApp(),
    ),
  );
}
