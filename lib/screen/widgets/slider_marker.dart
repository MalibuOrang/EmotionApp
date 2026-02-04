import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class SliderMarkers extends StatelessWidget {
  final int count;

  const SliderMarkers({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final sizes = Theme.of(context).extension<AppSizes>()!;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        count,
        (_) => Container(
          width: sizes.sliderMarkerWidth,
          height: sizes.sliderMarkerHeight,
          decoration: BoxDecoration(
            color: colors.sliderTick,
            borderRadius: BorderRadius.circular(sizes.sliderMarkerRadius),
          ),
        ),
      ),
    );
  }
}
