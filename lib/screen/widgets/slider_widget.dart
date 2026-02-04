import 'package:flutter/material.dart';
import 'package:flutter_xlider/flutter_xlider.dart';
import '../../constants/constants.dart';
import '../../theme/app_theme.dart';
import 'shadow_container.dart';
import 'slider_marker.dart';

class CenteredFlutterSlider extends StatelessWidget {
  final String title;
  final double value;
  final ValueChanged<double> onChanged;
  final String leftLabel;
  final String rightLabel;

  const CenteredFlutterSlider({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    required this.leftLabel,
    required this.rightLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<AppColors>()!;
    final sizes = theme.extension<AppSizes>()!;

    final bool isNeutral = value == AppNumbers.sliderNeutralValue;
    final Color markerColor = isNeutral
        ? colors.sliderInactiveMarker
        : colors.sliderActiveMarker;
    final Color trackBarColor = value.abs() < AppNumbers.sliderNeutralThreshold
        ? colors.sliderInactiveTrack
        : colors.sliderActiveTrack;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: sizes.sliderTitleSpacing),
        LayoutBuilder(
          builder: (context, constraints) {
            final containerWidth = constraints.maxWidth.isFinite
                ? constraints.maxWidth
                : sizes.sliderContainerWidth;
            return ShadowContainer(
              width: containerWidth,
              height: sizes.sliderContainerHeight,
              padding: EdgeInsets.symmetric(
                horizontal: sizes.sliderContainerPaddingH,
              ),
              backgroundColor: colors.background,
              borderRadius: sizes.sliderContainerRadius,
              shadowColor: colors.shadow,
              shadowOffset: Offset(
                sizes.sliderShadowOffsetX,
                sizes.sliderShadowOffsetY,
              ),
              shadowBlur: sizes.sliderShadowBlur,
              shadowSpread: sizes.shadowSpreadRadius,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: sizes.sliderStackHeight,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          top: sizes.sliderMarkersTop,
                          left: sizes.sliderMarkersInset,
                          right: sizes.sliderMarkersInset,
                          child: SliderMarkers(
                            count: AppNumbers.sliderMarkersCount,
                          ),
                        ),
                        FlutterSlider(
                          values: [value],
                          min: AppNumbers.sliderMin,
                          max: AppNumbers.sliderMax,
                          step: FlutterSliderStep(step: AppNumbers.sliderStep),
                          centeredOrigin: true,
                          handler: FlutterSliderHandler(
                            decoration: const BoxDecoration(),
                            child: Container(
                              width: sizes.sliderHandlerSize,
                              height: sizes.sliderHandlerSize,
                              decoration: BoxDecoration(
                                color: markerColor,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: colors.background,
                                  width: sizes.sliderHandlerBorderWidth,
                                ),
                              ),
                            ),
                          ),
                          trackBar: FlutterSliderTrackBar(
                            activeTrackBarHeight: sizes.sliderTrackHeight,
                            inactiveTrackBarHeight: sizes.sliderTrackHeight,
                            activeTrackBar: BoxDecoration(
                              color: trackBarColor,
                              borderRadius: BorderRadius.circular(
                                sizes.sliderTrackHeight,
                              ),
                            ),
                            inactiveTrackBar: BoxDecoration(
                              color: colors.sliderInactiveTrack,
                              borderRadius: BorderRadius.circular(
                                sizes.sliderTrackHeight,
                              ),
                            ),
                          ),
                          onDragging: (handlerIndex, lowerValue, upperValue) {
                            onChanged(lowerValue);
                          },
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        leftLabel,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: sizes.sliderLabelFontSize,
                          color: colors.greyText,
                        ),
                      ),
                      Text(
                        rightLabel,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: sizes.sliderLabelFontSize,
                          color: colors.greyText,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
        SizedBox(height: sizes.largeSpacing),
      ],
    );
  }
}
