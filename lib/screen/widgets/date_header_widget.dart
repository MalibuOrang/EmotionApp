import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/date_time_controller.dart';
import '../../theme/app_theme.dart';

class DateHeaderWidget extends StatelessWidget {
  const DateHeaderWidget({super.key});
  @override
  Widget build(BuildContext context) {
    final dateTimeProvider = context.watch<DateTimeController>();
    final theme = Theme.of(context);
    final colors = theme.extension<AppColors>()!;
    final sizes = theme.extension<AppSizes>()!;
    return Container(
      height: sizes.dateHeaderHeight,
      color: colors.background,
      padding: EdgeInsets.symmetric(
        horizontal: sizes.dateHeaderPaddingH,
        vertical: sizes.dateHeaderPaddingV,
      ),
      child: Row(
        children: [
          const Spacer(),
          Text(
            dateTimeProvider.formattedDateTime,
            style: theme.textTheme.titleMedium?.copyWith(
              fontSize: sizes.dateHeaderFontSize,
            ),
          ),
          const Spacer(),
          InkWell(
            onTap: () =>
                context.read<DateTimeController>().chooseDateTime(context),
            child: Icon(
              Icons.event,
              color: theme.iconTheme.color,
              size: theme.iconTheme.size,
            ),
          ),
        ],
      ),
    );
  }
}
