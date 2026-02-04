import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/constants.dart';
import '../controllers/mood_diary_controller.dart';
import '../theme/app_theme.dart';
import 'widgets/date_header_widget.dart';
import 'widgets/emotion_selector_widget.dart';
import 'widgets/notes_widget.dart';
import 'widgets/save_button_widget.dart';
import 'widgets/save_success_dialog.dart';
import 'widgets/slider_widget.dart';
import 'widgets/sub_emotions_chips_widget.dart';
import 'widgets/tab_selector_widget.dart';
import 'statistics_screen.dart';

class MoodDiaryScreen extends StatelessWidget {
  const MoodDiaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MoodDiaryController>();
    final theme = Theme.of(context);
    final sizes = theme.extension<AppSizes>()!;
    theme.extension<AppColors>()!;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const DateHeaderWidget(),
            TabSelectorWidget(
              selectedTab: controller.selectedTab,
              onTabChanged: context.read<MoodDiaryController>().changeTab,
            ),
            Expanded(
              child: IndexedStack(
                index: controller.selectedTab,
                children: [
                  SingleChildScrollView(
                    padding: EdgeInsets.all(sizes.screenPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                            bottom: sizes.sectionTitleBottomPadding,
                          ),
                          child: Text(
                            AppStrings.diaryQuestionTitle,
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        EmotionSelectorWidget(
                          emotions: controller.emotions,
                          selectedEmotionIndex:
                              controller.selectedMainEmotionIndex,
                          onEmotionSelected: context
                              .read<MoodDiaryController>()
                              .selectMainEmotion,
                        ),
                        if (controller.selectedMainEmotionIndex != null)
                          SubEmotionsChipsWidget(
                            subEmotions: controller.subEmotionsFor(
                              controller.selectedMainEmotionIndex!,
                            ),
                            selectedSubEmotions: controller.selectedSubEmotions,
                            onSubEmotionSelected: context
                                .read<MoodDiaryController>()
                                .toggleSubEmotion,
                          ),
                        SizedBox(height: sizes.smallSpacing),
                        CenteredFlutterSlider(
                          title: AppStrings.stressTitle,
                          value: controller.stressLevel,
                          onChanged: context
                              .read<MoodDiaryController>()
                              .setStressLevel,
                          leftLabel: AppStrings.stressLeftLabel,
                          rightLabel: AppStrings.stressRightLabel,
                        ),
                        CenteredFlutterSlider(
                          title: AppStrings.selfAssessmentTitle,
                          value: controller.selfAssessment,
                          onChanged: context
                              .read<MoodDiaryController>()
                              .setSelfAssessment,
                          leftLabel: AppStrings.selfAssessmentLeftLabel,
                          rightLabel: AppStrings.selfAssessmentRightLabel,
                        ),
                        NotesWidget(
                          title: AppStrings.notesTitle,
                          hintText: AppStrings.notesHint,
                          text: controller.noteText,
                          onChanged: context
                              .read<MoodDiaryController>()
                              .setNoteText,
                        ),
                        SaveButtonWidget(
                          title: AppStrings.saveButtonTitle,
                          isActive: controller.isSaveActive,
                          onPressed: controller.isFormValid()
                              ? () {
                                  showDialog(
                                    context: context,
                                    builder: (context) =>
                                        const SaveSuccessDialog(),
                                  );
                                }
                              : null,
                        ),
                      ],
                    ),
                  ),
                  const StatisticsScreen(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
