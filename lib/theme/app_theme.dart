import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  final Color accent;
  final Color background;
  final Color greyText;
  final Color text;
  final Color textOnAccent;
  final Color lightGrey;
  final Color darkGrey;
  final Color tabBackground;
  final Color shadow;
  final Color sliderTick;
  final Color sliderInactiveTrack;
  final Color sliderActiveTrack;
  final Color sliderInactiveMarker;
  final Color sliderActiveMarker;
  final Color saveButtonInactive;
  final Color transparent;

  const AppColors({
    required this.accent,
    required this.background,
    required this.greyText,
    required this.text,
    required this.textOnAccent,
    required this.lightGrey,
    required this.darkGrey,
    required this.tabBackground,
    required this.shadow,
    required this.sliderTick,
    required this.sliderInactiveTrack,
    required this.sliderActiveTrack,
    required this.sliderInactiveMarker,
    required this.sliderActiveMarker,
    required this.saveButtonInactive,
    required this.transparent,
  });

  @override
  AppColors copyWith({
    Color? accent,
    Color? background,
    Color? greyText,
    Color? text,
    Color? textOnAccent,
    Color? lightGrey,
    Color? darkGrey,
    Color? tabBackground,
    Color? shadow,
    Color? sliderTick,
    Color? sliderInactiveTrack,
    Color? sliderActiveTrack,
    Color? sliderInactiveMarker,
    Color? sliderActiveMarker,
    Color? saveButtonInactive,
    Color? transparent,
  }) {
    return AppColors(
      accent: accent ?? this.accent,
      background: background ?? this.background,
      greyText: greyText ?? this.greyText,
      text: text ?? this.text,
      textOnAccent: textOnAccent ?? this.textOnAccent,
      lightGrey: lightGrey ?? this.lightGrey,
      darkGrey: darkGrey ?? this.darkGrey,
      tabBackground: tabBackground ?? this.tabBackground,
      shadow: shadow ?? this.shadow,
      sliderTick: sliderTick ?? this.sliderTick,
      sliderInactiveTrack: sliderInactiveTrack ?? this.sliderInactiveTrack,
      sliderActiveTrack: sliderActiveTrack ?? this.sliderActiveTrack,
      sliderInactiveMarker: sliderInactiveMarker ?? this.sliderInactiveMarker,
      sliderActiveMarker: sliderActiveMarker ?? this.sliderActiveMarker,
      saveButtonInactive: saveButtonInactive ?? this.saveButtonInactive,
      transparent: transparent ?? this.transparent,
    );
  }

  @override
  ThemeExtension<AppColors> lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      accent: Color.lerp(accent, other.accent, t)!,
      background: Color.lerp(background, other.background, t)!,
      greyText: Color.lerp(greyText, other.greyText, t)!,
      text: Color.lerp(text, other.text, t)!,
      textOnAccent: Color.lerp(textOnAccent, other.textOnAccent, t)!,
      lightGrey: Color.lerp(lightGrey, other.lightGrey, t)!,
      darkGrey: Color.lerp(darkGrey, other.darkGrey, t)!,
      tabBackground: Color.lerp(tabBackground, other.tabBackground, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      sliderTick: Color.lerp(sliderTick, other.sliderTick, t)!,
      sliderInactiveTrack: Color.lerp(
        sliderInactiveTrack,
        other.sliderInactiveTrack,
        t,
      )!,
      sliderActiveTrack: Color.lerp(
        sliderActiveTrack,
        other.sliderActiveTrack,
        t,
      )!,
      sliderInactiveMarker: Color.lerp(
        sliderInactiveMarker,
        other.sliderInactiveMarker,
        t,
      )!,
      sliderActiveMarker: Color.lerp(
        sliderActiveMarker,
        other.sliderActiveMarker,
        t,
      )!,
      saveButtonInactive: Color.lerp(
        saveButtonInactive,
        other.saveButtonInactive,
        t,
      )!,
      transparent: Color.lerp(transparent, other.transparent, t)!,
    );
  }
}

