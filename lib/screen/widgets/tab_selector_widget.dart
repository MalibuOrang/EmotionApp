import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../constants/constants.dart';
import '../../theme/app_theme.dart';

class TabSelectorWidget extends StatelessWidget {
  final int selectedTab;
  final ValueChanged<int> onTabChanged;

  const TabSelectorWidget({
    super.key,
    required this.selectedTab,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<AppColors>()!;
    final sizes = theme.extension<AppSizes>()!;

    return Container(
      height: sizes.tabHeight,
      margin: EdgeInsets.symmetric(
        horizontal: sizes.tabMarginH,
        vertical: sizes.tabMarginV,
      ),
      decoration: BoxDecoration(
        color: colors.tabBackground,
        borderRadius: BorderRadius.circular(sizes.tabRadius),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => onTabChanged(AppNumbers.diaryTabIndex),
              child: Container(
                decoration: BoxDecoration(
                  color: selectedTab == 0 ? colors.accent : colors.transparent,
                  borderRadius: BorderRadius.circular(sizes.tabRadius),
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        AppAssets.tabDiaryIcon,
                        width: sizes.tabIconSize,
                        height: sizes.tabIconSize,
                      ),
                      SizedBox(width: sizes.tabIconTextSpacing),
                      Text(
                        AppStrings.diaryTabTitle,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: selectedTab == 0
                              ? colors.textOnAccent
                              : colors.greyText,
                          fontSize: sizes.emojiLabelFontSize,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => onTabChanged(AppNumbers.statisticsTabIndex),
              child: Container(
                decoration: BoxDecoration(
                  color: selectedTab == 1 ? colors.accent : colors.transparent,
                  borderRadius: BorderRadius.circular(sizes.tabRadius),
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        AppAssets.tabStatisticsIcon,
                        width: sizes.tabIconSize,
                        height: sizes.tabIconSize,
                      ),
                      SizedBox(width: sizes.tabIconTextSpacing),
                      Text(
                        AppStrings.statisticsTabTitle,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: selectedTab == 1
                              ? colors.textOnAccent
                              : colors.greyText,
                          fontSize: sizes.emojiLabelFontSize,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
