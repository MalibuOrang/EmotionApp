import 'package:flutter/material.dart';
import '../../constants/constants.dart';
import '../../theme/app_theme.dart';

class SaveSuccessDialog extends StatelessWidget {
  const SaveSuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<AppColors>()!;
    final sizes = theme.extension<AppSizes>()!;
    return Dialog(
      backgroundColor: colors.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(sizes.bottomSheetRadius),
      ),
      child: Padding(
        padding: EdgeInsets.all(sizes.bottomSheetPadding),
        child: Row(
          children: [
            Text(
              AppStrings.saveSuccessMessage,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: colors.text,
                fontSize: 15,
              ),
            ),
            Icon(Icons.check_box, color: AppTheme.checkIconColor),
          ],
        ),
      ),
    );
  }
}
