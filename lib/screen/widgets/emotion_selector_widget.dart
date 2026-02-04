import 'package:flutter/material.dart';
import '../../constants/constants.dart';
import '../../theme/app_theme.dart';
import 'shadow_container.dart';

class EmotionSelectorWidget extends StatelessWidget {
  final List<EmotionItem> emotions;
  final int? selectedEmotionIndex;
  final ValueChanged<int>? onEmotionSelected;

  const EmotionSelectorWidget({
    super.key,
    required this.emotions,
    this.selectedEmotionIndex,
    this.onEmotionSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<AppColors>()!;
    final sizes = theme.extension<AppSizes>()!;

    return SizedBox(
      height: sizes.emotionListHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: emotions.length,
        separatorBuilder: (_, _) => SizedBox(width: sizes.mediumSpacing),
        itemBuilder: (context, index) {
          final emotion = emotions[index];
          final isSelected = selectedEmotionIndex == index;

          return GestureDetector(
            onTap: () => onEmotionSelected?.call(index),
            child: ShadowContainer(
              width: sizes.emotionCardWidth,
              backgroundColor: theme.cardColor,
              borderRadius: sizes.emotionCardRadius,
              border: Border.all(
                color: isSelected ? colors.accent : colors.transparent,
                width: sizes.emotionCardBorderWidth,
              ),
              shadowColor: colors.shadow,
              shadowOffset: Offset(
                sizes.emotionCardShadowOffsetX,
                sizes.emotionCardShadowOffsetY,
              ),
              shadowBlur: sizes.emotionCardShadowBlur,
              shadowSpread: sizes.shadowSpreadRadius,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: sizes.emotionIconPaddingV,
                    ),
                    child: Image.asset(
                      emotion.iconPath,
                      width: sizes.emotionIconSize,
                      height: sizes.emotionIconSize,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Text(
                    emotion.name,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: sizes.emotionLabelFontSize,
                      color: colors.text,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