@immutable
class AppSizes extends ThemeExtension<AppSizes> {
  final double dateHeaderHeight;
  final double dateHeaderPaddingH;
  final double dateHeaderPaddingV;
  final double dateHeaderFontSize;
  final double screenPadding;
  final double sectionTitleBottomPadding;
  final double tabHeight;
  final double tabMarginH;
  final double tabMarginV;
  final double tabRadius;
  final double tabIconSize;
  final double tabIconTextSpacing;
  final double emotionListHeight;
  final double emotionCardWidth;
  final double emotionCardRadius;
  final double emotionCardBorderWidth;
  final double emotionIconSize;
  final double emotionIconPaddingV;
  final double emotionLabelFontSize;
  final double emotionCardShadowBlur;
  final double emotionCardShadowOffsetX;
  final double emotionCardShadowOffsetY;
  final double shadowSpreadRadius;
  final double subEmotionSpacingTop;
  final double subEmotionWrapSpacing;
  final double subEmotionChipHPadding;
  final double subEmotionChipVPadding;
  final double subEmotionChipRadius;
  final double subEmotionChipFontSize;
  final double subEmotionChipShadowBlur;
  final double subEmotionChipShadowOffsetX;
  final double subEmotionChipShadowOffsetY;
  final double sliderTitleSpacing;
  final double sliderContainerWidth;
  final double sliderContainerHeight;
  final double sliderContainerPaddingH;
  final double sliderContainerRadius;
  final double sliderShadowBlur;
  final double sliderShadowOffsetX;
  final double sliderShadowOffsetY;
  final double sliderStackHeight;
  final double sliderMarkersTop;
  final double sliderMarkersInset;
  final double sliderMarkerWidth;
  final double sliderMarkerHeight;
  final double sliderMarkerRadius;
  final double sliderHandlerSize;
  final double sliderHandlerBorderWidth;
  final double sliderTrackHeight;
  final double sliderLabelFontSize;
  final double notesTitleBottomSpacing;
  final double notesContainerRadius;
  final double notesContentPadding;
  final int notesMinLines;
  final double saveButtonHeight;
  final double saveButtonMarginV;
  final double saveButtonRadius;
  final double saveButtonFontSize;
  final double bottomSheetPadding;
  final double bottomSheetRadius;
  final double emojiContainerSize;
  final double emojiFontSize;
  final double emojiLabelSpacing;
  final double emojiLabelFontSize;
  final double statsFontSize;
  final double smallSpacing;
  final double mediumSpacing;
  final double largeSpacing;

