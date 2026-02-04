import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_emotion_app/screen/widgets/stat_row_widget.dart';
import '../constants/constants.dart';
import '../controllers/mood_diary_controller.dart';
import '../theme/app_theme.dart';
import 'widgets/shadow_container.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sizes = theme.extension<AppSizes>()!;
    final colors = theme.extension<AppColors>()!;
    final controller = context.watch<MoodDiaryController>();

    final String mainEmotionName = controller.selectedMainEmotionIndex == null
        ? '--'
        : controller.emotions[controller.selectedMainEmotionIndex!].name;
    final int subEmotionsCount = controller.selectedSubEmotions.length;
    final String notesPreview = controller.noteText.trim().isEmpty
        ? '--'
        : controller.noteText.trim();

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(sizes.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.statisticsScreenTitle,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: sizes.largeSpacing),
              ShadowContainer(
                backgroundColor: colors.background,
                borderRadius: sizes.sliderContainerRadius,
                shadowColor: colors.shadow,
                shadowOffset: Offset(
                  sizes.sliderShadowOffsetX,
                  sizes.sliderShadowOffsetY,
                ),
                shadowBlur: sizes.sliderShadowBlur,
                shadowSpread: sizes.shadowSpreadRadius,
                child: Padding(
                  padding: EdgeInsets.all(sizes.notesContentPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      StatRowWidget(
                        title: 'Основная эмоция',
                        value: mainEmotionName,
                      ),
                      SizedBox(height: sizes.smallSpacing),
                      StatRowWidget(
                        title: 'Под-эмоции',
                        value: subEmotionsCount == 0
                            ? '--'
                            : subEmotionsCount.toString(),
                      ),
                      SizedBox(height: sizes.smallSpacing),
                      StatRowWidget(
                        title: 'Уровень стресса',
                        value: controller.stressLevel.toStringAsFixed(0),
                      ),
                      SizedBox(height: sizes.smallSpacing),
                      StatRowWidget(
                        title: 'Самооценка',
                        value: controller.selfAssessment.toStringAsFixed(0),
                      ),
                      SizedBox(height: sizes.smallSpacing),
                      StatRowWidget(
                        title: 'Заметка',
                        value: notesPreview,
                        isMultiline: true,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: sizes.largeSpacing),
              Text(
                'Пока показываются текущие данные с формы.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.greyText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
