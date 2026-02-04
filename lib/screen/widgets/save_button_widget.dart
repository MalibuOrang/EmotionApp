import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class SaveButtonWidget extends StatelessWidget {
  final String title;
  final bool isActive;
  final VoidCallback? onPressed;

  const SaveButtonWidget({
    super.key,
    required this.title,
    required this.isActive,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<AppColors>()!;
    final sizes = theme.extension<AppSizes>()!;

    return Container(
      width: double.infinity,
      height: sizes.saveButtonHeight,
      margin: EdgeInsets.symmetric(vertical: sizes.saveButtonMarginV),
      decoration: BoxDecoration(
        color: isActive ? colors.accent : colors.saveButtonInactive,
        borderRadius: BorderRadius.circular(sizes.saveButtonRadius),
      ),
      child: TextButton(
        onPressed: isActive ? onPressed : null,
        child: Text(
          title,
          style: theme.textTheme.titleLarge?.copyWith(
            color: colors.textOnAccent,
            fontSize: sizes.saveButtonFontSize,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