  const AppSizes({
    required this.dateHeaderHeight,
    required this.dateHeaderPaddingH,
    required this.dateHeaderPaddingV,
    required this.dateHeaderFontSize,
    required this.screenPadding,
    required this.sectionTitleBottomPadding,
    required this.tabHeight,
    required this.tabMarginH,
    required this.tabMarginV,
    required this.tabRadius,
    required this.tabIconSize,
    required this.tabIconTextSpacing,
    required this.emotionListHeight,
    required this.emotionCardWidth,
    required this.emotionCardRadius,
    required this.emotionCardBorderWidth,
    required this.emotionIconSize,
    required this.emotionIconPaddingV,
    required this.emotionLabelFontSize,
    required this.emotionCardShadowBlur,
    required this.emotionCardShadowOffsetX,
    required this.emotionCardShadowOffsetY,
    required this.shadowSpreadRadius,
    required this.subEmotionSpacingTop,
    required this.subEmotionWrapSpacing,
    required this.subEmotionChipHPadding,
    required this.subEmotionChipVPadding,
    required this.subEmotionChipRadius,
    required this.subEmotionChipFontSize,
    required this.subEmotionChipShadowBlur,
    required this.subEmotionChipShadowOffsetX,
    required this.subEmotionChipShadowOffsetY,
    required this.sliderTitleSpacing,
    required this.sliderContainerWidth,
    required this.sliderContainerHeight,
    required this.sliderContainerPaddingH,
    required this.sliderContainerRadius,
    required this.sliderShadowBlur,
    required this.sliderShadowOffsetX,
    required this.sliderShadowOffsetY,
    required this.sliderStackHeight,
    required this.sliderMarkersTop,
    required this.sliderMarkersInset,
    required this.sliderMarkerWidth,
    required this.sliderMarkerHeight,
    required this.sliderMarkerRadius,
    required this.sliderHandlerSize,
    required this.sliderHandlerBorderWidth,
    required this.sliderTrackHeight,
    required this.sliderLabelFontSize,
    required this.notesTitleBottomSpacing,
    required this.notesContainerRadius,
    required this.notesContentPadding,
    required this.notesMinLines,
    required this.saveButtonHeight,
    required this.saveButtonMarginV,
    required this.saveButtonRadius,
    required this.saveButtonFontSize,
    required this.bottomSheetPadding,
    required this.bottomSheetRadius,
    required this.emojiContainerSize,
    required this.emojiFontSize,
    required this.emojiLabelSpacing,
    required this.emojiLabelFontSize,
    required this.statsFontSize,
    required this.smallSpacing,
    required this.mediumSpacing,
    required this.largeSpacing,
  });

