import 'package:board_datetime_picker/board_datetime_picker.dart';
import 'package:flutter/material.dart';
import '../constants/constants.dart';
import '../theme/app_theme.dart';

class DateTimeController extends ChangeNotifier {
  DateTime? _selectedDateTime;

  DateTime? get selectedDateTime => _selectedDateTime;

  String get formattedDateTime {
    _selectedDateTime ??= DateTime.now();
    final dt = _selectedDateTime!;
    return '${dt.day} '
        '${_getMonthName(dt.month)} '
        '${dt.hour.toString().padLeft(2, '0')}:'
        '${dt.minute.toString().padLeft(2, '0')}';
  }

  void setDateTime(DateTime dateTime) {
    _selectedDateTime = dateTime;
    notifyListeners();
  }

  Future<void> chooseDateTime(BuildContext context) async {
    final colors = Theme.of(context).extension<AppColors>()!;
    final result = await showBoardDateTimePicker(
      context: context,
      pickerType: DateTimePickerType.datetime,
      initialDate: _selectedDateTime ?? DateTime.now(),
      options: BoardDateTimeOptions(
        languages: const BoardPickerLanguages(
          locale: 'ru',
          today: AppStrings.today,
          tomorrow: AppStrings.tomorrow,
          now: AppStrings.now,
        ),
        startDayOfWeek: DateTime.sunday,
        pickerFormat: PickerFormat.ymd,
        activeColor: colors.accent,
        backgroundDecoration: BoxDecoration(color: colors.background),
      ),
    );

    if (result != null) {
      setDateTime(result);
    }
  }

  String _getMonthName(int month) {
    return AppStrings.monthNames[month - 1];
  }
}
