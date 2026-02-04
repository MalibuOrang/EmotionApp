import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'shadow_container.dart';

class SubEmotionsChipsWidget extends StatelessWidget {
  final List<String> subEmotions;
  final Set<int> selectedSubEmotions;
  final ValueChanged<int> onSubEmotionSelected;

  const SubEmotionsChipsWidget({
    super.key,
    required this.subEmotions,
    required this.selectedSubEmotions,
    required this.onSubEmotionSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<AppColors>()!;
    final sizes = theme.extension<AppSizes>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: sizes.subEmotionSpacingTop),
        Wrap(
          spacing: sizes.subEmotionWrapSpacing,
          runSpacing: sizes.subEmotionWrapSpacing,
          children: subEmotions.asMap().entries.map((entry) {
            final index = entry.key;
            final emotion = entry.value;
            final isSelected = selectedSubEmotions.contains(index);
            return ShadowContainer(
              backgroundColor: colors.transparent,
              borderRadius: sizes.subEmotionChipRadius,
              shadowColor: colors.shadow,
              shadowOffset: Offset(
                sizes.emotionCardShadowOffsetX,
                sizes.emotionCardShadowOffsetY,
              ),
              shadowBlur: sizes.emotionCardShadowBlur,
              shadowSpread: sizes.shadowSpreadRadius,
              child: ChoiceChip(
                label: Text(
                  emotion,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: isSelected ? colors.textOnAccent : colors.text,
                    fontSize: sizes.subEmotionChipFontSize,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                selected: isSelected,
                onSelected: (_) => onSubEmotionSelected(index),
                selectedColor: colors.accent,
                backgroundColor: colors.background,
                showCheckmark: false,
                side: BorderSide.none,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    sizes.subEmotionChipRadius,
                  ),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: sizes.subEmotionChipHPadding,
                  vertical: sizes.subEmotionChipVPadding,
                ),
              ),
            );
          }).toList(),
        ),
        SizedBox(height: sizes.largeSpacing),
      ],
    );
  }
}