  @override
  AppSizes copyWith({
    double? dateHeaderHeight,
    double? dateHeaderPaddingH,
    double? dateHeaderPaddingV,
    double? dateHeaderFontSize,
    double? screenPadding,
    double? sectionTitleBottomPadding,
    double? tabHeight,
    double? tabMarginH,
    double? tabMarginV,
    double? tabRadius,
    double? tabIconSize,
    double? tabIconTextSpacing,
    double? emotionListHeight,
    double? emotionCardWidth,
    double? emotionCardRadius,
    double? emotionCardBorderWidth,
    double? emotionIconSize,
    double? emotionIconPaddingV,
    double? emotionLabelFontSize,
    double? emotionCardShadowBlur,
    double? emotionCardShadowOffsetX,
    double? emotionCardShadowOffsetY,
    double? shadowSpreadRadius,
    double? subEmotionSpacingTop,
    double? subEmotionWrapSpacing,
    double? subEmotionChipHPadding,
    double? subEmotionChipVPadding,
    double? subEmotionChipRadius,
    double? subEmotionChipFontSize,
    double? subEmotionChipShadowBlur,
    double? subEmotionChipShadowOffsetX,
    double? subEmotionChipShadowOffsetY,
    double? sliderTitleSpacing,
    double? sliderContainerWidth,
    double? sliderContainerHeight,
    double? sliderContainerPaddingH,
    double? sliderContainerRadius,
    double? sliderShadowBlur,
    double? sliderShadowOffsetX,
    double? sliderShadowOffsetY,
    double? sliderStackHeight,
    double? sliderMarkersTop,
    double? sliderMarkersInset,
    double? sliderMarkerWidth,
    double? sliderMarkerHeight,
    double? sliderMarkerRadius,
    double? sliderHandlerSize,
    double? sliderHandlerBorderWidth,
    double? sliderTrackHeight,
    double? sliderLabelFontSize,
    double? notesTitleBottomSpacing,
    double? notesContainerRadius,
    double? notesContentPadding,
    int? notesMinLines,
    double? saveButtonHeight,
    double? saveButtonMarginV,
    double? saveButtonRadius,
    double? saveButtonFontSize,
    double? bottomSheetPadding,
    double? bottomSheetRadius,
    double? emojiContainerSize,
    double? emojiFontSize,
    double? emojiLabelSpacing,
    double? emojiLabelFontSize,
    double? statsFontSize,
    double? smallSpacing,
    double? mediumSpacing,
    double? largeSpacing,
  }) {
    return AppSizes(
      dateHeaderHeight: dateHeaderHeight ?? this.dateHeaderHeight,
      dateHeaderPaddingH: dateHeaderPaddingH ?? this.dateHeaderPaddingH,
      dateHeaderPaddingV: dateHeaderPaddingV ?? this.dateHeaderPaddingV,
      dateHeaderFontSize: dateHeaderFontSize ?? this.dateHeaderFontSize,
      screenPadding: screenPadding ?? this.screenPadding,
      sectionTitleBottomPadding:
          sectionTitleBottomPadding ?? this.sectionTitleBottomPadding,
      tabHeight: tabHeight ?? this.tabHeight,
      tabMarginH: tabMarginH ?? this.tabMarginH,
      tabMarginV: tabMarginV ?? this.tabMarginV,
      tabRadius: tabRadius ?? this.tabRadius,
      tabIconSize: tabIconSize ?? this.tabIconSize,
      tabIconTextSpacing: tabIconTextSpacing ?? this.tabIconTextSpacing,
      emotionListHeight: emotionListHeight ?? this.emotionListHeight,
      emotionCardWidth: emotionCardWidth ?? this.emotionCardWidth,
      emotionCardRadius: emotionCardRadius ?? this.emotionCardRadius,
      emotionCardBorderWidth:
          emotionCardBorderWidth ?? this.emotionCardBorderWidth,
      emotionIconSize: emotionIconSize ?? this.emotionIconSize,
      emotionIconPaddingV: emotionIconPaddingV ?? this.emotionIconPaddingV,
      emotionLabelFontSize: emotionLabelFontSize ?? this.emotionLabelFontSize,
      emotionCardShadowBlur:
          emotionCardShadowBlur ?? this.emotionCardShadowBlur,
      emotionCardShadowOffsetX:
          emotionCardShadowOffsetX ?? this.emotionCardShadowOffsetX,
      emotionCardShadowOffsetY:
          emotionCardShadowOffsetY ?? this.emotionCardShadowOffsetY,
      shadowSpreadRadius: shadowSpreadRadius ?? this.shadowSpreadRadius,
      subEmotionSpacingTop: subEmotionSpacingTop ?? this.subEmotionSpacingTop,
      subEmotionWrapSpacing:
          subEmotionWrapSpacing ?? this.subEmotionWrapSpacing,
      subEmotionChipHPadding:
          subEmotionChipHPadding ?? this.subEmotionChipHPadding,
      subEmotionChipVPadding:
          subEmotionChipVPadding ?? this.subEmotionChipVPadding,
      subEmotionChipRadius: subEmotionChipRadius ?? this.subEmotionChipRadius,
      subEmotionChipFontSize:
          subEmotionChipFontSize ?? this.subEmotionChipFontSize,
      subEmotionChipShadowBlur:
          subEmotionChipShadowBlur ?? this.subEmotionChipShadowBlur,
      subEmotionChipShadowOffsetX:
          subEmotionChipShadowOffsetX ?? this.subEmotionChipShadowOffsetX,
      subEmotionChipShadowOffsetY:
          subEmotionChipShadowOffsetY ?? this.subEmotionChipShadowOffsetY,
      sliderTitleSpacing: sliderTitleSpacing ?? this.sliderTitleSpacing,
      sliderContainerWidth: sliderContainerWidth ?? this.sliderContainerWidth,
      sliderContainerHeight:
          sliderContainerHeight ?? this.sliderContainerHeight,
      sliderContainerPaddingH:
          sliderContainerPaddingH ?? this.sliderContainerPaddingH,
      sliderContainerRadius:
          sliderContainerRadius ?? this.sliderContainerRadius,
      sliderShadowBlur: sliderShadowBlur ?? this.sliderShadowBlur,
      sliderShadowOffsetX: sliderShadowOffsetX ?? this.sliderShadowOffsetX,
      sliderShadowOffsetY: sliderShadowOffsetY ?? this.sliderShadowOffsetY,
      sliderStackHeight: sliderStackHeight ?? this.sliderStackHeight,
      sliderMarkersTop: sliderMarkersTop ?? this.sliderMarkersTop,
      sliderMarkersInset: sliderMarkersInset ?? this.sliderMarkersInset,
      sliderMarkerWidth: sliderMarkerWidth ?? this.sliderMarkerWidth,
      sliderMarkerHeight: sliderMarkerHeight ?? this.sliderMarkerHeight,
      sliderMarkerRadius: sliderMarkerRadius ?? this.sliderMarkerRadius,
      sliderHandlerSize: sliderHandlerSize ?? this.sliderHandlerSize,
      sliderHandlerBorderWidth:
          sliderHandlerBorderWidth ?? this.sliderHandlerBorderWidth,
      sliderTrackHeight: sliderTrackHeight ?? this.sliderTrackHeight,
      sliderLabelFontSize: sliderLabelFontSize ?? this.sliderLabelFontSize,
      notesTitleBottomSpacing:
          notesTitleBottomSpacing ?? this.notesTitleBottomSpacing,
      notesContainerRadius: notesContainerRadius ?? this.notesContainerRadius,
      notesContentPadding: notesContentPadding ?? this.notesContentPadding,
      notesMinLines: notesMinLines ?? this.notesMinLines,
      saveButtonHeight: saveButtonHeight ?? this.saveButtonHeight,
      saveButtonMarginV: saveButtonMarginV ?? this.saveButtonMarginV,
      saveButtonRadius: saveButtonRadius ?? this.saveButtonRadius,
      saveButtonFontSize: saveButtonFontSize ?? this.saveButtonFontSize,
      bottomSheetPadding: bottomSheetPadding ?? this.bottomSheetPadding,
      bottomSheetRadius: bottomSheetRadius ?? this.bottomSheetRadius,
      emojiContainerSize: emojiContainerSize ?? this.emojiContainerSize,
      emojiFontSize: emojiFontSize ?? this.emojiFontSize,
      emojiLabelSpacing: emojiLabelSpacing ?? this.emojiLabelSpacing,
      emojiLabelFontSize: emojiLabelFontSize ?? this.emojiLabelFontSize,
      statsFontSize: statsFontSize ?? this.statsFontSize,
      smallSpacing: smallSpacing ?? this.smallSpacing,
      mediumSpacing: mediumSpacing ?? this.mediumSpacing,
      largeSpacing: largeSpacing ?? this.largeSpacing,
    );
  }

