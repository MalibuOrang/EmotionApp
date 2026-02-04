import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class EmotionIcon extends StatelessWidget {
  final String emoji;
  final String label;
  final bool isSelected;

  const EmotionIcon({
    required this.emoji,
    required this.label,
    this.isSelected = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<AppColors>()!;
    final sizes = theme.extension<AppSizes>()!;
    return Column(
      children: [
        Container(
          width: sizes.emojiContainerSize,
          height: sizes.emojiContainerSize,
          decoration: BoxDecoration(
            color: colors.text,
            shape: BoxShape.circle,
            border: isSelected
                ? Border.all(
                    color: colors.accent,
                    width: sizes.emotionCardBorderWidth,
                  )
                : null,
          ),
          child: Center(
            child: Text(
              emoji,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontSize: sizes.emojiFontSize,
              ),
            ),
          ),
        ),
        SizedBox(height: sizes.emojiLabelSpacing),
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontSize: sizes.emojiLabelFontSize,
            color: colors.textOnAccent,
          ),
        ),
      ],
    );
  }
}
