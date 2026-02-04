class EmotionItem {
  final String iconPath;
  final String name;

  const EmotionItem({required this.iconPath, required this.name});
}

class AppStrings {
  static const String appTitle = 'Дневник настроения';
  static const String diaryTabTitle = 'Дневник настроения';
  static const String statisticsTabTitle = 'Статистика';
  static const String diaryQuestionTitle = 'Что чувствуешь?';
  static const String stressTitle = 'Уровень стресса';
  static const String stressLeftLabel = 'Низкий';
  static const String stressRightLabel = 'Высокий';
  static const String selfAssessmentTitle = 'Самооценка';
  static const String selfAssessmentLeftLabel = 'Неуверенность';
  static const String selfAssessmentRightLabel = 'Уверенность';
  static const String notesTitle = 'Заметки';
  static const String notesHint = 'Введите заметку';
  static const String saveButtonTitle = 'Сохранить';
  static const String saveSuccessMessage = 'Данные успешно сохранены';
  static const String statisticsScreenTitle = 'Экран статистики';
  static const String datePlaceholder = '-- -- --:--';
  static const String today = 'Сегодня';
  static const String tomorrow = 'Завтра';
  static const String now = 'Сейчас';

  static const List<String> monthNames = [
    'января',
    'февраля',
    'марта',
    'апреля',
    'мая',
    'июня',
    'июля',
    'августа',
    'сентября',
    'октября',
    'ноября',
    'декабря',
  ];
}

class AppAssets {
  static const String tabDiaryIcon = 'assets/svg/Icons.svg';
  static const String tabStatisticsIcon = 'assets/svg/Group.svg';
}

class AppNumbers {
  static const int diaryTabIndex = 0;
  static const int statisticsTabIndex = 1;
  static const double sliderMin = -5;
  static const double sliderMax = 5;
  static const double sliderStep = 1;
  static const double sliderNeutralValue = 0;
  static const double sliderNeutralThreshold = 1;
  static const int sliderMarkersCount = 6;
  static const double defaultStressValue = 0;
  static const double defaultSelfAssessmentValue = 0;
}

class AppData {
  static const List<EmotionItem> emotions = [
    EmotionItem(iconPath: 'assets/images/1.png', name: 'Радость'),
    EmotionItem(iconPath: 'assets/images/2.png', name: 'Страх'),
    EmotionItem(iconPath: 'assets/images/3.png', name: 'Бешенство'),
    EmotionItem(iconPath: 'assets/images/4.png', name: 'Грусть'),
    EmotionItem(iconPath: 'assets/images/5.png', name: 'Спокойствие'),
    EmotionItem(iconPath: 'assets/images/6.png', name: 'Сила'),
  ];

  static const List<List<String>> subEmotions = [
    ['Возбуждение', 'Восторг', 'Игривость', 'Ликование'],
    ['Беспокойство', 'Паника', 'Тревога', 'Опасение'],
    ['Злость', 'Ярость', 'Негодование', 'Гнев'],
    ['Уныние', 'Тоска', 'Угнетение', 'Апатия'],
    ['Умиротворение', 'Равновесие', 'Покой', 'Удовлетворение'],
    ['Решимость', 'Смелость', 'Уверенность', 'Мощь'],
  ];
}