  @override
  ThemeExtension<AppSizes> lerp(ThemeExtension<AppSizes>? other, double t) {
    if (other is! AppSizes) return this;
    double lerp(double a, double b) => lerpDouble(a, b, t)!;
    return AppSizes(
      dateHeaderHeight: lerp(dateHeaderHeight, other.dateHeaderHeight),
      dateHeaderPaddingH: lerp(dateHeaderPaddingH, other.dateHeaderPaddingH),
      dateHeaderPaddingV: lerp(dateHeaderPaddingV, other.dateHeaderPaddingV),
      dateHeaderFontSize: lerp(dateHeaderFontSize, other.dateHeaderFontSize),
      screenPadding: lerp(screenPadding, other.screenPadding),
      sectionTitleBottomPadding: lerp(
        sectionTitleBottomPadding,
        other.sectionTitleBottomPadding,
      ),
      tabHeight: lerp(tabHeight, other.tabHeight),
      tabMarginH: lerp(tabMarginH, other.tabMarginH),
      tabMarginV: lerp(tabMarginV, other.tabMarginV),
      tabRadius: lerp(tabRadius, other.tabRadius),
      tabIconSize: lerp(tabIconSize, other.tabIconSize),
      tabIconTextSpacing: lerp(tabIconTextSpacing, other.tabIconTextSpacing),
      emotionListHeight: lerp(emotionListHeight, other.emotionListHeight),
      emotionCardWidth: lerp(emotionCardWidth, other.emotionCardWidth),
      emotionCardRadius: lerp(emotionCardRadius, other.emotionCardRadius),
      emotionCardBorderWidth: lerp(
        emotionCardBorderWidth,
        other.emotionCardBorderWidth,
      ),
      emotionIconSize: lerp(emotionIconSize, other.emotionIconSize),
      emotionIconPaddingV: lerp(emotionIconPaddingV, other.emotionIconPaddingV),
      emotionLabelFontSize: lerp(
        emotionLabelFontSize,
        other.emotionLabelFontSize,
      ),
      emotionCardShadowBlur: lerp(
        emotionCardShadowBlur,
        other.emotionCardShadowBlur,
      ),
      emotionCardShadowOffsetX: lerp(
        emotionCardShadowOffsetX,
        other.emotionCardShadowOffsetX,
      ),
      emotionCardShadowOffsetY: lerp(
        emotionCardShadowOffsetY,
        other.emotionCardShadowOffsetY,
      ),
      shadowSpreadRadius: lerp(shadowSpreadRadius, other.shadowSpreadRadius),
      subEmotionSpacingTop: lerp(
        subEmotionSpacingTop,
        other.subEmotionSpacingTop,
      ),
      subEmotionWrapSpacing: lerp(
        subEmotionWrapSpacing,
        other.subEmotionWrapSpacing,
      ),
      subEmotionChipHPadding: lerp(
        subEmotionChipHPadding,
        other.subEmotionChipHPadding,
      ),
      subEmotionChipVPadding: lerp(
        subEmotionChipVPadding,
        other.subEmotionChipVPadding,
      ),
      subEmotionChipRadius: lerp(
        subEmotionChipRadius,
        other.subEmotionChipRadius,
      ),
      subEmotionChipFontSize: lerp(
        subEmotionChipFontSize,
        other.subEmotionChipFontSize,
      ),
      subEmotionChipShadowBlur: lerp(
        subEmotionChipShadowBlur,
        other.subEmotionChipShadowBlur,
      ),
      subEmotionChipShadowOffsetX: lerp(
        subEmotionChipShadowOffsetX,
        other.subEmotionChipShadowOffsetX,
      ),
      subEmotionChipShadowOffsetY: lerp(
        subEmotionChipShadowOffsetY,
        other.subEmotionChipShadowOffsetY,
      ),
      sliderTitleSpacing: lerp(sliderTitleSpacing, other.sliderTitleSpacing),
      sliderContainerWidth: lerp(
        sliderContainerWidth,
        other.sliderContainerWidth,
      ),
      sliderContainerHeight: lerp(
        sliderContainerHeight,
        other.sliderContainerHeight,
      ),
      sliderContainerPaddingH: lerp(
        sliderContainerPaddingH,
        other.sliderContainerPaddingH,
      ),
      sliderContainerRadius: lerp(
        sliderContainerRadius,
        other.sliderContainerRadius,
      ),
      sliderShadowBlur: lerp(sliderShadowBlur, other.sliderShadowBlur),
      sliderShadowOffsetX: lerp(sliderShadowOffsetX, other.sliderShadowOffsetX),
      sliderShadowOffsetY: lerp(sliderShadowOffsetY, other.sliderShadowOffsetY),
      sliderStackHeight: lerp(sliderStackHeight, other.sliderStackHeight),
      sliderMarkersTop: lerp(sliderMarkersTop, other.sliderMarkersTop),
      sliderMarkersInset: lerp(sliderMarkersInset, other.sliderMarkersInset),
      sliderMarkerWidth: lerp(sliderMarkerWidth, other.sliderMarkerWidth),
      sliderMarkerHeight: lerp(sliderMarkerHeight, other.sliderMarkerHeight),
      sliderMarkerRadius: lerp(sliderMarkerRadius, other.sliderMarkerRadius),
      sliderHandlerSize: lerp(sliderHandlerSize, other.sliderHandlerSize),
      sliderHandlerBorderWidth: lerp(
        sliderHandlerBorderWidth,
        other.sliderHandlerBorderWidth,
      ),
      sliderTrackHeight: lerp(sliderTrackHeight, other.sliderTrackHeight),
      sliderLabelFontSize: lerp(sliderLabelFontSize, other.sliderLabelFontSize),
      notesTitleBottomSpacing: lerp(
        notesTitleBottomSpacing,
        other.notesTitleBottomSpacing,
      ),
      notesContainerRadius: lerp(
        notesContainerRadius,
        other.notesContainerRadius,
      ),
      notesContentPadding: lerp(notesContentPadding, other.notesContentPadding),
      notesMinLines: other.notesMinLines,
      saveButtonHeight: lerp(saveButtonHeight, other.saveButtonHeight),
      saveButtonMarginV: lerp(saveButtonMarginV, other.saveButtonMarginV),
      saveButtonRadius: lerp(saveButtonRadius, other.saveButtonRadius),
      saveButtonFontSize: lerp(saveButtonFontSize, other.saveButtonFontSize),
      bottomSheetPadding: lerp(bottomSheetPadding, other.bottomSheetPadding),
      bottomSheetRadius: lerp(bottomSheetRadius, other.bottomSheetRadius),
      emojiContainerSize: lerp(emojiContainerSize, other.emojiContainerSize),
      emojiFontSize: lerp(emojiFontSize, other.emojiFontSize),
      emojiLabelSpacing: lerp(emojiLabelSpacing, other.emojiLabelSpacing),
      emojiLabelFontSize: lerp(emojiLabelFontSize, other.emojiLabelFontSize),
      statsFontSize: lerp(statsFontSize, other.statsFontSize),
      smallSpacing: lerp(smallSpacing, other.smallSpacing),
      mediumSpacing: lerp(mediumSpacing, other.mediumSpacing),
      largeSpacing: lerp(largeSpacing, other.largeSpacing),
    );
  }
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primarySwatch: Colors.orange,
      cardColor: Colors.white,
      primaryColor: Colors.white,
      brightness: Brightness.light,
      iconTheme: IconThemeData(size: 24.0, color: Color(0xFFBCBCBF)),
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          color: Colors.black,
          fontSize: 24,
          fontWeight: FontWeight.bold,
          fontFamily: GoogleFonts.nunito().fontFamily,
        ),
        headlineMedium: TextStyle(
          color: Colors.black,
          fontSize: 18,
          fontWeight: FontWeight.w500,
          fontFamily: GoogleFonts.nunito().fontFamily,
        ),
        titleLarge: TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.w500,
          fontFamily: GoogleFonts.nunito().fontFamily,
        ),
        titleMedium: TextStyle(
          color: const Color(0xFF919EAB),
          fontSize: 14,
          fontWeight: FontWeight.w700,
          fontFamily: GoogleFonts.nunito().fontFamily,
        ),
        bodyLarge: TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontFamily: GoogleFonts.nunito().fontFamily,
        ),
        bodyMedium: TextStyle(
          color: const Color(0xFF919EAB),
          fontSize: 14,
          fontFamily: GoogleFonts.nunito().fontFamily,
        ),
      ),

      sliderTheme: SliderThemeData(
        activeTrackColor: const Color(0xFFFF7933),
        inactiveTrackColor: Colors.grey[300],
        thumbColor: const Color(0xFFFF7933),
        overlayColor: const Color(0xFFFF7933).withValues(alpha: 0.2),
        trackHeight: 4.0,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.all(16),
        hintStyle: TextStyle(color: const Color(0xFF919EAB)),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFF7933),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),

      scaffoldBackgroundColor: Colors.white,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        titleTextStyle: TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.bold,
          fontFamily: GoogleFonts.nunito().fontFamily,
        ),
      ),
      extensions: <ThemeExtension<dynamic>>[
        const AppColors(
          accent: Color(0xFFFF7933),
          background: Colors.white,
          greyText: Color(0xFF919EAB),
          text: Colors.black,
          textOnAccent: Colors.white,
          lightGrey: Color(0xFFF6F6F6),
          darkGrey: Color(0xFF1F1F1F),
          tabBackground: Color(0xFFF2F2F2),
          shadow: Color(0x1CB6A1C0),
          sliderTick: Color(0xFFE1DDD8),
          sliderInactiveTrack: Color(0xFFD9D9D9),
          sliderActiveTrack: Color(0xFFFF7933),
          sliderInactiveMarker: Color(0xFFB0B0B0),
          sliderActiveMarker: Color(0xFFFF7933),
          saveButtonInactive: Color(0xFFBDBDBD),
          transparent: Colors.transparent,
        ),
        const AppSizes(
          dateHeaderHeight: 80,
          dateHeaderPaddingH: 16,
          dateHeaderPaddingV: 12,
          dateHeaderFontSize: 18,
          screenPadding: 16,
          sectionTitleBottomPadding: 24,
          tabHeight: 30,
          tabMarginH: 16,
          tabMarginV: 16,
          tabRadius: 47,
          tabIconSize: 12,
          tabIconTextSpacing: 5,
          emotionListHeight: 118,
          emotionCardWidth: 83,
          emotionCardRadius: 76,
          emotionCardBorderWidth: 2,
          emotionIconSize: 50,
          emotionIconPaddingV: 4,
          emotionLabelFontSize: 11,
          emotionCardShadowBlur: 10.8,
          emotionCardShadowOffsetX: 2,
          emotionCardShadowOffsetY: 4,
          shadowSpreadRadius: 0,
          subEmotionSpacingTop: 24,
          subEmotionWrapSpacing: 8,
          subEmotionChipHPadding: 12,
          subEmotionChipVPadding: 6,
          subEmotionChipRadius: 6,
          subEmotionChipFontSize: 11,
          subEmotionChipShadowBlur: 10,
          subEmotionChipShadowOffsetX: 2,
          subEmotionChipShadowOffsetY: 4,
          sliderTitleSpacing: 10,
          sliderContainerWidth: 335,
          sliderContainerHeight: 100,
          sliderContainerPaddingH: 16,
          sliderContainerRadius: 13,
          sliderShadowBlur: 10,
          sliderShadowOffsetX: 2,
          sliderShadowOffsetY: 4,
          sliderStackHeight: 35,
          sliderMarkersTop: -5,
          sliderMarkersInset: 20,
          sliderMarkerWidth: 2,
          sliderMarkerHeight: 8,
          sliderMarkerRadius: 25,
          sliderHandlerSize: 24,
          sliderHandlerBorderWidth: 5,
          sliderTrackHeight: 6,
          sliderLabelFontSize: 14,
          notesTitleBottomSpacing: 12,
          notesContainerRadius: 13,
          notesContentPadding: 16,
          notesMinLines: 5,
          saveButtonHeight: 56,
          saveButtonMarginV: 8,
          saveButtonRadius: 69,
          saveButtonFontSize: 18,
          bottomSheetPadding: 16,
          bottomSheetRadius: 16,
          emojiContainerSize: 70,
          emojiFontSize: 32,
          emojiLabelSpacing: 8,
          emojiLabelFontSize: 12,
          statsFontSize: 18,
          smallSpacing: 10,
          mediumSpacing: 16,
          largeSpacing: 24,
        ),
      ],
    );
  }

  static Color get accentColor => const Color(0xFFFF7933);
  static Color get checkIconColor => Colors.green;
  static Color get backgroundColor => Colors.white;
  static Color get greyTextColor => const Color(0xFF919EAB);
  static Color get textColor => Colors.black;
  static Color get textColorDark => Colors.white;
  static Color get lightGreyColor => Colors.grey[100]!;
  static Color get darkGreyColor => Colors.grey[900]!;
}
