import 'dart:collection';
import 'package:flutter/foundation.dart';
import '../constants/constants.dart';

class MoodDiaryController extends ChangeNotifier {
  int _selectedTab = AppNumbers.diaryTabIndex;
  int? _selectedMainEmotionIndex;
  final Set<int> _selectedSubEmotions = <int>{};
  double _stressLevel = AppNumbers.defaultStressValue;
  double _selfAssessment = AppNumbers.defaultSelfAssessmentValue;
  String _noteText = '';

  int get selectedTab => _selectedTab;
  int? get selectedMainEmotionIndex => _selectedMainEmotionIndex;
  Set<int> get selectedSubEmotions =>
      UnmodifiableSetView<int>(_selectedSubEmotions);
  double get stressLevel => _stressLevel;
  double get selfAssessment => _selfAssessment;
  String get noteText => _noteText;

  bool get isSaveActive => isFormValid();

  bool isFormValid() {
    final bool hasMainEmotion = _selectedMainEmotionIndex != null;
    final bool hasSubEmotions = _selectedSubEmotions.isNotEmpty;
    final bool hasNote = _noteText.trim().isNotEmpty;
    final bool stressChanged = _stressLevel != AppNumbers.defaultStressValue;
    final bool selfAssessmentChanged =
        _selfAssessment != AppNumbers.defaultSelfAssessmentValue;

    return hasMainEmotion &&
        hasSubEmotions &&
        hasNote &&
        stressChanged &&
        selfAssessmentChanged;
  }

  List<EmotionItem> get emotions => AppData.emotions;

  List<String> subEmotionsFor(int emotionIndex) {
    if (emotionIndex < 0 || emotionIndex >= AppData.subEmotions.length) {
      return const [];
    }
    return AppData.subEmotions[emotionIndex];
  }

  void changeTab(int index) {
    if (_selectedTab == index) return;
    _selectedTab = index;
    notifyListeners();
  }

  void selectMainEmotion(int index) {
    if (_selectedMainEmotionIndex == index) return;
    _selectedMainEmotionIndex = index;
    _selectedSubEmotions.clear();
    notifyListeners();
  }

  void toggleSubEmotion(int subIndex) {
    if (_selectedSubEmotions.contains(subIndex)) {
      _selectedSubEmotions.remove(subIndex);
    } else {
      _selectedSubEmotions.add(subIndex);
    }
    notifyListeners();
  }

  void setStressLevel(double value) {
    if (_stressLevel == value) return;
    _stressLevel = value;
    notifyListeners();
  }

  void setSelfAssessment(double value) {
    if (_selfAssessment == value) return;
    _selfAssessment = value;
    notifyListeners();
  }

  void setNoteText(String value) {
    if (_noteText == value) return;
    _noteText = value;
    notifyListeners();
  }
}
